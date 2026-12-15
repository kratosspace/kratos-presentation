// KRATOS Presentation Deck
// Build: typst compile --font-path template/fonts slides.typ
// Watch: typst watch --font-path template/fonts slides.typ
#import "template/template.typ": *

#show: presentation

#cover-slide(
  title: [KRATOS],
  subtitle: [Kinetic Resistance And Training Optimization System],
  authors: ("Team KRATOS",),
  date: [2026-12-15],
)

#show: content-slides

#include "content/01_introduction.typ"

// Uncomment when adding citations to main.bib:
// #slide[
//   = References
//
//   #bibliography("main.bib", style: "ieee")
// ]
