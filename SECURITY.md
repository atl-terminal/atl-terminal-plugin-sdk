# Security

Report security issues through private repository security advisories when
available, or through the official ATL Terminal contact path published with
the project.

Do not open public issues containing:

- credentials or API keys
- private network inventories
- customer logs
- exploit details against live systems

## Plugin Safety Expectations

- Plugins must validate before they are enabled.
- Unknown permissions disable the plugin.
- Broken JSON disables only that plugin.
- Plugins should not execute code inside ATL Terminal.
- Destructive command groups must require explicit confirmation.
