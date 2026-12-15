#import "../template/template.typ": *

#let photo(path, alt, height: 8.4cm) = image(
  path, width: 100%, height: height, fit: "cover", alt: alt,
)

#let note(body) = text(size: 0.64em, fill: muted, body)

#slide[
  = Where do experiments still need crew?

  #grid(
    columns: (1.65fr, 1fr),
    gutter: 0.95em,
    [
      #photo("../figures/orbital-experiment.jpg", "Illustration of an astronaut operating an experiment in a glovebox")
      #note[Illustration of hands-on experiment work]
    ],
    [
      #card(accent-top: true)[
        *Set up* \
        Swap trays or connect hardware.

        *Run* \
        Load samples or operate an instrument.

        *Recover* \
        Inspect, adjust or reset equipment.
      ]
    ],
  )
]

#slide[
  = Autonomous where it can be. Remote when needed.

  #grid(
    columns: (1fr, 1fr), gutter: 0.7em,
    [
      #photo("../figures/dual-arm-concept.jpg", "Two SO-101-inspired arms working at a lab bench", height: 6.3cm)
      #v(0.2em)
      #text(weight: "semibold")[Autonomous] · Repeat validated steps, like moving a sample.
    ],
    [
      #photo("../figures/vr-operator.jpg", "Operator wearing a VR headset with two tracked hand controllers", height: 6.3cm)
      #v(0.2em)
      #text(weight: "semibold")[Teleoperated] · A ground operator handles unfamiliar tasks or takes over when needed.
    ],
  )
  #v(0.35em)
  #link("https://huggingface.co/docs/lerobot/main/isaac_teleop")[#note[Concept illustrations · LeRobot XR reference]]
]

#slide[
  = Start on the ground with the SO-101

  #grid(
    columns: (1.55fr, 1fr), gutter: 1.2em,
    [
      #v(0.45em)
      #card(title: "March · Bench prototype", accent-top: true)[
        Build an SO-101 test setup with cameras and representative lab hardware.
      ]
      #v(0.55em)
      #card(title: "May · Proposed operator trial")[
        Invite ESA astronaut Marco Sieber to operate the prototype and give feedback.
      ]
      #v(0.75em)
      #text(fill: soft, size: 0.82em)[Which workflow could we try with a Starlab payload team?]
    ],
    align(center)[
      #image("../figures/marco-sieber.png", height: 7.65cm, fit: "contain", alt: "ESA astronaut Marco Sieber")
      #note[Marco Sieber · Photo from the KRATOS Liftoff pitch]
    ],
  )
]

#let milestone(date, title) = align(center)[
  #text(fill: accent, size: 0.72em, weight: "semibold", date)
  #v(0.14em)
  #circle(radius: 3pt, fill: accent)
  #v(0.12em)
  #text(size: 0.87em, weight: "semibold", title)
]

#let portrait(path, name) = card(align(center)[
  #image(path, height: 2.45cm, fit: "contain")
  #v(0.22em)
  #text(size: 0.72em, weight: "semibold", name)
])

#slide[
  = Team and proposed timeline

  #v(0.5em)
  #place(dy: 1.12cm, line(length: 100%, stroke: 1pt + accent))
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr), gutter: 0.5em,
    milestone([MAR 2027], [SO-101 prototype]),
    milestone([MAY 2027], [Proposed Marco Sieber trial]),
    milestone([FALL 2027], [Zero-g flight target]),
    milestone([2028+], [Explore Starlab integration]),
  )
  #v(1.2em)
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr), gutter: 0.55em,
    portrait("../figures/klaus.png", [Klaus Möri]),
    portrait("../figures/nicolas.png", [Nicolas Dexter]),
    portrait("../figures/fabrizio.png", [Fabrizio Marti]),
    portrait("../figures/sejohn.png", [Sejohn Uruthiralingam]),
  )
]
