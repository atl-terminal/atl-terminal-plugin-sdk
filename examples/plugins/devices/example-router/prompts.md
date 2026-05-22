# Example Router Guidance

- Treat `show` commands as read-only.
- Treat configuration mode, reloads, interface shutdowns, and erase commands as
  confirmation-required.
- Prefer one diagnostic command at a time unless the user asks for a full plan.
