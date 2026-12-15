# Presentation

KRATOS slide deck in Typst (`polylux` + `presio`).

| Path | What it is |
|---|---|
| `slides.typ` | Deck entry point: cover slide, `#include`d chapters from `content/`, optional bibliography |
| `content/` | One `.typ` file per section (`01_introduction.typ`, …) so team members can edit in parallel |
| `template/` | `template.typ` (KRATOS colors, fonts, footer, layouts), `assets/` (KRATOS SVGs), `fonts/` (Michroma, Instrument Sans, IBM Plex Mono) |
| `figures/` | Images and videos (`.mp4` + poster frame `.jpg`/`.png`) |
| `main.bib` | BibTeX bibliography; cite with `#cite(<key>)` |

## Building Locally

Compile with Typst 0.15+ and the bundled fonts:

```sh
typst compile --font-path template/fonts slides.typ
```

Or watch for live edits:

```sh
typst watch --font-path template/fonts slides.typ
```

In VS Code, the **Tinymist** extension picks up `template/fonts` automatically via `.vscode/settings.json`.

## Embedding Videos with presio

Use `media(...)` from `@preview/presio:0.3.0`:

```typst
#media(
  path("../figures/demo.mp4"),
  placeholder: image("../figures/demo_poster.jpg", width: 100%),
  controls: false,
  autoplay: true,
  loop: true,
  width: 100%,
)
```

Videos play inline in [presio](https://presio.ch); standard PDF viewers display the poster image.
