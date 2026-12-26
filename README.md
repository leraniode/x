<p align="center">
    <img src="https://raw.githubusercontent.com/leraniode/metabox/main/x/png/x-readme-header-3200x800.png" width="1024" alt="x, by Leraniode" />
</p>

# X

[![written in Go](https://raw.githubusercontent.com/leraniode/metabox/main/badges/go.svg)](#go-packages)
[![license MIT](https://raw.githubusercontent.com/leraniode/metabox/main/badges/license-mit.svg)](./LICENSE)
[![see the changelog](https://raw.githubusercontent.com/leraniode/metabox/main/badges/changelog.svg)](./CHANGELOG.md)
[![how to contribute](https://raw.githubusercontent.com/leraniode/metabox/main/badges/contribute.svg)](#contributing)

[![CI](https://github.com/leraniode/x/actions/workflows/ci.yml/badge.svg)](https://github.com/leraniode/x/actions/workflows/ci.yml)

> Low coded and experimental packages for the Leraniode ecosystem 🪛.

Packages here are pre-stable. APIs may break between commits.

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

Experimental packages are maintained by [DominionDev](https://github.com/dominionthedev).
If you feel the zeal to hop into leraniode's experimental side, You can open Issues and PRs

---

[![part of leraniode](https://raw.githubusercontent.com/leraniode/metabox/main/badges/part-of-leraniode.svg)](https://github.com/leraniode)

<p align="center">
    <a href="https://github.com/leraniode">
        <img src="https://raw.githubusercontent.com/leraniode/metabox/main/readme/leraniode-footer-3200x560.png" width="1024" alt="Leraniode, deliberate edge of software" />
    </a>
</p>
