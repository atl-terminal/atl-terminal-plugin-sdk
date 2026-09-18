use strict;
use warnings;
use FindBin;
use lib "$FindBin::Bin/../lib";
use ATL::PluginSDK::Package;
my $file = shift or die "Usage: perl tools/validate_plugin.pl path/to/plugin.json\n";
my (undef, undef, $errors) = ATL::PluginSDK::Package->load($file);
if (@$errors) {
    print "INVALID $file\n", map { " - $_\n" } @$errors;
    exit 1;
}
print "OK $file\n";
