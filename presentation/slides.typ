// Build: typst compile --font-path template/fonts slides.typ
#import "template/template.typ": *

#show: presentation

#cover-slide(
  title: [A robotic arm for Starlab],
  subtitle: [KRATOS × Starlab discussion],
)

#show: content-slides

#include "content/01_introduction.typ"
