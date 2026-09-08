// ============================================================
// Abraham Bankole - resume
// Typst. Compile:  typst compile resume.typ
// Live preview:    typst watch resume.typ
// ============================================================

// ---- variant selection -------------------------------------
// Chosen at build time:  typst compile --input variant=trading resume.typ
// Falls back to "general" when no --input is given.
#let variant = sys.inputs.at("variant", default: "general")
#let include_instructor = sys.inputs.at("instructor", default: "without") == "with"

#let profile = (
  general: (
    rosetta: false,
    vantage: false,
    skoll: true,
    summary: none,
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Software Engineering, Programming Principles and Paradigms, Computer Organization and Architecture",
    languages: "Java, C#, TypeScript, Kotlin, Python, SQL, JavaScript, C++",
    platforms: "Spring Boot, ASP.NET Core, React, Angular, PostgreSQL, Kafka, Debezium, Liquibase",
    infrastructure_label: "Tools & Infrastructure",
    infrastructure: "Docker, Docker Compose, Azure, Git, GitHub, Linux",
  ),
  trading: (
    rosetta: false,
    vantage: false,
    skoll: true,
    summary: [Computer Science student building exchange infrastructure, trading clients, and data-intensive systems. Interested in deterministic processing, market-data delivery, correctness under load, and reproducible analysis.],
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Computer Organization and Architecture, Probability II, Statistical Inference II",
    languages: "C#, C++, Java, Python, TypeScript, SQL",
    platforms: ".NET 10, ASP.NET Core, WebSockets, REST APIs, xUnit, CMake",
    infrastructure_label: "Tools & Infrastructure",
    infrastructure: "PostgreSQL, Kafka, Docker, Azure, Git, GitHub, Linux",
  ),
  fintech: (
    rosetta: false,
    vantage: true,
    skoll: false,
    summary: [Computer Science student building reliable financial systems across payments, transaction processing, fraud analysis, and event-driven backends, with a focus on data integrity, security, auditability, and real-time delivery.],
    coursework: "Software Engineering, Systems Programming, Information Management Systems, Systems Analysis, Data Structures, Introduction to Algorithms, Programming Principles and Paradigms",
    languages: "Java, Kotlin, TypeScript, SQL, C#, Python",
    platforms: "Spring Boot, Ktor, REST APIs, PostgreSQL, Kafka, Debezium, Memgraph, Server-Sent Events",
    infrastructure_label: "Infrastructure & Security",
    infrastructure: "Docker, Docker Compose, Azure, JWT, Spring Security, Git, GitHub, Linux",
  ),
).at(variant)

#let show_rosetta = profile.rosetta
#let show_vantage = profile.vantage
#let show_skoll = profile.skoll
#let summary = profile.summary
// -------------------------------------------------------------

#let name = "Abraham Bankole"
#let tagline = "Software Engineer | Computer Science Student"
#let contact = (
  "Lagos, Nigeria",
  link("tel:+2349034883874")[+234 903 488 3874],
  link("mailto:abraham.oluwasemilore.bankole@gmail.com")[abraham.oluwasemilore.bankole\@gmail.com],
)
#let profiles = (
  link("https://abrahambankole.dev")[abrahambankole.dev],
  link("https://linkedin.com/in/abraham-bankole")[linkedin.com/in/abraham-bankole],
  link("https://github.com/Semilore317")[github.com/Semilore317],
)

#set page(
  paper: "us-letter",
  margin: (x: 0.5in, y: 0.36in),
)

#set text(font: "New Computer Modern", size: 9.6pt)
#set par(justify: false, leading: 0.46em)

// --- section heading: small caps + rule ------------------------
#show heading.where(level: 1): it => block(
  width: 100%,
  above: 0.55em,
  below: 0.38em,
)[
  #set text(size: 11pt, weight: "bold")
  #smallcaps(it.body)
  #v(-0.55em)
  #line(length: 100%, stroke: 0.5pt)
]

// --- entry: title left, date right -----------------------------
#let entry(title, meta, date) = block(width: 100%, below: 0.3em)[
  #grid(
    columns: (1fr, auto),
    align: (left, right),
    [*#title*], [#date],
  )
  #if meta != none [
    #v(-0.45em)
    #text(size: 9pt, style: "italic")[#meta]
  ]
]

// --- tight bullet list -----------------------------------------
#let bullets(..items) = {
  set list(indent: 0.55em, spacing: 0.28em, marker: [-])
  set text(size: 9.1pt)
  v(0.1em)
  list(..items)
}

// ============================================================
// HEADER
// ============================================================
#align(center)[
  #text(size: 20pt, weight: "bold")[#name]
  #v(-0.4em)
  #text(size: 10pt)[#tagline]
  #v(-0.3em)
  #text(size: 8.4pt)[#contact.join([ #sym.bar.v ])] \
  #text(size: 8.4pt)[#profiles.join([ #sym.bar.v ])]
]

#if summary != none [
  #v(0.35em)
  #set text(size: 9.4pt)
  #summary
]

// ============================================================
= Education

#entry(
  "University of Ibadan",
  "Bachelor of Science (B.Sc.) in Computer Science",
  "Ibadan, Nigeria",
)
#v(-0.8em)
#align(right)[#text(size: 9pt, style: "italic")[Expected Graduation: July 2028]]
#v(-0.15em)
#text(size: 8.9pt)[*Relevant Coursework:* #profile.coursework]

// ============================================================
= Technical Skills

#set text(size: 9.5pt)
*Languages:* #profile.languages \
*Frameworks & Data:* #profile.platforms \
*#profile.infrastructure_label:* #profile.infrastructure
#set text(size: 10pt)

