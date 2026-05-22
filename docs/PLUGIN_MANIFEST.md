# Plugin Manifest

Every plugin starts with `plugin.json`.

## Required Fields

```json
{
  "id": "atl.example.plugin",
  "name": "Example Plugin",
  "type": "device",
  "api_version": "1.0",
  "version": "0.1.0"
}
```

## Families

Valid `type` values:

- `device`
- `tool`
- `tui`
- `code`

## Permissions

Supported permissions:

- `read_terminal`
- `suggest_commands`
- `send_commands`
- `parse_output`
- `file_transfer`
- `read_files`
- `write_files`

Unknown permissions must disable the plugin.

## Optional Entry Files

```json
{
  "entry": {
    "device_rules": "device_rules.json",
    "commands": "commands.json",
    "prompts": "prompts.md"
  }
}
```

Entry files are data and guidance. They should not execute code inside ATL
Terminal.
