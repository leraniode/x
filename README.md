<p align="center">
    <img src="https://raw.githubusercontent.com/leraniode/metabox/main/x/png/x-readme-header-3200x1280.png" width="1024" alt="x, by Leraniode" />
</p>

# X

[![written in Go](https://raw.githubusercontent.com/leraniode/metabox/main/badges/go.svg)](#go-packages)
[![license MIT](https://raw.githubusercontent.com/leraniode/metabox/main/badges/license-mit.svg)](./LICENSE)
[![see the changelog](https://raw.githubusercontent.com/leraniode/metabox/main/badges/changelog.svg)](./CHANGELOG.md)
[![how to contribute](https://raw.githubusercontent.com/leraniode/metabox/main/badges/contribute.svg)](#contributing)

[![tests](https://raw.githubusercontent.com/leraniode/x/live/tests.svg)](https://github.com/leraniode/x/actions/workflows/ci.yml)

> Shared and experimental packages for Leraniode's tools.

They work, and they can change between commits.

---

## Packages

- [`centrix`](./centrix) - Sparse signal mathematics library for Go.
- [`testutil`](./testutil) - Test utilities for leraniode.
- [`wtone`](./wtone) - Wondertone's file format tool.

---

## Structure

### Go packages

Each package is an independent Go module with its own `go.mod`. To work across
packages simultaneously, use a local `go.work` file:

```bash
go work init
go work use ./centrix
go work use ./wtone
```

`go.work` is gitignored — it is a local development tool, not part of the repository.

---

## Contributing

Issues and pull requests are welcome. Say what happened, what you expected, and which package it was.

---

[![part of leraniode](https://raw.githubusercontent.com/leraniode/metabox/main/badges/part-of-leraniode.svg)](https://github.com/leraniode)

<p align="center">
    <a href="https://github.com/leraniode">
        <img src="https://raw.githubusercontent.com/leraniode/metabox/main/readme/leraniode-footer-3200x560.png" width="1024" alt="Leraniode, deliberate edge of software" />
    </a>
</p>
