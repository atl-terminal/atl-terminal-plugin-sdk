# Logo Rules

Plugin logos are optional.

Preferred card logo format for ATL Terminal on Windows:

```text
logo-card.bmp
```

Source artwork can also be stored as PNG/SVG/GIF when licensing allows it.

Rules:

- Keep logo files inside the plugin folder.
- Do not fetch logos at runtime.
- Document third-party artwork source and usage notes.
- Omit `logo` if the plugin does not have safe artwork to bundle.
- ATL Terminal should fall back to a local text badge when a logo is missing.
