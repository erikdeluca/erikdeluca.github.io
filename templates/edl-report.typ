// Colori brand EDL
#let edl-paper = rgb("#FAF9F8")
#let edl-ink = rgb("#1C191B")
#let edl-plum = rgb("#6B3E54")
#let edl-plum-tint = rgb("#DFD3D8")
#let edl-slate = rgb("#2F6B7E")
#let edl-sage = rgb("#4A7856")
#let edl-sage-tint = rgb("#E4EAE5")
#let edl-muted = rgb("#5A5357")
#let edl-hairline = rgb("#E2DDE0")

#set page(
  paper: "a4",
  margin: (top: 2.4cm, bottom: 2.2cm, left: 2.2cm, right: 2.2cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Hanken Grotesk", size: 8.5pt, fill: edl-muted)
      #grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        [#image("assets/wordmark/wordmark-general-light.svg", height: 14pt)],
        [Erik De Luca · Statistical Analysis Report],
      )
      #v(-4pt)
      #line(length: 100%, stroke: 0.6pt + edl-plum-tint)
    ]
  },
  footer: context [
    #line(length: 100%, stroke: 0.6pt + edl-hairline)
    #v(-4pt)
    #set text(font: "IBM Plex Mono", size: 8pt, fill: edl-muted)
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      [erikdeluca.it],
      [#counter(page).display("1 / 1", both: true)],
    )
  ],
)

// Stile tabelle scientifiche (booktabs-like)
#set table(
  stroke: (_, y) => (
    top: if y == 0 { 1.2pt + edl-ink } else if y == 1 { 0.7pt + edl-plum } else { none },
    bottom: 0.4pt + edl-hairline,
  ),
  inset: (x: 8pt, y: 6pt),
  fill: (_, y) => if y == 0 { edl-plum-tint.lighten(35%) } else { none },
)

// Stile blocchi codice
#show raw.where(block: true): block.with(
  fill: rgb("#F2EEF0"),
  stroke: 0.5pt + edl-hairline,
  inset: 10pt,
  radius: 4pt,
  width: 100%,
)