// ============================================================
= Experience

#entry(
  "Researcher & Software Engineer | Lex te Loo Labs",
  "TypeScript, React, Python, Geospatial Data",
  "Remote | Jun 2026 - Present",
)
#if variant == "trading" {
  bullets(
    [Enabled browser-based comparison of modelled population and built-surface change across 563,450 equal-area 200 m cells for 2000, 2010, and 2020 by engineering a reproducible pipeline over nine European Commission GHSL rasters.],
  )
} else {
  bullets(
    [Built an accessible React research platform organizing 42 Lagos urban-development questions across stakeholders, research lenses, and evidence relationships.],
    [Enabled browser-based comparison of modelled population and built-surface change across 563,450 equal-area 200 m cells for 2000, 2010, and 2020 by engineering a reproducible pipeline over nine European Commission GHSL rasters.],
  )
}

#entry(
  "Backend Intern | SkillsForge",
  "Java 21, Spring Boot, Spring Security, PostgreSQL, Liquibase",
  "Ibadan, Nigeria | Jan 2026 - Mar 2026",
)
#bullets(
  [Built validated expense APIs, stateless JWT authentication, permission-gated transaction flows, and user-scoped data access for a shared Spring Boot backend.],
  ..if variant != "trading" {
    ([Added Liquibase migrations for user accounts and transaction ownership, replacing automatic Hibernate schema generation with controlled PostgreSQL schema changes.],)
  } else {
    ()
  },
)

// ============================================================
= Projects

#entry(
  "Valkyrie",
  "C#, .NET 10, ASP.NET Core, WebSockets, Angular, TypeScript, xUnit, FluentAssertions",
  "Jun 2026 - Present",
)
#let valkyrie_bullets = (
  [Built a multi-instrument .NET 10 exchange simulator from scratch, combining a limit order book and matching engine with ASP.NET Core REST/WebSocket APIs and an Angular dashboard.],
  [Designed the order book for O(log n) best-price access and O(1) average order lookup and cancellation using sorted price levels, indexed order IDs, FIFO queues, and integer-cent pricing.],
  [Streamed multi-instrument books and trades over WebSockets from selectable synthetic and LOBSTER sources; computed session buy/sell VWAP and maker execution share in Angular.],
)
#if variant == "fintech" {
  bullets(..valkyrie_bullets.slice(0, 2))
} else {
  bullets(..valkyrie_bullets)
}

#if show_skoll [
  #entry(
    "Skoll",
    "C++20, CMake, IXWebSocket, nlohmann/json, doctest",
    "Aug 2026",
  )
  #bullets(
    [Built a C++20 trading client that consumes Valkyrie WebSocket data, maintains a local book replica, submits REST orders, and tracks position and mark-to-market P\&L.],
    [Captured live WebSocket payloads to JSONL and replayed them in order through the same handler for repeatable offline strategy runs without sending orders.],
  )
]

#entry(
  "RuneStone-Bank",
  "Java 21, Kotlin, Spring Boot, Kafka, PostgreSQL, Debezium, Docker, Azure",
  "Nov 2025 - Present",
)
#let runestone_bullets = (
  [Structured a Java/Kotlin modular monolith into user/security, transaction, statement, and email domains, using service interfaces for synchronous calls and Kafka events for notifications.],
  [Secured stateless JWT APIs with method-level ownership checks, restricting credit/debit to admins and transfers, histories, profiles, and statements to account owners.],
  [Implemented a transactional outbox for account and transfer events, capturing PostgreSQL WAL with Debezium and routing Kafka events to Kotlin email listeners.],
)
#if variant == "trading" {
  bullets(runestone_bullets.at(2))
} else if variant == "fintech" {
  bullets(..runestone_bullets)
} else {
  bullets(runestone_bullets.at(1), runestone_bullets.at(2))
}

#if show_vantage [
#entry(
  "Vantage",
  "TypeScript, Kotlin, Ktor, Memgraph, REST APIs, Server-Sent Events, Docker",
  "May 2026",
)
#bullets(
  [Built a real-time transaction-auditing layer that ingested live payment-gateway webhooks through an asynchronous Kotlin backend and exposed documented REST routes to downstream consumers.],
  [Delivered continuous trust-score and telemetry updates without polling by implementing server-sent event handlers in Ktor.],
  [Surfaced mule-account rings by modelling transaction relationships in Memgraph and presenting clustered account dependencies in a TypeScript dashboard.],
)
]

#if show_rosetta [
#entry(
  "Rosetta",
  "Java, Gson, rule-based NLP, recursive-descent parsing",
  "May 2026",
)
#bullets(
  [Built a rule-based Yoruba interpreter in Java with a hand-written lexer and recursive-descent parser that emits ASTs for noun, verb, prepositional, and compound-sentence structures.],
  [Merged three JSON/JSONL lexicons through Gson into a normalized symbol table, resolving diacritic variants and part-of-speech ambiguity during tokenization.],
  [Implemented morphological analysis, Levenshtein spelling suggestions, and rule-based grapheme-to-phoneme conversion with IPA output.],
)
]

// ============================================================
= Achievements

#let instructor_achievement = if include_instructor {
  ([*Java instructor*, weekly university sessions for around 30 students. Object-oriented design, data structures, REST APIs.],)
} else {
  ()
}

#bullets(
  [*Top 20 in Nigeria*, IEEEXtreme 19.0, the IEEE 24-hour global programming competition.],
  [*Top 50 Finalist and Team Lead*, SquadCo National Hackathon. Judged on API performance and system design.],
  [*3rd Place*, Quasito Systems Design Hackathon.],
  ..instructor_achievement,
)
