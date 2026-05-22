# ATL Terminal Plugin SDK

Public SDK for building safe, data-first ATL Terminal plugins.

ATL Terminal plugins describe terminal-aware capabilities without running code
inside the main application. A plugin can add device rules, command catalogs,
prompt guidance, and UI metadata while remaining easy to validate.

## Plugin Families

- `devices` - routers, switches, firewalls, servers, appliances
- `tools` - scanners, CLIs, cloud tools, network utilities
- `tui` - interactive terminal apps such as editors and process viewers
- `code` - code inspection and project analysis helpers

## Quick Start

Validate the bundled examples:

```bat
perl tools\validate_plugin.pl examples\plugins\devices\example-router\plugin.json
perl tools\validate_plugin.pl examples\plugins\tools\example-scanner\plugin.json
perl tools\validate_plugin.pl examples\plugins\tui\example-editor\plugin.json
perl tools\validate_plugin.pl examples\plugins\code\example-inspect\plugin.json
```

Run the test suite:

```bat
perl t\validate_examples.t
```

## Repository Contents

- `schema/plugin.schema.json` - plugin manifest schema
- `docs/` - plugin format, safety, family, and logo rules
- `examples/plugins/` - minimal example plugins by family
- `tools/validate_plugin.pl` - local manifest validator
- `t/` - SDK validation tests

## Design Rule

Plugins are data-first. Broken or invalid plugins should be disabled by ATL
Terminal without breaking the application.
