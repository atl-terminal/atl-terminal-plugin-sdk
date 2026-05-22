# Contributing

Contributions should keep plugins safe, portable, and easy to inspect.

## Rules

- Use data files, not embedded application code.
- Keep examples generic unless a plugin targets a specific public tool.
- Document every permission requested by a plugin.
- Add tests for schema or validator changes.
- Do not include credentials, private IP inventories, customer data, or logs.
- Do not bundle third-party logos without source and usage notes.

## Pull Request Checklist

- Plugin manifest validates with `tools/validate_plugin.pl`.
- Commands are grouped by risk.
- Destructive actions require confirmation.
- Documentation is updated when schema behavior changes.
