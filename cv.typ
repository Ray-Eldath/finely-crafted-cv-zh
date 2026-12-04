#import "@preview/finely-crafted-cv:0.3.0": company-heading as fc-company-heading, job-heading as fc-job-heading, resume

// adopted from: https://github.com/swaits-typst-packages/finely-crafted-cv/blob/main/src/constants.typ
#let SECTION_HEADING_SIZE = 0.7em
#let SECTION_HEADING_WEIGHT = "bold"
#let SECTION_HEADING_HRULE_STROKE = 0.75pt + black.lighten(25%)
#let SECTION_HEADING_SPACE_ABOVE = 1em
#let SECTION_HEADING_SPACE_BELOW = 0.5em

#let hrule(stroke: 1pt + black) = block(
  above: 0.5em,
  below: 0em,
  breakable: false,
  line(length: 100%, stroke: stroke),
)

#let resume-template(
  lang: none,
  last-updated: none,
  ..args,
) = context {
  let body = args.pos().first()
  let name = args.named().at("name", default: none)
  let tagline = args.named().at("tagline", default: none)
  let contacts = args.named().at("icon-contact-header", default: none)

  if target() == "html" {
    if lang != none { set text(lang: lang) }
    show smallcaps: it => it.body
    show regex("[\u{E000}-\u{F8FF}\u{F0000}-\u{FFFFD}]"): none
    show list: it => html.elem("ul", it.children.map(c => html.elem("li", c.body)).join())

    if name != none { html.elem("h1", name) }
    if tagline != none { par(emph(tagline)) }
    if contacts != none { par(contacts.map(item => item.at(1)).join([ | ])) }
    body
    if last-updated != none {
      par(emph([Last updated: #last-updated.display("[month repr:long] [day], [year]")]))
    }
  } else {
    show regex("Last updated: [A-Za-z]+ [0-9]+, [0-9]+"): [
      Last updated: #last-updated.display("[month repr:long] [day], [year]")
    ]

    if lang != none { set text(lang: lang) }
    show link: underline
    set list(spacing: 0.8em, marker: (text(font: "Arial")[•], [‣], [–]))

    show: resume.with(..args.named())

    set heading(numbering: none)
    show heading.where(level: 1): it => block(
      above: SECTION_HEADING_SPACE_ABOVE,
      below: SECTION_HEADING_SPACE_BELOW,
      breakable: false,
    )[
      #text(size: SECTION_HEADING_SIZE, weight: SECTION_HEADING_WEIGHT)[#upper(it.body)]
      #hrule(stroke: SECTION_HEADING_HRULE_STROKE)
    ]

    body
  }
}

#let company-heading(name, start: none, end: none, icon: none, body) = context {
  if target() == "html" {
    heading(level: 2)[
      #name#if start != none [ (#start -- #end)]
    ]
    body
  } else {
    fc-company-heading(name, start: start, end: end, icon: icon, body)
  }
}

#let job-heading(title, location: none, start: none, end: none, comment: none, body) = context {
  if target() == "html" {
    let meta = if location != none and start != none {
      [#location; #start#if end != none [ -- #end]]
    } else if location != none {
      location
    } else if start != none {
      [#start#if end != none [ -- #end]]
    } else {
      none
    }
    par[#title#if comment != none [ — #comment]#if meta != none [ | #meta]]
    body
  } else {
    fc-job-heading(title, location: location, start: start, end: end, comment: comment, body)
  }
}

#let project-heading(name, url, keywords, ..args) = context {
  if target() == "html" {
    let start = args.named().at("start", default: none)
    let end = args.named().at("end", default: none)
    let body = args.pos().first()
    heading(level: 2)[#link(url, name)#if start != none [ (#start#if end != none [ -- #end])]]
    par(emph(keywords))
    body
  } else {
    fc-job-heading(
      [#link(url, name) #math.bar.v.double _ #keywords _],
      ..args,
    )
  }
}

#let school-heading(name, start: none, end: none, icon: none, aside: none, body) = context {
  if target() == "html" {
    company-heading(name, start: start, end: end)[#body#if aside != none [\ #aside]]
  } else {
    fc-company-heading(name, start: start, end: end, icon: icon)[
      #if aside == none {
        body
      } else {
        grid(
          columns: (1fr, auto),
          column-gutter: 1em,
          align: (left + top, right + top),
          body, box(aside),
        )
      }
    ]
  }
}
