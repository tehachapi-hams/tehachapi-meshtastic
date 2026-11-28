# Tehachapi Meshtastic booklet

The booklet sources are in `src/`. Run `mdbook test` and `mdbook build` from
the repository root to check the book.

When helping someone edit the booklet, point them to the
[local editing instructions](README.md#edit-and-preview-locally) for tool
installation, Zed setup, preview, and linting.

See the [workflow guidance](.github/workflows/AGENTS.md) for action updates,
CI diagnostics, and link-check exemptions.

## Agent Documentation Standards

Maintain this file according to the [AGENTS.md standard](https://agents.md/),
and keep it portable across compatible agent clients, without assumptions
about user-specific paths or session state.
