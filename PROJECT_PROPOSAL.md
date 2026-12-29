# MoonBit JSONL Inspector

## Problem

JSON Lines files are convenient for logs and data exchange, but a quick
quality check often needs to distinguish useful records, empty lines, and
malformed input before a full pipeline is started.

## Solution

MoonBit JSONL Inspector provides a small, dependency-free classifier. Its
`scan_lines` function returns a `Stats` value with record, blank-line, and
malformed-line counts. The current milestone deliberately uses a conservative
object-shape check so the core remains easy to audit and portable.

## Scope

- Pure line classification with a stable `Stats` result.
- Native executable example.
- Focused tests for empty input, whitespace, valid object-shaped lines, and
  malformed lines.
- No third-party dependencies.

## Validation

The project is formatted and verified with `moon check`, `moon test`, and
`moon run cmd/main`. The current test suite has two passing tests and the
example output is `records=1 blank=1 malformed=1`.

## Roadmap

1. Add a full JSON parser behind the same classification API.
2. Add file and standard-input adapters for large streams.
3. Add machine-readable output and benchmarks for native and WebAssembly
   targets.

## License

MIT

## Public repository

<https://github.com/Luminet-LT/moonbit-jsonl-inspector>
