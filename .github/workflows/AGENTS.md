# GitHub Actions guidance

## Pin action versions

Pin every remote `uses` declaration to the full 40-character commit SHA.
Put the upstream release tag or selected upstream branch in an inline YAML
comment on the same line. Apply this rule to remote actions inside local
composite actions.

```yaml
- uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
- uses: dtolnay/rust-toolchain@39008827e6b4319a349e9a42dfc90579dd25f1ca # stable
  with:
    toolchain: stable
```

When updating an action, resolve the upstream tag or branch to its commit
and update the SHA and comment together. Set the Rust toolchain with the
`toolchain` input. Check any separate tool version pins and run `actionlint`
on the workflows.

## Review lychee failures

Run `mdbook build` from the repository root and repeat the arguments from
the failing lychee step. Use `--root-dir "$PWD/book"` to resolve local paths
and `--cache=false` to get fresh results.

Bring every lychee failure to the active maintainer conversation. Include
the target URL, source location, and HTTP status or error. Ask the maintainer
to verify suspected bot protection.

Once the maintainer confirms that a public URL works for readers and blocks
automated checks, add an anchored pattern for that exact URL to
`.lycheeignore` and record the reason for the exemption. Fix confirmed
broken links or anchors at their source.

## Agent Documentation Standards

Maintain this file according to the [AGENTS.md standard](https://agents.md/),
and keep it portable across compatible agent clients, without assumptions
about user-specific paths or session state.
