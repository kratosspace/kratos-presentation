// Included from slides.typ.
#import "../template/template.typ": *

#slide[
  = The challenge inside the station

  #v(0.8em)
  #text(size: 1.2em)[When an experiment needs physical handling, someone on board has to be available.]

  #v(1em)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    card(title: "Recurring work", accent-top: true)[
      Load samples, swap trays or adjust instruments.
    ],
    card(title: "When something goes wrong")[
      Check a setup, inspect a connection or reset equipment.
    ],
  )
]

#slide[
  = What we want to build together

  #v(0.8em)
  #text(size: 1.2em)[A compact robotic arm that can handle physical tasks inside Starlab.]

  #v(1em)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    card(title: "Operate from Earth", accent-top: true)[
      Let a ground operator carry out a task and confirm the result.
    ],
    card(title: "Automate repeatable steps")[
      Repeat well-defined movements with operator supervision.
    ],
  )
]

#slide[
  = Start on the ground with the SO-101

  #v(0.8em)
  #text(size: 1.2em)[Use the SO-101 arm to try tasks with representative equipment.]

  #v(1em)
  #card(title: "What we'd like to learn from Starlab", accent-top: true)[
    Which tasks still require crew time, and which could we test together?
  ]

  #v(0.8em)
  Measure task success, operator time and manual interventions.
]
