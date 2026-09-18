use strict;
use warnings;
use Test::More;
use lib 'lib';
use ATL::PluginSDK::Context;
my $p = { manifest => { id => 'sample', version => '1.0.0', supports => ['ssh'],
    permissions => ['suggest_commands'], metadata => { activation_terms => ['tool+'] } },
    errors => [], data => { prompts => 'Observe before changing anything.' } };
is(scalar(@{ATL::PluginSDK::Context->select([$p], request => 'tool+', protocol => 'ssh')}), 1, 'literal activation');
is(scalar(@{ATL::PluginSDK::Context->select([$p], request => 'toolllll', protocol => 'ssh')}), 0, 'activation is not executable regex');
is(scalar(@{ATL::PluginSDK::Context->select([$p], request => 'tool+', protocol => 'telnet')}), 0, 'transport gate');
$p->{errors} = ['malformed'];
is(ATL::PluginSDK::Context->render([$p], request => 'tool+', protocol => 'ssh'), '', 'disabled package contributes nothing');
$p->{errors} = [];
$p->{data}{prompts} = 'x' x 13000;
is(ATL::PluginSDK::Context->render([$p], request => 'tool+', protocol => 'ssh'), '', 'oversized reference skipped, not partially truncated');
done_testing;
