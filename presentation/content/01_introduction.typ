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
  #v(0.5em)
  #text(size: 0.88em, fill: soft)[Routine handling takes crew time away from work that needs an astronaut.]
]

#let earth = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32' fill='none' stroke='#e8edf9' stroke-width='1.7'><circle cx='16' cy='16' r='12'/><ellipse cx='16' cy='16' rx='5' ry='12'/><path d='M4 16h24M6 10h20M6 22h20'/></svg>"),
  format: "svg", width: 0.88cm,
)
#let station = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32' fill='none' stroke='#e8edf9' stroke-width='1.7'><path d='M3 16h26M16 6v20'/><rect x='12' y='9' width='8' height='14' rx='3'/><rect x='2' y='10' width='7' height='12' rx='1'/><rect x='23' y='10' width='7' height='12' rx='1'/><path d='M3 13h5m-5 6h5m16-6h5m-5 6h5'/></svg>"),
  format: "svg", width: 0.88cm,
)

#slide[
  = How the arm frees up crew time

  #grid(
    columns: (1fr, 1fr), gutter: 0.7em,
    [
      #photo("../figures/vr-operator.jpg", "Ground operator with a VR headset and motion controllers", height: 5.35cm)
      #text(weight: "semibold", size: 0.83em)[Ground takeover] #text(size: 0.78em)[· An operator steps in when needed.]
    ],
    [
      #photo("../figures/dual-arm-workflow.jpg", "Overhead concept view of two arms handling a lab sample", height: 5.35cm)
      #text(weight: "semibold", size: 0.83em)[Autonomy by default] #text(size: 0.78em)[· Run routine steps on board.]
    ],
  )
  #v(0.5em)
  #align(center, text(size: 0.78em, fill: soft)[If the robot gets stuck, ground control can take over.])
  #v(0.3em)
  #grid(
    columns: (1fr, 1.35fr, 1fr), align: center + horizon, gutter: 0.3em,
    [#earth \ #text(size: 0.72em, weight: "semibold")[Earth · VR operator]],
    [
      #text(fill: accent, size: 0.72em)[Motion commands →] #linebreak()
      #text(fill: soft, size: 0.72em)[← Live camera view]
    ],
    [#station \ #text(size: 0.72em, weight: "semibold")[Station · Robot arms]],
  )
]

#slide[
  = Start on the ground with the SO-101

  #grid(
    columns: (1fr, 1fr), gutter: 0.9em,
    align(center)[
      #block(width: 100%, height: 5.85cm, fill: navy, radius: 0.25em)[
        #align(center + horizon, image("../figures/so101-follower.jpg", width: 97%, height: 5.6cm, fit: "contain", alt: "SO-101 follower arm"))
      ]
      #text(weight: "semibold")[March · Bench prototype] #linebreak()
      #link("https://huggingface.co/docs/lerobot/main/en/so101")[#note[SO-101 follower · LeRobot]]
    ],
    align(center)[
      #block(width: 100%, height: 5.85cm, fill: navy, radius: 0.25em)[
        #align(center + bottom, image("../figures/marco-sieber.png", height: 5.65cm, fit: "contain", alt: "ESA astronaut Marco Sieber"))
      ]
      #text(weight: "semibold")[May · Proposed operator trial] #linebreak()
      #note[Invite Marco Sieber to operate the prototype.]
    ],
  )
  #v(0.5em)
  #card(accent-top: true)[
    #text(size: 0.85em)[Start with the small SO-101 and swappable grippers. Scale to a larger arm once reach and payload needs are clear.]
  ]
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
