#import "../template/template.typ": *

#let flow(..steps) = grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  gutter: 0.55em,
  align: horizon,
  ..steps.pos().enumerate().map(((i, step)) => {
    let item = card(align(center, step), accent-top: i == 0)
    if i == 0 { (item,) } else { (text(fill: accent)[→], item) }
  }).flatten(),
)

#slide[
  = Where do experiments still need crew?

  #v(0.6em)
  #text(fill: soft)[Example workflow to discuss with Starlab]

  #v(0.8em)
  #flow([*Set up* \ Swap a tray], [*Run* \ Load a sample], [*Recover* \ Inspect or reset])

  #v(1.15em)
  #text(font: heading-font, size: 1.05em)[Which steps could move to ground control?]
]

#slide[
  = What we could build together

  #grid(
    columns: (1.9fr, 1fr),
    gutter: 1em,
    [
      #image("../figures/arm-concept.jpg", width: 100%, height: 7cm, fit: "cover", alt: "Concept of a compact arm loading an experiment cartridge")
      #text(size: 0.62em, fill: muted)[Concept illustration · Example task]
    ],
    [
      #text(size: 1.08em)[A compact arm for work inside the station.]
      #v(0.75em)
      #card(title: "Operate remotely")[Control the arm from Earth.]
      #v(0.45em)
      #card(title: "Automate repeatable steps")[Keep a human available for exceptions.]
    ],
  )
]

#slide[
  = Start on the ground with the SO-101

  #grid(
    columns: (1fr, 2fr),
    gutter: 1.05em,
    [
      #image("../figures/so101-gripper.jpg", width: 100%, height: 6.5cm, fit: "cover", alt: "SO-101 gripper with a wrist camera")
      #link("https://github.com/TheRobotStudio/SO-ARM100")[#text(size: 0.6em, fill: muted)[SO-101 gripper · The Robot Studio]]
    ],
    [
      #text(size: 1.08em)[Which workflow should we test together?]
      #v(0.7em)
      #flow([Pick a task], [Try it on the bench], [Review the results])
      #v(0.8em)
      #text(size: 0.85em, fill: soft)[Measure task success, operator time and manual interventions.]
    ],
  )
]
