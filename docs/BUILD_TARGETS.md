# Build targets

The core classifier has no external dependencies. The following commands are
the intended release checks for the supported MoonBit backends.

```text
moon build --target native
moon build --target wasm
moon build --target js
```

The executable example is verified with the native runner during the normal
test workflow. WebAssembly and JavaScript builds are kept as explicit checks
so a future front end can reuse the same classifier without changing its API.
