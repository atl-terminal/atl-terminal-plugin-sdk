use strict;
use warnings;
use Test::More;

my @plugins = glob('examples/plugins/*/*/plugin.json');
ok(@plugins >= 4, 'example plugins are present');

for my $plugin (@plugins) {
    my $output = `"$^X" tools/validate_plugin.pl "$plugin" 2>&1`;
    my $exit = $? >> 8;
    is($exit, 0, "$plugin validates");
    like($output, qr/^OK /m, "$plugin reports OK");
}

done_testing;
