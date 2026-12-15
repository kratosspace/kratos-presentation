# KRATOS Presentation Template

Typst (`polylux` + `presio`) presentation template in the KRATOS visual identity, with automated GitHub Pages deployment.

## Present

[![Open in presio](https://img.shields.io/badge/Open%20in-presio-239DAD)](https://presio.ch/present?from=https%3A%2F%2Fkratosspace.github.io%2Fkratos-presentation%2Fslides.pdf)

The button opens the latest slides in [presio](https://presio.ch) with embedded videos playing. `slides.pdf` is not committed: [the Slides workflow](.github/workflows/slides.yml) builds it on every push and deploys `main` to <https://kratosspace.github.io/kratos-presentation/slides.pdf>.

> **Note:** Enable **GitHub Pages → Source: GitHub Actions** in repository Settings once after pushing.

## Local Build

```sh
cd presentation
typst compile --font-path template/fonts slides.typ
# or live watch:
typst watch --font-path template/fonts slides.typ
```

See [presentation/README.md](presentation/README.md) for the folder layout and `presio` video embedding details.
