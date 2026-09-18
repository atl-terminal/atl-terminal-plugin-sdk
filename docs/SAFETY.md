# Safety Model

Plugins should help ATL Terminal make better suggestions without weakening the
terminal safety model.

## Defaults

- Read-only commands can be suggested directly.
- Reversible state changes should include a short risk note.
- Destructive or hard-to-reverse actions require confirmation.

## Confirmation Required

Require confirmation for:

- file or directory deletion
- disk, partition, or filesystem changes
- broad permission or ownership changes
- package removals
- production service restarts
- firewall, SSH, or routing changes
- config overwrites
- database deletes or migrations
- credential changes

## Failure Behavior

- Invalid plugin JSON disables only that plugin.
- Unknown permissions disable only that plugin.
- A declared entry file is required. A missing or malformed entry disables
  the package; omit unused entry keys instead.

The current public v1.0.7 app validates manifests for presentation only.
Full-package validation and advisory context selection require the development
integration described in [Runtime Contract](RUNTIME.md).

Plugins are untrusted reference data. A command marked read_only is not thereby
safe. Review its actual effects, target, secrets exposure, and resource bounds.
The permission list is not an operating-system sandbox or execution grant.
