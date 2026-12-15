// KRATOS Top 5 Competitors — Clean 10-Slide Keyword + Visuals Deck
// Build: make top5-competitors
#import "../../template/template.typ": *

#show: presentation
#show: content-slides

// --- Minimal Layout Components --------------------------------------------

#let maturity-dots(level, color: green) = stack(
  dir: ltr,
  spacing: 0.2em,
  ..range(1, 6).map(i => rect(
    width: 0.72cm,
    height: 3.5pt,
    radius: 1.5pt,
    fill: if i <= level { color } else { line-subtle },
  ))
)

#let quadrant(label, headline: none, headline-color: foreground, accent-bar: false, right-header: none, body) = block(
  width: 100%,
  height: 100%,
  fill: navy,
  radius: 0.35em,
  inset: (x: 1.15em, y: 0.9em),
  stroke: (
    top: if accent-bar { 1.8pt + accent } else { 0.6pt + line-subtle },
    rest: 0.6pt + line-subtle,
  ),
  [
    #block(
      width: 100%,
      below: if headline != none { 0.5em } else { 0.75em },
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(font: mono-font, size: 0.56em, fill: muted, tracking: 0.1em, upper(label)),
        if right-header != none { right-header },
      ),
    )
    #if headline != none [
      #block(
        below: 0.65em,
        text(size: 0.84em, weight: "semibold", fill: headline-color)[#headline],
      )
    ]
    #set text(size: 0.78em, fill: soft)
    #set par(leading: 0.52em)
    #set list(spacing: 0.48em, marker: text(fill: accent, [▸]))
    #body
  ],
)

#let project-slide(
  rank: 1,
  name: [],
  origin: "",
  goal: [],
  product: [],
  maturity: 3,
  stage-headline: "",
  stage-color: amber,
  stage: [],
  starlab-headline: "",
  starlab-color: green,
  starlab: [],
) = slide[
  // Minimal header: rank kicker + title
  #block(
    width: 100%,
    below: 1.05em,
    grid(
      columns: (1fr, auto),
      align: (left + bottom, right + bottom),
      [
        #block(
          below: 0.35em,
          text(font: mono-font, size: 0.58em, fill: accent, weight: "semibold", tracking: 0.1em)[
            #("COMPETITOR 0" + str(rank))
          ],
        )
        #text(font: heading-font, size: 1.08em, fill: foreground)[#name]
      ],
      text(font: mono-font, size: 0.58em, fill: muted)[#origin],
    ),
  )

  // Clean 2x2 keyword grid
  #grid(
    columns: (1fr, 1fr),
    rows: (4.0cm, 4.8cm),
    column-gutter: 0.9em,
    row-gutter: 0.75em,
    quadrant("Goal", accent-bar: true)[#goal],
    quadrant("Product")[#product],
    quadrant(
      "Development Stage",
      headline: stage-headline,
      headline-color: stage-color,
      right-header: maturity-dots(maturity, color: stage-color),
    )[#stage],
    quadrant(
      "Starlab Connection",
      headline: starlab-headline,
      headline-color: starlab-color,
    )[#starlab],
  )
]

#let photo-card(img-path, caption) = block(
  width: 100%,
  height: 9.55cm,
  fill: navy,
  radius: 0.35em,
  clip: true,
  stroke: 0.6pt + line-subtle,
  grid(
    rows: (1fr, auto),
    box(
      width: 100%,
      height: 100%,
      clip: true,
      fill: bg-space,
      image(img-path, width: 100%, height: 100%, fit: "cover"),
    ),
    block(
      width: 100%,
      inset: (x: 0.9em, y: 0.65em),
      stroke: (top: 0.6pt + line-subtle),
      text(font: mono-font, size: 0.56em, fill: soft)[#caption],
    ),
  ),
)

#let visual-slide(
  rank: 1,
  name: [],
  origin: "",
  img1: "",
  cap1: "",
  img2: "",
  cap2: "",
) = slide[
  // Minimal header matching the summary slide
  #block(
    width: 100%,
    below: 1.05em,
    grid(
      columns: (1fr, auto),
      align: (left + bottom, right + bottom),
      [
        #block(
          below: 0.35em,
          text(font: mono-font, size: 0.58em, fill: accent, weight: "semibold", tracking: 0.1em)[
            #("COMPETITOR 0" + str(rank) + "  ·  VISUALS")
          ],
        )
        #text(font: heading-font, size: 1.08em, fill: foreground)[#name]
      ],
      text(font: mono-font, size: 0.58em, fill: muted)[#origin],
    ),
  )

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.9em,
    photo-card(img1, cap1),
    photo-card(img2, cap2),
  )
]

// ==========================================================================
// SLIDE 1 — Redwire Space & Honda
// ==========================================================================
#project-slide(
  rank: 1,
  name: [Redwire Space & Honda],
  origin: "US · LU · JP",
  goal: [
    - Microgravity lab automation
    - Sample & locker handling
    - Offset smaller commercial crews
  ],
  product: [
    - *STAARK* modular robotic arm
    - *Honda* tactile multi-fingered hand
    - Automated lockers (*PIL-BOX*, *ADSEP*)
  ],
  maturity: 3,
  stage-headline: "Ground Qualified / Integration",
  stage-color: amber,
  stage: [
    - STAARK arm ground-qualified
    - Joint system unveiled *Oct 2026*
    - No orbital demo date yet
  ],
  starlab-headline: "Direct Partner",
  starlab-color: green,
  starlab: [
    - Implementation & channel partner
    - Supplies ROSA solar & payload hardware
    - Reserved Starlab payload capacity
  ],
)

