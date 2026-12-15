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
  = Operate an arm from Earth

  #grid(
    columns: (1fr, 1fr), gutter: 0.7em,
    [
      #photo("../figures/vr-operator.jpg", "Operator wearing a VR headset and holding two tracked controllers", height: 6.3cm)
      #v(0.2em)
      #text(weight: "semibold")[On Earth] · VR headset and hand controllers
    ],
    [
      #photo("../figures/arm-concept.jpg", "Concept arm loading a sample cartridge in a station lab", height: 6.3cm)
      #v(0.2em)
      #text(weight: "semibold")[On station] · Arm, gripper and cameras
    ],
  )
  #v(0.4em)
  #text(fill: soft, size: 0.8em)[Hand motion drives the arm. Cameras send the operator a live view.]
  #h(0.6em)
  #link("https://huggingface.co/docs/lerobot/main/isaac_teleop")[#note[Concept illustrations · LeRobot XR reference]]
]

#slide[
  = Start on the ground with the SO-101

  #grid(
    columns: (1.6fr, 1fr), gutter: 0.95em,
    [
      #image("../figures/so101-bench.svg", width: 100%)
      #note[Bench schematic · Optional pair of SO-101 arms]
    ],
    [
      #card(title: "First build", accent-top: true)[
        One SO-101 arm, a camera and mock lab hardware.
      ]
      #v(0.6em)
      #card(title: "If the task needs two hands")[
        Add a second arm so one gripper can hold while the other works.
      ]
    ],
  )
  #v(0.7em)
  #text(font: heading-font, size: 0.92em)[Which task could we try with a Starlab payload team?]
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
    columns: (1fr, 1fr, 1fr), gutter: 0.5em,
    milestone([MAR 2027], [SO-101 prototype]),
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
