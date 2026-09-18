# ATL Terminal Plugin SDK

Build data-first device, tool, TUI, and code helpers for ATL Terminal.

## Compatibility

SDK version **0.2.0**, manifest API **1.0**.

**Important:** released ATL Terminal v1.0.7 displays plugin manifests and runs
its built-in helpers, but does not consume community entry-file guidance.
The new cached guidance integration is implemented in the development app;
it requires a future installer. Installing a package alone cannot add that
integration to v1.0.7.

Plugins supply reference material for chat, not executable extensions.
They cannot register new native actions, run Perl/XS, or grant themselves
command-execution permissions.

## Validate and Test

From this repository, with Perl installed:

```sh
perl tools/validate_plugin.pl examples/plugins/devices/example-router/plugin.json
perl -MTest::Harness -e 'runtests sort glob(q(t/*.t))'
```

Validation reads the entire package: manifest, referenced entry files, file
sizes, UTF-8, and data shapes. Invalid packages provide no partial guidance.
The JSON schema checks structure; the Perl validator also checks local files.

## Build a Helper

1. Choose a family: `device`, `tool`, `tui`, or `code`.
2. Add a manifest and bounded command/guidance files.
3. Set `metadata.activation_terms` to specific, literal request terms.
4. Declare the tested transports and a truthful stability level.
5. Test selection, invalid inputs, actual command behavior, and failure paths.
6. Submit to the [plugin collection](https://github.com/atl-terminal/atl-terminal-plugins).

Examples demonstrate the format, not new host implementations.
`EDITOR_*` in the generic editor example is illustrative and is not an ATL action.

## Reference

- [Manifest and entry files](docs/PLUGIN_MANIFEST.md)
- [Runtime contract](docs/RUNTIME.md)
- [Safety and trust](docs/SAFETY.md)
- [Families](docs/FAMILIES.md)
- [Logos](docs/LOGOS.md)
- [Manifest schema](schema/plugin.schema.json)

`lib/ATL/PluginSDK/Package.pm` and `Context.pm` are the public reference
validator and selector. The app and collection vendor these exact modules.
The SDK license applies to these modules, not to ATL Terminal's private core.