#visual-slide(
  rank: 1,
  name: [Redwire Space & Honda],
  origin: "US · LU · JP",
  img1: "figures/01_redwire_honda_full.jpg",
  cap1: "STAARK Arm + Honda Tactile Hand",
  img2: "figures/01_redwire_staark.jpg",
  cap2: "STAARK Ground Qualification Hardware",
)

// ==========================================================================
// SLIDE 2 — Icarus Robotics
// ==========================================================================
#project-slide(
  rank: 2,
  name: [Icarus Robotics],
  origin: "US",
  goal: [
    - Intravehicular (IVA) station chores
    - Cargo unpacking & inventory
    - Teleoperation → embodied AI
  ],
  product: [
    - *Joy* free-flying cabin robot
    - Fan-propelled 6-DOF mobility
    - Dual *7-DOF* dexterous arms
  ],
  maturity: 3,
  stage-headline: "ISS Demo Contracted (2027)",
  stage-color: amber,
  stage: [
    - *\$6.1M* seed round (Sept 2025)
    - Parabolic flights done (Sept 2026)
    - *Joyride-1* ISS demo in *2027*
  ],
  starlab-headline: "Strategic (via Voyager)",
  starlab-color: amber,
  starlab: [
    - ISS contract with Voyager (Mar 2026)
    - Advising on robot-friendly interiors
    - No direct Starlab hardware deal yet
  ],
)

#visual-slide(
  rank: 2,
  name: [Icarus Robotics],
  origin: "US",
  img1: "figures/02_icarus_joy_payload.jpg",
  cap1: "Joy Dual-Arm Free-Flyer (Proto 05)",
  img2: "figures/02_icarus_trr.jpg",
  cap2: "Zero-G Parabolic Flight Test (Sept 2026)",
)

// ==========================================================================
// SLIDE 3 — GITAI
// ==========================================================================
#project-slide(
  rank: 3,
  name: [GITAI],
  origin: "US · JP",
  goal: [
    - Autonomous robotics-as-a-service
    - Cut astronaut labor costs
    - Assembly & servicing (ISAM)
  ],
  product: [
    - *S1* internal IVA arm
    - *S2* dual-arm external system
    - *S10* 10 m commercial station arm
  ],
  maturity: 4,
  stage-headline: "ISS Flight-Proven (TRL 7)",
  stage-color: green,
  stage: [
    - S1 internal ISS demo (2021)
    - S2 external ISS demo (2024)
    - Scaling servicing & lunar contracts
  ],
  starlab-headline: "Indirect / Historical",
  starlab-color: amber,
  starlab: [
    - Bishop Airlock pathfinder (Voyager)
    - Demonstrated IVA & EVA readiness
    - No formal Starlab contract
  ],
)

#visual-slide(
  rank: 3,
  name: [GITAI],
  origin: "US · JP",
  img1: "figures/03_gitai_s1.jpg",
  cap1: "S1 Internal Bishop Airlock Demo",
  img2: "figures/03_gitai_s2.jpg",
  cap2: "S2 External Dual-Arm System",
)

// ==========================================================================
// SLIDE 4 — Space Applications Services
// ==========================================================================
#project-slide(
  rank: 4,
  name: [Space Applications Services],
  origin: "BE",
  goal: [
    - Plug-and-play automated experiments
    - Modular orbital robotics
    - European commercial lab pipeline
  ],
  product: [
    - *ICE Cubes* automated ISS racks
    - Walking robotic manipulators
    - *HOTDOCK®* modular interfaces
  ],
  maturity: 4,
  stage-headline: "ISS Operational + Robotics R&D",
  stage-color: green,
  stage: [
    - ICE Cubes operational on ISS
    - Robotics in proto-flight R&D
    - Ground *Space Innovation Labs*
  ],
  starlab-headline: "Equity Owner & Partner",
  starlab-color: green,
  starlab: [
    - Joined Starlab JV (*Oct 2025*)
    - Leads European payload integration
    - Avionics & mission operations
  ],
)

#visual-slide(
  rank: 4,
  name: [Space Applications Services],
  origin: "BE",
  img1: "figures/04_spaceapps_icecubes.jpg",
  cap1: "ICE Cubes Facility on ISS Columbus",
  img2: "figures/04_spaceapps_wm.jpg",
  cap2: "MOSAR Walking Manipulator & HOTDOCK",
)

// ==========================================================================
// SLIDE 5 — MDA Space
// ==========================================================================
#project-slide(
  rank: 5,
  name: [MDA Space],
  origin: "CA",
  goal: [
    - Core station robotic infrastructure
    - External payload installation
    - Maintenance & vehicle servicing
  ],
  product: [
    - *MDA SKYMAKER™* arm suite
    - *Canadarm* / *Canadarm3* heritage
    - External robotics & interfaces
  ],
  maturity: 4,
  stage-headline: "Manufacturing & Qualification",
  stage-color: green,
  stage: [
    - Starlab passed NASA CCDR (*Feb 2026*)
    - Flight hardware manufacturing active
    - Target launch: *2029*
  ],
  starlab-headline: "Equity Owner & Provider",
  starlab-color: green,
  starlab: [
    - Joined Starlab JV (*May 2024*)
    - Official Starlab robotics supplier
    - External arm & mission operations
  ],
)

#visual-slide(
  rank: 5,
  name: [MDA Space],
  origin: "CA",
  img1: "figures/05_mda_skymaker.png",
  cap1: "MDA SKYMAKER Robotic Arm",
  img2: "figures/05_mda_starlab_ext.png",
  cap2: "Starlab External Config with SKYMAKER",
)
