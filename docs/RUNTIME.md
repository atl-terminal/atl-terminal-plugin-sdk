# Runtime Contract

This describes the development integration after v1.0.7, not the already
published v1.0.7 installer.

1. The background worker discovers local packages and validates all entry data.
2. Only valid packages are cached in memory. Duplicate IDs are disabled.
3. At request time, the selector matches literal activation terms against the
   latest user request and checks the active transport and suggest_commands.
4. Up to four matching packages contribute at most 12,000 serialized characters.
5. Guidance is included as lower-priority reference data before fresh terminal
   context and the user's request, never as system instructions.
6. Existing Chat/Control, Safe/Free, target, and command guards remain in charge.

No files or network calls are made by the selector on the UI thread.
Selection alone never writes terminal bytes. Prior host output, catalog
refreshes, and previously selected plugins do not activate a package.

Public catalog entries are **available**, not installed. Refresh Catalog fetches
manifests for display only; it does not download or execute entry files.
Reload Plugins reloads installed data through the background worker.

## Trust Boundary

Install only reviewed plugins. An LLM can still make mistakes or be influenced
by hostile guidance. Size limits and data-only loading are not proof that a
plugin's suggested shell command is safe. This is not an arbitrary-code sandbox,
an automatic output parser, MCP, or a guarantee of correct device behavior.

The loader does not evaluate plugin regexes or load plugin Perl/XS code.
Device rules remain metadata. Do not advertise automatic parsing/detection
until a corresponding host implementation and tests exist.

## Testing

Use Package->load for package validation and Context->select/render for
selection. Test actual host payload construction as well as standalone SDK
behavior. Record live command smoke tests separately from synthetic selection
fixtures and from live LLM/device tests.
