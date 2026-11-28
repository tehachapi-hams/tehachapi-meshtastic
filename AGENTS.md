# Tehachapi Meshtastic redirects

This repository keeps the original booklet URLs working for third-party links
and bookmarks. The current book is the [Tehachapi Mesh guide].

The redirect table is in `book.toml`. The table of contents stays empty so
mdBook can write the root redirect. Preserve the old chapter paths, section
bookmarks, print and table of contents URLs, and images under `src/images/`.
Keep the public Pages deployment enabled when archiving this repository.

Use the [local editing instructions](README.md#edit-and-preview-locally) to
build and check the redirects. Try chapter and section links in a browser
against the published guide.

See the [workflow guidance](.github/workflows/AGENTS.md) for action updates,
CI diagnostics, and link-check exemptions.

[Tehachapi Mesh guide]: https://tehachapi-hams.github.io/mesh/

## Agent Documentation Standards

Maintain this file according to the [AGENTS.md standard](https://agents.md/),
and keep it portable across compatible agent clients, without assumptions
about user-specific paths or session state.
