// =========================================================================
// Erik De Luca — Curriculum Vitae (Typst, Brand-Aligned & ATS-Friendly)
// Compilazione: ./cv/build.sh
// =========================================================================

// Palette brand erikdeluca.it
#let edl-ink        = rgb("#1C191B")
#let edl-plum       = rgb("#6B3E54")
#let edl-plum-tint  = rgb("#DFD3D8")
#let edl-slate      = rgb("#2F6B7E")
#let edl-sage       = rgb("#4A7856")
#let edl-sage-tint  = rgb("#E4EAE5")
#let edl-muted      = rgb("#5A5357")
#let edl-hairline   = rgb("#E2DDE0")

// Dati opzionali iniettati da CLI (--input) per la versione privata
#let contact-email   = sys.inputs.at("email", default: "info@de-luca.it")
#let contact-phone   = sys.inputs.at("phone", default: none)
#let contact-address = sys.inputs.at("address", default: none)

// Impostazioni pagina e metadati PDF
#set document(
  title: "Erik De Luca - Curriculum Vitae",
  author: "Erik De Luca",
)

#set page(
  paper: "a4",
  margin: (top: 1.5cm, bottom: 1.55cm, left: 1.5cm, right: 1.5cm),
  footer: context [
    #line(length: 100%, stroke: 0.5pt + edl-hairline)
    #v(-4pt)
    #set text(font: "IBM Plex Mono", size: 7.5pt, fill: edl-muted)
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      [Erik De Luca · #link("https://erikdeluca.it")[erikdeluca.it]],
      [Page #counter(page).display("1 of 1", both: true)],
    )
  ],
)

// Tipografia base (spaziatura ariosa e bilanciata su 2 pagine)
#set text(
  font: "Hanken Grotesk",
  size: 9.7pt,
  fill: edl-ink,
  lang: "en",
)

#set par(
  justify: false,
  leading: 0.65em,
  spacing: 0.72em,
)

#set list(
  indent: 0.4em,
  body-indent: 0.5em,
  spacing: 0.48em,
  marker: text(fill: edl-plum, weight: "bold")[•],
)

#show link: it => text(fill: edl-slate)[#it]

// Helper strutturali (colonna singola, lineari per i parser ATS)
#let cv-section(title) = {
  v(1.05em)
  block(breakable: false, sticky: true)[
    #text(font: "Bitter", size: 12pt, weight: "bold", fill: edl-plum)[#upper(title)]
    #v(-0.42em)
    #line(length: 100%, stroke: 1.1pt + edl-plum-tint)
    #v(0.25em)
  ]
}

#let cv-entry(role, org: none, period: none, location: none, body) = {
  block(breakable: false)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 8pt,
      align: (left + bottom, right + bottom),
      text(font: "Bitter", size: 10.3pt, weight: "semibold", fill: edl-ink)[#role],
      if period != none {
        text(font: "IBM Plex Mono", size: 8.3pt, fill: edl-muted)[#period]
      },
    )
    #if org != none or location != none [
      #v(-0.32em)
      #grid(
        columns: (1fr, auto),
        column-gutter: 8pt,
        align: (left + top, right + top),
        if org != none {
          text(size: 9.3pt, weight: "semibold", fill: edl-slate)[#org]
        },
        if location != none {
          text(size: 8.7pt, style: "italic", fill: edl-muted)[#location]
        },
      )
    ]
    #v(0.18em)
    #body
  ]
  v(0.75em)
}

// Helper pubblicazioni (evita "et al." nascosti e doppi punti)
#let cv-pub(year, authors, title, venue, doi) = {
  block(breakable: false)[
    #grid(
      columns: (2.6em, 1fr),
      column-gutter: 6pt,
      align: (left + top, left + top),
      text(font: "IBM Plex Mono", size: 8.3pt, weight: "semibold", fill: edl-plum)[#year],
      [
        #authors "#title," #emph[#venue]. DOI: #link("https://doi.org/" + doi)[#doi].
      ],
    )
  ]
  v(0.45em)
}

// =========================================================================
// HEADER
// =========================================================================
#grid(
  columns: (1fr, auto),
  align: (left + horizon, right + horizon),
  [
    #text(font: "Bitter", size: 22pt, weight: "bold", fill: edl-ink)[
      #link("https://erikdeluca.it")[#text(fill: edl-ink)[Erik De Luca]]
    ]
    #v(-0.42em)
    #text(font: "Hanken Grotesk", size: 10.8pt, weight: "semibold", fill: edl-plum)[
      Biostatistician · Actuary · Data Scientist
    ]
  ],
  image("/assets/logos/favicon-hex.svg", width: 28pt),
)

#v(0.25em)

