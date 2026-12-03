# setup-chez-scheme

A GitHub Action that installs threaded Chez Scheme and puts `scheme` on the `PATH`. It builds Chez Scheme from its release tarball, checked against a known SHA-256, and caches the build per version, machine type and system release, so a later run restores it in seconds. It runs on `ubuntu-24.04`, `ubuntu-24.04-arm`, `macos-26` and `macos-26-intel`. A build needs a C compiler, `make`, `curl` and, on Linux, ncurses's development files, which these runners have.

```yaml
steps:
  - uses: actions/checkout@v7
  - uses: jaybonthius/setup-chez-scheme@v1
    with:
      version: 10.4.1
  - run: make test SCHEME=scheme
```

| Input | What it is |
|---|---|
| `version` | `10.3.0`, `10.4.0` or `10.4.1`; default `10.4.1` |

| Output | What it is |
|---|---|
| `prefix` | the folder Chez Scheme is installed in, with `scheme` in its `bin` |
| `machine-type` | `ta6le`, `tarm64le`, `ta6osx` or `tarm64osx` |
| `cache-hit` | `true` when the build came from the cache |

The build is saved to the cache as soon as it is made, so a job that fails later still leaves it for the next run.
