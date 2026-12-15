// Build: typst compile --font-path template/fonts slides.typ
#import "template/template.typ": *

#show: presentation

#cover-slide(
  title: [What could we automate on Starlab?],
  subtitle: [A conversation about research and operations inside the station],
  authors: ("Team KRATOS",),
)

#show: content-slides

#include "content/01_introduction.typ"
