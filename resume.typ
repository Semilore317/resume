// ============================================================
// Abraham Bankole — resume
// Typst. Compile:  typst compile resume.typ
// Live preview:    typst watch resume.typ
// ============================================================

// ---- variant selection -------------------------------------
// Chosen at build time:  typst compile --input variant=trading resume.typ
// Falls back to "general" when no --input is given.
#let variant = sys.inputs.at("variant", default: "general")

#let profile = (
  general: (rosetta: true,  vantage: false, summary: false),
  trading: (rosetta: false, vantage: false, summary: true),
  fintech: (rosetta: false, vantage: true,  summary: true),
  full:    (rosetta: true,  vantage: true,  summary: false),
).at(variant)

#let show_rosetta = profile.rosetta
#let show_vantage = profile.vantage
#let show_summary = profile.summary
// -------------------------------------------------------------

#let name = "Abraham Bankole"
#let tagline = "Backend-Focused SWE | CS Major"
#let contact = (
  "Lagos, Nigeria",
  link("mailto:abraham.o.bankole@gmail.com")[abraham.o.bankole\@gmail.com],
  link("https://abrahambankole.dev")[abrahambankole.dev],
  link("https://linkedin.com/in/abraham-bankole")[linkedin.com/in/abraham-bankole],
  link("https://github.com/Semilore317")[github.com/Semilore317],
)

#set page(
  paper: "us-letter",
  margin: (x: 0.5in, y: 0.42in),
)

#set text(font: "New Computer Modern", size: 9.8pt)
#set par(justify: false, leading: 0.5em)

// --- section heading: small caps + rule ------------------------
#show heading.where(level: 1): it => block(
  width: 100%,
  above: 0.7em,
  below: 0.45em,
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
  set list(indent: 0.55em, spacing: 0.34em, marker: [•])
  set text(size: 9.2pt)
  v(0.12em)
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
  #text(size: 9pt)[#contact.join([ #sym.bar.v ])]
]

#if show_summary [
  #v(0.35em)
  #set text(size: 9.4pt)
  Backend engineer working on transaction processing and market structure. I have written a
  limit order book and matching engine in C\#, and a core banking service in Spring Boot that
  moves state changes to Kafka through Debezium. Most interested in correctness and ordering
  under load.
]

// ============================================================
= Education

#entry(
  "University of Ibadan",
  "B.Sc. Computer Science",
  "Ibadan, Nigeria",
)
#v(-0.8em)
#align(right)[#text(size: 9pt, style: "italic")[Expected June 2028]]

// ============================================================
= Technical Skills

#set text(size: 9.5pt)
*Languages:* Java, C\#, TypeScript, Kotlin, Python, SQL (PostgreSQL), JavaScript, C/C++ \
*Frameworks & APIs:* Spring Boot, .NET 10, Ktor, REST APIs, OpenAPI/Swagger, Spring Security, React \
*Data & Messaging:* PostgreSQL, Memgraph, Apache Kafka, Debezium (CDC), Liquibase \
*Cloud & DevOps:* Docker, Docker Compose, AWS, Azure, Git/GitHub, CI/CD Pipelines, Linux
#set text(size: 10pt)

// ============================================================
= Projects

#entry(
  "Valkyrie",
  "C\#, .NET 10, xUnit, FluentAssertions",
  "July 2026",
)
#bullets(
  [Wrote a limit order book and matching engine in C\# without using exchange libraries. The book, the matching loop and the allocation maths are all mine.],
  [Implemented FIFO price-time priority and pro-rata matching, switchable from config. Pro-rata splits incoming volume across resting orders by size and hands out leftover lots by largest remainder, falling back to arrival time on ties.],
  [Best bid/ask reads are O(log n) off a sorted set of price levels. Cancels are O(1): the order entry is itself the linked-list node, so a cancel is a pointer splice.],
  [Prices are integer cents, not doubles, which keeps floating-point rounding out of the fill path.],
  [Logging runs on a background writer fed by a thread-safe queue, so file I/O never blocks matching. 36 xUnit tests cover the book, both algorithms and the allocation edge cases.],
  // [Exposed the engine over REST once the gateway PR is merged.]  <-- uncomment after merge
)

#entry(
  "RuneStone-Bank",
  "Java 21, Spring Boot, Apache Kafka, PostgreSQL, Liquibase, Azure, Docker",
  "May 2026",
)
#bullets(
  [Broke a monolithic core banking application into separate transaction, authorisation, statement and mail modules, each able to be pulled out as its own service.],
  [Built role-based REST APIs behind Spring Security for downstream account actions.],
  [Replaced polling between state writes and notifications with a transactional outbox. Debezium streams the Postgres WAL straight to Kafka.],
  // [Added a Redis layer for <what you actually cached>, cutting <what it cut>.]  <-- fill in after this week
  [Ran the services in Docker and versioned schema changes with Liquibase, so local and Azure stay in step.],
)

#if show_vantage [
#entry(
  "Vantage",
  "TypeScript, Kotlin, Ktor, Memgraph, REST APIs, Server-Sent Events, Docker",
  "May 2026",
)
#bullets(
  [Built a real-time transaction auditing layer with one other engineer at Nigeria's largest fintech hackathon: a TypeScript dashboard over an async JVM backend.],
  [Wrote the REST routes that take in webhooks from live payment gateways, documented with OpenAPI.],
  [Pushed trust scores and fraud telemetry to the client over SSE handlers in Ktor.],
  [Loaded transaction data into Memgraph to find clusters of mule accounts.],
)
]

#if show_rosetta [
#entry(
  "Rosetta",
  "Java, data structures and algorithms, formal language and automata theory",
  "June 2026",
)
#bullets(
  [Wrote a lexer and a rule-based parser from scratch to read and format nested Yoruba syntax.],
  [Used custom graph and tree traversals for lookup and translation rather than pulling in a parsing library.],
  [Serialised tokens and grammar rules with GSON, checked against a test suite covering 24 grammar rules.],
)
]

// ============================================================
= Achievements

#bullets(
  [*Top 50 Finalist and Team Lead*, SquadCo National Hackathon. Judged on API performance and system design.],
  [*3rd Place*, Quasito Systems Design Hackathon.],
  [*Technical Lead*, Stalwart Crest Students Innovation Club.],
  [*Java instructor*, weekly university sessions for around 30 students. Object-oriented design, data structures, REST APIs.],
)
