# MoonBit JSONL Inspector

A small, dependency-free JSON Lines statistics tool for the MoonBit December
open-source hackathon. The first milestone keeps the core classifier pure and
portable so it can be reused by native and WebAssembly front ends.

Public repository: <https://github.com/Luminet-LT/moonbit-jsonl-inspector>

## Features

- Counts structurally valid JSON-object-shaped records from an array of lines.
- Separates blank lines from malformed lines.
- Provides a reusable `scan_lines` function and focused inline tests.
- Keeps the implementation dependency-free so it can target native and
  WebAssembly builds.

The current validator intentionally performs a conservative object-shape check.
It accepts a trimmed line that starts with `{` and ends with `}`. A later
milestone can add a full JSON parser and stream adapters while preserving the
`Stats` API.

## Verification

```text
moon check
moon test
moon run cmd/main
```

Expected output:

```text
records=1 blank=1 malformed=1
```

The sample data used by the executable is also available at
[`examples/sample.jsonl`](examples/sample.jsonl).

## Project proposal

See [PROJECT_PROPOSAL.md](PROJECT_PROPOSAL.md) for the one-page project
overview, scope, validation plan, and roadmap.

## License

MIT
