// Shared components for the Top 5 Earth Robotic Lab Competitors deck.
#import "../../../template/template.typ": *

#let maturity-dots(level, color: green) = stack(
  dir: ltr,
  spacing: 0.2em,
  ..range(1, 6).map(i => rect(
    width: 0.72cm,
    height: 3.5pt,
    radius: 1.5pt,
    fill: if i <= level { color } else { line-subtle },
  ))
)

#let quadrant(label, headline: none, headline-color: foreground, accent-bar: false, right-header: none, body) = block(
  width: 100%,
  height: 100%,
  fill: navy,
  radius: 0.35em,
  inset: (x: 1.15em, y: 0.9em),
  stroke: (
    top: if accent-bar { 1.8pt + accent } else { 0.6pt + line-subtle },
    rest: 0.6pt + line-subtle,
  ),
  [
    #block(
      width: 100%,
      below: if headline != none { 0.5em } else { 0.75em },
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(font: mono-font, size: 0.56em, fill: muted, tracking: 0.1em, upper(label)),
        if right-header != none { right-header },
      ),
    )
    #if headline != none [
      #block(
        below: 0.65em,
        text(size: 0.84em, weight: "semibold", fill: headline-color)[#headline],
      )
    ]
    #set text(size: 0.78em, fill: soft)
    #set par(leading: 0.52em)
    #set list(spacing: 0.48em, marker: text(fill: accent, [▸]))
    #body
  ],
)

#let project-slide(
  rank: 1,
  name: [],
  origin: "",
  goal: [],
  product: [],
  maturity: 4,
  stage-headline: "",
  stage-color: green,
  stage: [],
  traction-headline: "",
  traction-color: green,
  traction: [],
) = slide[
  #block(
    width: 100%,
    below: 1.05em,
    grid(
      columns: (1fr, auto),
      align: (left + bottom, right + bottom),
      [
        #block(
          below: 0.35em,
          text(font: mono-font, size: 0.58em, fill: accent, weight: "semibold", tracking: 0.1em)[
            #("EARTH LAB COMPETITOR 0" + str(rank))
          ],
        )
        #text(font: heading-font, size: 1.08em, fill: foreground)[#name]
      ],
      text(font: mono-font, size: 0.58em, fill: muted)[#origin],
    ),
  )

  #grid(
    columns: (1fr, 1fr),
    rows: (4.0cm, 4.8cm),
    column-gutter: 0.9em,
    row-gutter: 0.75em,
    quadrant("Goal", accent-bar: true)[#goal],
    quadrant("Product")[#product],
    quadrant(
      "Development Stage",
      headline: stage-headline,
      headline-color: stage-color,
      right-header: maturity-dots(maturity, color: stage-color),
    )[#stage],
    quadrant(
      "Traction & Partners",
      headline: traction-headline,
      headline-color: traction-color,
    )[#traction],
  )
]

#let photo-card(img-path, caption, fit: "cover", bg: bg-space, pad: 0pt) = block(
  width: 100%,
  height: 9.55cm,
  fill: navy,
  radius: 0.35em,
  clip: true,
  stroke: 0.6pt + line-subtle,
  grid(
    rows: (1fr, auto),
    box(
      width: 100%,
      height: 100%,
      clip: true,
      fill: bg,
      inset: pad,
      align(center + horizon, image(img-path, width: 100%, height: 100%, fit: fit)),
    ),
    block(
      width: 100%,
      inset: (x: 0.9em, y: 0.65em),
      stroke: (top: 0.6pt + line-subtle),
      text(font: mono-font, size: 0.56em, fill: soft)[#caption],
    ),
  ),
)

#let visual-slide(
  rank: 1,
  name: [],
  origin: "",
  img1: "",
  cap1: "",
  fit1: "cover",
  bg1: bg-space,
  pad1: 0pt,
  img2: "",
  cap2: "",
  fit2: "cover",
  bg2: bg-space,
  pad2: 0pt,
) = slide[
  #block(
    width: 100%,
    below: 1.05em,
    grid(
      columns: (1fr, auto),
      align: (left + bottom, right + bottom),
      [
        #block(
          below: 0.35em,
          text(font: mono-font, size: 0.58em, fill: accent, weight: "semibold", tracking: 0.1em)[
            #("EARTH LAB COMPETITOR 0" + str(rank) + "  ·  VISUALS")
          ],
        )
        #text(font: heading-font, size: 1.08em, fill: foreground)[#name]
      ],
      text(font: mono-font, size: 0.58em, fill: muted)[#origin],
    ),
  )

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.9em,
    photo-card(img1, cap1, fit: fit1, bg: bg1, pad: pad1),
    photo-card(img2, cap2, fit: fit2, bg: bg2, pad: pad2),
  )
]
