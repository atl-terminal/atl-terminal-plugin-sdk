use strict;
use warnings;
use utf8;
use Test::More;
use File::Temp qw(tempdir);
use JSON::PP ();
use Encode ();
use lib 'lib';
use ATL::PluginSDK::Package;
my $d = tempdir(CLEANUP => 1);
sub write_bytes { open my $f, '>:raw', "$d/$_[0]" or die $!; print {$f} $_[1]; close $f }
my $m = { id => 'example.tool', name => 'Example', type => 'tool', api_version => '1.0',
    version => '0.2.0', supports => ['ssh'], permissions => ['suggest_commands'],
    stability => 'beta', entry => { commands => 'commands.json', prompts => 'prompts.md' },
    metadata => { activation_terms => ['example'] } };
sub save_manifest { write_bytes('plugin.json', JSON::PP->new->utf8->encode($_[0])) }
save_manifest($m);
write_bytes('commands.json', '{"read_only":["example --version"]}');
write_bytes('prompts.md', Encode::encode('UTF-8', "Read-only caf\x{e9} guidance."));
my ($got, $data, $errors) = ATL::PluginSDK::Package->load("$d/plugin.json");
is_deeply($errors, [], 'complete package validates');
like($data->{prompts}, qr/caf\x{e9}/, 'UTF-8 decoded exactly once');
for my $change (
    { entry => { commands => '../outside.json' } },
    { entry => { commands => 'C:outside.json' } },
    { permissions => ['execute_perl'] },
    { supports => {} }, { ui => [] }, { name => [] }, { version => 'wat' },
    { api_version => '9.0' }, { stability => 'perfect' },
    { metadata => { activation_terms => {} } }, { unknown => 1 },
    { safe_by_default => 'true' },
) {
    save_manifest({ %$m, %$change });
    (undef, $data, $errors) = ATL::PluginSDK::Package->load("$d/plugin.json");
    ok(@$errors, 'bad manifest fails closed: ' . join(',', keys %$change));
    is_deeply($data, {}, 'invalid package cannot contribute data');
}
save_manifest($m);
for my $bytes ('{"read_only":"oops"}', '{"execute":["anything"]}', '{broken', 'x' x 17000) {
    write_bytes('commands.json', $bytes);
    (undef, $data, $errors) = ATL::PluginSDK::Package->load("$d/plugin.json");
    ok(@$errors, 'invalid/oversized command catalog rejected');
    is_deeply($data, {}, 'no partial package on error');
}
write_bytes('commands.json', '{"read_only":[]}');
for my $prompt ('', "bad\x1b[2J", 'x' x 8193, "\xff") {
    write_bytes('prompts.md', $prompt);
    (undef, $data, $errors) = ATL::PluginSDK::Package->load("$d/plugin.json");
    ok(@$errors, 'empty, escape, oversized, invalid UTF-8 guidance rejected');
}
unlink "$d/prompts.md";
(undef, $data, $errors) = ATL::PluginSDK::Package->load("$d/plugin.json");
ok(@$errors, 'missing entry file rejected');
write_bytes('plugin.json', 'x' x 16385);
(undef, undef, $errors) = ATL::PluginSDK::Package->load("$d/plugin.json");
ok(@$errors, 'manifest size bounded before decode');
save_manifest($m);
write_bytes('commands.json', '{"read_only":["example --version"]}');
write_bytes('outside.md', 'Text outside the declared entry.');
SKIP: {
    skip 'Symlink creation unavailable on this platform', 2 unless eval { symlink("$d/outside.md", "$d/prompts.md") };
    (undef, $data, $errors) = ATL::PluginSDK::Package->load("$d/plugin.json");
    ok(@$errors, 'symlink entry rejected even when its target is readable');
    is_deeply($data, {}, 'symlink cannot contribute reference data');
}
done_testing;
