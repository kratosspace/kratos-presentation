# KRATOS Presentations

Multi-deck Typst (`polylux` + `presio`) repository in the KRATOS visual identity, with automated GitHub Pages deployment.

## Repository Structure

```text
kratos-presentation/
├── template/                   # Shared KRATOS theme, SVG logos, and bundled fonts
│   ├── template.typ
│   ├── assets/
│   └── fonts/
├── decks/                      # One self-contained folder per presentation deck
│   ├── main/                   # Primary KRATOS deck              -> build/slides.pdf
│   ├── top5-competitors/       # Top 5 space competitors + visuals -> build/top5-competitors.pdf
│   └── top5-earth-labs/        # Top 5 Earth lab competitors      -> build/top5-earth-labs.pdf
├── build/                      # (gitignored) Locally compiled PDFs
├── Makefile                    # One-command local builds & live watch
└── .github/workflows/slides.yml
```

## Decks

| Deck | Source | Output PDF | Presio |
|---|---|---|---|
| **Main** | `decks/main/slides.typ` | `slides.pdf` | [Open in presio](https://presio.ch/present?from=https%3A%2F%2Fkratosspace.github.io%2Fkratos-presentation%2Fslides.pdf) |
| **Top 5 Competitors (Space)** | `decks/top5-competitors/slides.typ` | `top5-competitors.pdf` | [Open in presio](https://presio.ch/present?from=https%3A%2F%2Fkratosspace.github.io%2Fkratos-presentation%2Ftop5-competitors.pdf) |
| **Top 5 Competitors (Earth Labs)** | `decks/top5-earth-labs/slides.typ` | `top5-earth-labs.pdf` | [Open in presio](https://presio.ch/present?from=https%3A%2F%2Fkratosspace.github.io%2Fkratos-presentation%2Ftop5-earth-labs.pdf) |

PDFs are not committed to Git; [the Slides workflow](.github/workflows/slides.yml) builds every deck in `decks/*/slides.typ` on push and publishes them to <https://kratosspace.github.io/kratos-presentation/>.

## Local Build

Requires **Typst 0.15+**:

```sh
# Build all decks into build/
make

# Build a single deck
make top5-competitors
make main

# Live watch while editing
make watch DECK=top5-competitors
```

Or invoke Typst directly from the repository root:

```sh
typst compile --root . --font-path template/fonts decks/top5-competitors/slides.typ build/top5-competitors.pdf
```

In VS Code, the **Tinymist** extension picks up `template/fonts` and the workspace root automatically via `.vscode/settings.json`.

## Adding a New Deck

1. Create `decks/<deck-name>/slides.typ` (plus optional `content/` and `figures/` folders).
2. Import the shared theme at the top:
   ```typst
   #import "../../template/template.typ": *
   ```
3. Run `make <deck-name>` locally — GitHub Actions will automatically detect and publish it as `<deck-name>.pdf`.

## Embedding Videos with presio

Use `media(...)` from `@preview/presio:0.3.0`:

```typst
#media(
  path("figures/demo.mp4"),
  placeholder: image("figures/demo_poster.jpg", width: 100%),
  controls: false,
  autoplay: true,
  loop: true,
  width: 100%,
)
```
