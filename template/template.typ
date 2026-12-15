// KRATOS slide template (Typst + polylux + presio).
// Deep space (#070A17) ground, navy (#0B1026) panels, KRATOS red (#EE1C2E) accent.
// Bundled fonts in fonts/: Michroma (display/headings), Instrument Sans (body), IBM Plex Mono (code/data).
// Build from repo root with: make   (or: typst compile --root . --font-path template/fonts decks/<name>/slides.typ build/<name>.pdf)
//
// Usage in decks/<name>/slides.typ:
//   #import "../../template/template.typ": *
//   #show: presentation
//   #cover-slide(title: [...], subtitle: [...], authors: (...))
//   #show: content-slides
//   #slide[ = Slide Title ... ]

#import "@preview/polylux:0.4.0": *
#import "@preview/presio:0.3.0": *

// --- KRATOS Design Tokens -------------------------------------------------

#let bg-space = rgb("#020308")
#let background = rgb("#070A17")   // dark logo ground
#let navy = rgb("#0B1026")         // panel / card ground
#let surface = rgb("#0E142E")      // raised surface
#let foreground = rgb("#EEF1FA")   // primary ink
#let soft = rgb("#C9CFE6")         // secondary ink
#let muted = rgb("#9AA3C7")        // muted ink
#let accent = rgb("#EE1C2E")       // KRATOS signature red
#let accent-soft = rgb("#FF6054")
#let line-subtle = rgb("#242A42")
#let green = rgb("#34C759")
#let amber = rgb("#FF9F0A")

#let body-font = "Instrument Sans"
#let heading-font = "Michroma"
#let mono-font = "IBM Plex Mono"

#let team-name = [KRATOS]

// --- Footer ---------------------------------------------------------------

#let page-footer = context {
  set text(size: 0.6em, fill: muted)
  grid(
    columns: (1fr, auto, 1fr),
    align: (left + horizon, center + horizon, right + horizon),
    image("assets/kratos-lockup-horizontal-on-dark.svg", height: 0.85cm),
    text(font: heading-font, size: 0.78em, tracking: 0.14em, fill: muted, upper(team-name)),
    [#text(fill: foreground, weight: "semibold", toolbox.slide-number) / #toolbox.last-slide-number],
  )
}

// --- Document & Slide Rules -----------------------------------------------

// Page and text setup. Apply once at the top of slides.typ.
#let presentation(body) = {
  set page(
    paper: "presentation-16-9",
    fill: background,
    footer: none,
    margin: (x: 2cm, top: 1.6cm, bottom: 2.2cm),
    footer-descent: 0.85cm,
  )
  set text(font: body-font, size: 1.45em, fill: foreground)
  show heading: set text(font: heading-font, weight: "regular", fill: foreground)
  show heading.where(level: 1): set block(below: 1.1em)
  show raw: set text(font: mono-font)
  show figure.caption: set text(size: 0.8em, fill: soft)
  show footnote.entry: set text(size: 0.75em, fill: muted)
  set bibliography(title: none, style: "ieee")
  show bibliography: set text(size: 0.75em, fill: soft)
  body
}

// Styling for everything after the cover: slide numbers and logo in the footer.
#let content-slides(body) = {
  set text(size: 1em)
  show heading.where(level: 1): set text(size: 0.9em)
  show raw.where(block: true): set block(
    fill: navy,
    stroke: 0.6pt + line-subtle,
    width: 100%,
    inset: 0.9em,
    radius: 0.3em,
  )
  set page(footer: page-footer)
  body
}

// --- Overlays (Polylux) ---------------------------------------------------

// Show `content` in bold `color` on subslide `slide`, plain on all others.
#let highlight(slide, color, content, next_slide: true) = {
  only(str(slide))[#text(fill: color, weight: "bold", content)]
  if next_slide {
    only("1-" + str(slide - 1) + "," + str(slide + 1) + "-")[#content]
  }
}

// Show `content` plain from subslide `from`, then bold `color` from subslide `switch` on.
#let reveal(content, switch, color, from: "1") = {
  only(str(from) + "-" + str(switch - 1))[#content]
  only(str(switch) + "-")[#text(fill: color, weight: "bold", content)]
}

// --- Slide Layouts --------------------------------------------------------

// KRATOS cover slide.
#let cover-slide(
  title: [Presentation Title],
  subtitle: none,
  authors: (),
  date: none,
  extra: none,
) = slide[
  #place(top + left, image("assets/kratos-lockup-horizontal-on-dark.svg", height: 1.15cm))
  #v(1fr)
  #box(width: 2.2cm, height: 2.5pt, fill: accent)
  #v(0.7em)
  #text(font: heading-font, size: 1.9em, fill: foreground)[#title]
  #if subtitle != none [
    #v(0.5em)
    #text(size: 0.95em, fill: soft)[#subtitle]
  ]
  #if authors.len() > 0 [
    #v(1.4em)
    #text(size: 0.72em, fill: muted)[#authors.join([  ·  ])]
  ]
  #if date != none [
    #v(0.35em)
    #text(font: mono-font, size: 0.62em, fill: muted)[#date]
  ]
  #if extra != none [
    #v(1em)
    #extra
  ]
  #v(1fr)
]

// Slide with its content centred on the page.
#let centered-slide(body) = slide[
  #set align(center + horizon)
  #body
]

// Start of a subchapter: its number and title.
#let section-slide(number, title) = centered-slide[
  #text(font: mono-font, size: 1.3em, fill: accent, weight: "semibold")[#number]
  #v(0.4em)
  #text(font: heading-font, size: 1.45em, fill: foreground)[#title]
]

// --- Components & Helpers -------------------------------------------------

// Dark navy card panel matching the KRATOS UI surface.
#let card(body, title: none, width: 100%, accent-top: false) = block(
  width: width,
  fill: navy,
  radius: 0.4em,
  inset: 1.1em,
  stroke: (
    top: if accent-top { 1.5pt + accent } else { 0.7pt + line-subtle },
    rest: 0.7pt + line-subtle,
  ),
  [
    #if title != none [
      #text(font: heading-font, size: 0.75em, fill: foreground)[#title]
      #v(0.5em)
    ]
    #body
  ],
)

// Stand-in for a missing figure or video.
#let placeholder(body, height: 5cm) = rect(
  width: 100%,
  height: height,
  radius: 0.3em,
  fill: navy,
  stroke: (paint: line-subtle, dash: "dashed"),
  align(center + horizon, text(font: mono-font, size: 0.75em, fill: muted, body)),
)
