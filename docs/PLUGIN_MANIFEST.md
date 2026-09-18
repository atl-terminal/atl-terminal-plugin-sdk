# Plugin Manifest

Manifest API 1.0 supports these required string fields:
`id`, `name`, `type`, `api_version`, and `version`.

```json
{
  "id": "community.tool.example",
  "name": "Example Diagnostics",
  "type": "tool",
  "api_version": "1.0",
  "version": "0.1.0",
  "stability": "beta",
  "supports": ["ssh", "telnet"],
  "permissions": ["read_terminal", "suggest_commands"],
  "entry": {"commands": "commands.json", "prompts": "prompts.md"},
  "metadata": {"activation_terms": ["example-tool"]}
}
```

Types: `device`, `tool`, `tui`, `code`.
Stability: `stable`, `beta`, `unstable`, `experimental`.
`release_note` explains limitations. Unknown top-level fields are rejected;
extensions belong in `metadata`.

## Entry Files

Entry keys: `commands`, `prompts`, `device_rules`. Each is a local filename,
not a path, URL, script entry point, or alternate data stream. A declared file
is required; omit the entry entirely when it is unused.

Command catalog keys are arrays of strings:
`read_only`, `caution`, `destructive`, `confirm_required`, `safe_actions`,
`fallbacks`, and `notes`. Risk labels are author claims, not enforcement or
proof of safety. An action name is usable only if the host already implements it.

Device-rule keys are arrays of strings: `prompt_patterns`, `os_hints`,
`device_types`, and `protocols`. They are compatibility metadata in this
runtime, not a regex engine or automatic device detector.

## Limits

- Manifest: 16 KiB; command/device files: 16 KiB each; guidance: 8 KiB.
- Optional local logo: 512 KiB maximum; BMP/PNG/JPEG/GIF/text filenames.
- Entry lists: 64 strings, at most 2,048 characters each.
- Activation: at most 24 literal terms, 80 characters each.
- Strict UTF-8; terminal escape/control data is rejected.
- Missing files, symlinks/escaping paths, unknown entries, and malformed data
  disable the whole package.

## Permissions

Known declarations: `read_terminal`, `suggest_commands`, `send_commands`,
`parse_output`, `file_transfer`, `read_files`, `write_files`.
Only `suggest_commands` gates the new guidance path. Other declarations are
capability descriptions, not security grants or executable interfaces.
Unknown declarations are rejected.

Use `supports: ["ssh", "telnet"]` for the current app. A transport match does
not prove the remote OS or tool exists; guidance must check prerequisites.
There is no released local-shell connection feature.

See [runtime behavior](RUNTIME.md) and the [schema](../schema/plugin.schema.json).