// Contatti divisi su 2 righe pulite
#let contact-row-1 = (
  if contact-address != none { contact-address } else { "Trieste, Italy" },
  link("mailto:" + contact-email)[#contact-email],
  if contact-phone != none { link("tel:" + contact-phone.replace(" ", ""))[#contact-phone] },
).filter(x => x != none)

#let contact-row-2 = (
  link("https://erikdeluca.it")[erikdeluca.it],
  link("https://linkedin.com/in/erikdeluca")[linkedin.com/in/erikdeluca],
  link("https://github.com/erikdeluca")[github.com/erikdeluca],
  link("https://orcid.org/0009-0009-8259-7974")[ORCID: 0009-0009-8259-7974],
)

#text(size: 8.6pt, fill: edl-muted)[
  #contact-row-1.join(text(fill: edl-plum)[ · ]) \
  #contact-row-2.join(text(fill: edl-plum)[ · ])
]

#v(0.6em)

// Summary box editoriale
#block(
  width: 100%,
  fill: edl-sage-tint.lighten(25%),
  stroke: (left: 2.5pt + edl-plum),
  inset: (x: 10pt, y: 7pt),
  radius: (right: 3pt),
)[
  #text(size: 9.5pt, fill: edl-ink)[
    Biostatistician and actuary with strong expertise in statistical modeling, automated data pipelines, and reproducible reporting, bringing analytical solutions autonomously from research and development to production.
  ]
]

// =========================================================================
// EXPERIENCE
// =========================================================================
#cv-section("Experience")

#cv-entry(
  "Biostatistician",
  org: "ASUGI - Giuliano Isontina University Health Authority",
  period: "November 2026 - Present",
  location: "Trieste, Italy (Hybrid)",
)[
  - Lead biostatistical analysis and data engineering in *R* for the *PROTECT Project*, a retrospective cohort study focused on cardiovascular secondary prevention.
  - Design reproducible data pipelines for cleaning, linking, and modeling longitudinal clinical cohort data.
]

#cv-entry(
  "Actuary - Motor Pricing",
  org: "Allianz S.p.A.",
  period: "July 2025 - October 2026",
  location: "Trieste, Italy",
)[
  - Independently developed technical analyses across the entire tariff process, including data preparation, overall rate requirement analysis, risk and behavioral modeling, and scenario testing to evaluate portfolio impact.
  - Performed GLM pricing analyses using Emblem, *Python*, and *SAS*, integrating workflows with *cloud* computing and storage.
  - Produced KPI reports, assessed model accuracy and quality, and independently developed Fleets and Automotive quotes.
]

#cv-entry(
  "Biostatistician",
  org: "ASUFC - Central Friuli Health Authority (SOC Accreditation, Quality and Clinical Risk)",
  period: "August 2023 - December 2024",
  location: "Udine, Italy (Hybrid)",
)[
  - Developed survey *data modeling pipelines in R* for HPV awareness studies, implementing missing value imputation, stratified demographic analyses, non-parametric tests (Kruskal-Wallis, McNemar), and zero-inflated quasi-Poisson regression models.
  - Generated statistical reports, visualizations, and tables for medical research papers, co-authoring peer-reviewed publications.
]

#cv-entry(
  "Actuary Intern - Actuarial Function",
  org: "Allianz SE",
  period: "May 2024 - November 2024",
  location: "Munich, Germany",
)[
  - Performed *loss modeling* for reserve evaluation using individual-level data techniques.
  - Tested reserve review methodologies in ResQ, specifically *bootstrapping* for development factor models (DFMs) and Stochastic Result Selection.
]

#cv-entry(
  "Elementary School Teacher",
  org: "MIUR - Ministry of Education and Merit",
  period: "February 2020 - November 2022",
  location: "Trieste, Italy",
)[
  - Served as primary school teacher and class coordinator.
]

// =========================================================================
// EDUCATION
// =========================================================================
#cv-section("Education")

#cv-entry(
  "MSc in Statistical and Actuarial Science",
  org: "University of Trieste",
  period: "September 2022 - October 2025",
  location: "Trieste, Italy",
)[
  - *Master's thesis on blood donation forecasting*: Developed a Hidden Markov Model with Generalized Linear Model emission probabilities, incorporating priors on transition and initial probabilities to combine Bayesian and frequentist approaches. Integrated the model into an online dashboard and presented the results at national conferences.
  - *Erasmus programme (University of Málaga, Spain)*: Completed actuarial and financial coursework in Spanish, strengthening statistical and analytical skills in a multicultural environment.
]

