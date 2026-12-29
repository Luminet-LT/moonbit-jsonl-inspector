# Contributing

## Local checks

Install the MoonBit toolchain, then run these commands from the repository
root before opening a change.

```text
moon fmt
moon check
moon test
moon run cmd/main
```

Keep changes dependency-free unless a dependency is essential to the feature.
Add a focused test for each behavior change and describe the validation in the
commit message or pull request.
