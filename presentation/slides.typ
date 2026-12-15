// Build: typst compile --font-path template/fonts slides.typ
#import "template/template.typ": *

#show: presentation

#slide[
  #set align(center)
  #grid(
    columns: (auto, auto, auto), gutter: 0.6em, align: horizon,
    image("template/assets/kratos-lockup-horizontal-on-dark.svg", height: 1.50cm),
    text(fill: accent, size: 1.25em)[×],
    image("figures/starlab-wordmark.png", height: 0.55cm),
  )
  #v(0.45em)
  #text(font: heading-font, size: 1.35em)[A robotic arm for Starlab]
  #v(0.55em)
  #image("figures/starlab-render.jpg", width: 65%, height: 7.1cm, fit: "contain", alt: "Starlab station concept in orbit")
  #v(0.2em)
  #text(size: 0.62em, fill: muted)[Exploratory discussion · Station artwork from the KRATOS Liftoff pitch]
]

#show: content-slides
#include "content/01_introduction.typ"
