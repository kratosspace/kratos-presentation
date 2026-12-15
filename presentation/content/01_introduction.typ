// Section 01: Introduction
// Included from slides.typ.
#import "../template/template.typ": *

#section-slide("01", "Introduction")

#slide[
  = Slide Title

  #grid(
    columns: (1fr, 1fr),
    gutter: 1.5em,
    card(title: "Overview", accent-top: true)[
      - Replace this template slide with your content.
      - Add new section files in `content/` and `#include` them in `slides.typ`.
      - Use `#only(2)[...]` or `#uncover("2-")[...]` for Polylux incremental reveals.
    ],
    placeholder([Figure or presio media(...)]),
  )

  // Example: embedding a video that plays in presio (https://presio.ch)
  // while showing a poster image in standard PDF viewers:
  //
  // #media(
  //   path("../figures/demo.mp4"),
  //   placeholder: image("../figures/demo_poster.jpg", width: 100%),
  //   controls: false,
  //   autoplay: true,
  //   loop: true,
  //   width: 100%,
  // )
]