#cv-entry(
  "BSc in Statistics and Computer Science",
  org: "University of Trieste",
  period: "September 2018 - July 2022",
  location: "Trieste, Italy",
)[
  - *Thesis on machine learning in brewing science*: Developed decision tree models to recommend the most suitable beer style among 120+ styles, performed *cluster analyses on 700+ yeast strains*, and analyzed large homebrewing recipe datasets covering hops, barley, and yeast to extract biological and brewing insights.
]

// =========================================================================
// TECHNICAL SKILLS & LANGUAGES
// =========================================================================
#cv-section("Skills & Languages")

- *Programming & Data Science:* R (tidyverse, tidymodels, shiny, gt, renv, duckdb, ...), Python, SQL, SAS.
- *Actuarial & Statistical Methods:* GLMs, GAMs, Machine Learning, survival analysis, Hidden Markov Models, zero-inflated regression, loss reserving, bootstrapping, portfolio optimization.
- *Engineering & Reporting:* Docker, Git, GitHub, Quarto, Typst, Radar, Emblem, ResQ, automated pipelines and cloud workflows (Azure and Databricks).
- *Languages:* Italian (Native) · Spanish (C1) · English (B2).

// =========================================================================
// SELECTED PROJECTS
// =========================================================================
#cv-section("Selected Projects")

#cv-entry(
  [#link("https://erikdeluca.it")[Personal Website & Research Portfolio]],
  period: "Ongoing",
)[
  - Built a personal website with Quarto to publish reproducible reports, interactive analyses in R and Python, peer-reviewed publications, and conference presentations.
]

#cv-entry(
  [#link("https://erikdeluca.shinyapps.io/Life-Insurance-Portfolio-Dashboard/")[Life Insurance Portfolio Dashboard] #text(size: 8.5pt, fill: edl-muted)[(#link("https://github.com/erikdeluca/Portafoglio-assicurazioni-vita")[Source Code])]],
  period: "2021 - 2025",
)[
  - Designed and developed an interactive *Shiny* and Quarto dashboard for simulating homogeneous life insurance portfolios, allowing users to vary age, premiums, and mortality tables to analyze fund performance, risk, and ruin probability.
]

#cv-entry(
  [#link("https://github.com/cheshire-cat-ai/core")[Cheshire Cat - Open-Source AI Framework]],
  period: "2023 - 2024",
)[
  - Contributed to an open-source conversational AI framework powered by *LLMs*, deploying a privacy-preserving *local LLM* instance on a home server integrated with web and Telegram interfaces.
  - Built the #link("https://github.com/Furrmidable-Crew/Meow_Art")[Meow Art] plugin (image generation via OpenAI DALL-E APIs) and the #link("https://github.com/Pingdred/meowgram-client")[MeowGram] plugin for Telegram communication.
]

#cv-entry(
  "Quantitative Finance Competitions",
  period: "2023",
)[
  - #link("https://erikdeluca.it/projects/2023-10-15_MIPC_Asset_Allocator/")[*McGill International Portfolio Challenge*]: Designed an accumulation and decumulation investment plan for a Canadian private fund.
  - #link("https://rpubs.com/erik4399/Finance4Future")[*Starting Finance - Finance4Future*]: Built an optimized investment portfolio maximizing expected return while minimizing Value-at-Risk (VaR).
]

// =========================================================================
// PUBLICATIONS
// =========================================================================
#cv-section("Publications")

#cv-pub(
  "2025",
  [Brunelli, L., Valent, F., Comar, M., Suligoi, B., Salfa, M. C., Gianfrilli, D., Sesti, F., Capra, G., Casuccio, A., *De Luca, E.*, et al.],
  "Knowledge About HPV and the HPV Vaccine: Observational Study on a Convenience Sample of Adolescents from Select Schools in Three Regions in Italy",
  "Vaccines, 13(3), 227",
  "10.3390/vaccines13030227",
)

#cv-pub(
  "2024",
  [Gazzetta, S., Brunelli, L., Comar, M., Suligoi, B., Salfa, M. C., Gianfrilli, D., Sesti, F., Casuccio, A., Ferro, P., & *ESPRIT Study Collaboration Group*.],
  "ESPRIT study, analysis of the results of the pre-intervention survey in upper secondary schools",
  "European Journal of Public Health, 34(Suppl. 3), ckae144.1912",
  "10.1093/eurpub/ckae144.1912",
)

#cv-pub(
  "2024",
  [Brunelli, L., Valent, F., Comar, M., Suligoi, B., Salfa, M. C., Gianfrilli, D., Sesti, F., Restivo, V., Casuccio, A., & *ESPRIT Study Collaboration Group*.],
  "Study protocol for a pre/post study on knowledge, attitudes and behaviors regarding STIs and in particular HPV among Italian adolescents, teachers, and parents in secondary schools",
  "Frontiers in Public Health, 12, 1414631",
  "10.3389/fpubh.2024.1414631",
)
