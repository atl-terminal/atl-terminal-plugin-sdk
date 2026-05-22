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
- Missing optional files should not break ATL Terminal.
