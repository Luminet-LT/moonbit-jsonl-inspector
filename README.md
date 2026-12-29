# MoonBit Open Source Candidate

A small, dependency-free JSON Lines statistics tool for the MoonBit December
open-source hackathon.

## Features

- Counts structurally valid JSON-object records without loading the complete input.
- Separates blank lines from malformed lines.
- Provides a reusable `scan_lines` function and focused inline tests.
- Keeps the first milestone dependency-free so it can target native and WebAssembly builds.

The current validator intentionally performs a conservative object-shape check.
A later milestone can add a full JSON parser while preserving the `Stats` API.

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

## License

MIT
