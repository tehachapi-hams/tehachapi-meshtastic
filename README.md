# Tehachapi Meshtastic Booklet

## About

- In general, I'm coordinating this mesh on the
  [tehachapi-hams](https://groups.io/g/tehachapi-hams) mailing list.
  - If this becomes a large enough topic, we can split off our own group.
- [CLICK HERE TO READ THE BOOKLET](https://tehachapi-hams.github.io/tehachapi-meshtastic/)

## Edit and preview locally

Use the same tool versions as CI for reproducible checks.

| Tool | CI version | Installation |
| --- | --- | --- |
| mdBook | 0.5.4 | [Install mdBook](https://rust-lang.github.io/mdBook/guide/installation.html) |
| rumdl | 0.3.8 | [Install rumdl](https://github.com/rvben/rumdl#installation) |
| lychee | 0.24.2 | [Install lychee](https://lychee.cli.rs/guides/getting-started/) |

Install stable Rust for the `rustdoc` test runner.
[Install Rust](https://rust-lang.org/tools/install/)

From the repository root, start a live preview in your browser.

```sh
mdbook serve --open
```

Stop the preview with Ctrl+C, then run the checks from the repository root.

```sh
rumdl check README.md src
mdbook test
mdbook build
lychee --config lychee.toml --cache=false --offline \
  --include-fragments=anchor-only --root-dir "$PWD/book" 'book/**/*.html'
```

### Using Zed

1. Open the repository folder in Zed. [Download Zed](https://zed.dev/download)
2. Run `zed: extensions` from the command palette and install the rumdl
   extension for inline lint diagnostics.
   [rumdl extension](https://zed.dev/extensions/rumdl)
3. Open a chapter and run `markdown: open preview to the side` from the
   command palette. For the full booklet preview, run `mdbook serve --open`
   in Zed's terminal. Run the checks above there before submitting edits.

## License

```text
Tehachapi Meshtastic © 2024 is licensed under 
Creative Commons Attribution-ShareAlike 4.0 International. 
To view a copy of this license,
visit https://creativecommons.org/licenses/by-sa/4.0/
```
