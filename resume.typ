// ============================================================
// Abraham Bankole — resume
// Typst. Compile:  typst compile resume.typ
// Live preview:    typst watch resume.typ
// ============================================================

// ---- variant selection -------------------------------------
// Chosen at build time:  typst compile --input variant=trading resume.typ
// Falls back to "general" when no --input is given.
#let variant = sys.inputs.at("variant", default: "general")
#let include_instructor = sys.inputs.at("instructor", default: "without") == "with"

#let profile = (
  general: (rosetta: true,  vantage: false, skoll: true,  summary: false),
  trading: (rosetta: false, vantage: false, skoll: true,  summary: true),
  fintech: (rosetta: false, vantage: true,  skoll: false, summary: true),
).at(variant)

#let show_rosetta = profile.rosetta
#let show_vantage = profile.vantage
#let show_skoll = profile.skoll
#let show_summary = profile.summary
// -------------------------------------------------------------

#let name = "Abraham Bankole"
#let tagline = "Software Engineer | CS Major"
#let contact = (
  "Lagos, Nigeria",
  link("mailto:abraham.oluwasemilore.bankole@gmail.com")[abraham.oluwasemilore.bankole\@gmail.com],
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
  set list(indent: 0.55em, spacing: 0.28em, marker: [•])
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
  #text(size: 8.4pt)[#contact.join([ #sym.bar.v ])]
]

#if show_summary [
  #v(0.35em)
  #set text(size: 9.4pt)
  Software-engineering-focused CS major driven more by curiosity about how systems behave than
  by credentials. Comfortable ranging from low-level detail to high-level design, with a bias
  toward correctness and ordering under load.
]

// ============================================================
= Education

#entry(
  "University of Ibadan",
  "B.Sc. Computer Science",
  "Ibadan, Nigeria",
)
#v(-0.8em)
#align(right)[#text(size: 9pt, style: "italic")[Expected July 2028]]

// ============================================================
= Technical Skills

#set text(size: 9.5pt)
*Languages:* Java, C\#, TypeScript, Kotlin, Python, SQL (PostgreSQL), JavaScript, C++ \
*Data & Messaging:* PostgreSQL, Memgraph, Apache Kafka, Debezium (CDC), Liquibase \
*Infrastructure:* Docker, Docker Compose, AWS, Azure, Git/GitHub, Linux
#set text(size: 10pt)

// ============================================================
= Experience

#entry(
  "SkillsForge — Backend Intern",
  "Java 21, Spring Boot, Spring Security, PostgreSQL, Liquibase",
  "Jan – Mar 2026",
)
#bullets(
  [Shipped four merged pull requests to a shared expense-tracker backend, implementing expense creation and retrieval endpoints with validation and controller-service-DTO separation.],
  [Implemented stateless JWT signup/login and permission-gated transaction APIs with Spring Security, BCrypt password hashing, and user-scoped data access.],
  [Added Liquibase and authored PostgreSQL migrations for user accounts and transaction ownership, with Hibernate schema generation disabled.],
)

// ============================================================
= Projects

#entry(
  "Valkyrie",
  "C#, .NET 10, ASP.NET Core, WebSockets, Angular, TypeScript, xUnit, FluentAssertions",
  "Jun 2026 – Present",
)
#bullets(
  [Built a multi-instrument .NET 10 exchange simulator from scratch, combining a limit order book and matching engine with ASP.NET Core REST/WebSocket APIs and an Angular dashboard.],
  [Used sorted price levels, hash-indexed order IDs, and doubly linked FIFO queues for O(log n) best-price access, O(1) average order lookup/unlinking, and exact integer-cent pricing.],
  [Streamed multi-instrument books and trades over WebSockets from selectable synthetic and LOBSTER sources; computed session buy/sell VWAP and maker execution share in Angular.],
)

#if show_skoll [
  #entry(
    "Sköll",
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
  "Nov 2025 – Present",
)
#bullets(
  [Structured a Java/Kotlin modular monolith into user/security, transaction, statement, and email domains, using service interfaces for synchronous calls and Kafka events for notifications.],
  [Secured stateless JWT APIs with method-level ownership checks, restricting credit/debit to admins and transfers, histories, profiles, and statements to account owners.],
  [Implemented a transactional outbox for account and transfer events, capturing PostgreSQL WAL with Debezium and routing Kafka events to Kotlin email listeners.],
  [Automated GraalVM native-image builds, Docker publishing, and Azure VM deployment with GitHub Actions; provisioned PostgreSQL, Kafka, and Debezium locally with Docker Compose.],
)

#if show_vantage [
#entry(
  "Vantage",
  "TypeScript, Kotlin, Ktor, Memgraph, REST APIs, Server-Sent Events, Docker",
  "May 2026",
)
#bullets(
  [Stood up a real-time transaction-auditing layer, as measured by live ingestion of payment-gateway webhooks end-to-end, by pairing a TypeScript dashboard with an async JVM backend alongside one other engineer at Nigeria's largest fintech hackathon.],
  [Made ingested payment data usable by downstream consumers, as measured by fully OpenAPI-documented REST routes, by building the webhook-ingestion layer against live payment gateways.],
  [Delivered fraud signals to the client in real time, as measured by continuous trust-score and telemetry updates with no polling, by implementing SSE streaming handlers in Ktor.],
  [Surfaced mule-account rings from raw transaction data, as measured by clustered account relationships visible in-graph, by loading relational tracking data into Memgraph and modelling dependencies via Docker Compose.],
)
]

#if show_rosetta [
#entry(
  "Rosetta",
  "Java, Gson, rule-based NLP, recursive-descent parsing",
  "May 2026",
)
#bullets(
  [Built a rule-based Yorùbá interpreter in Java with a hand-written lexer and recursive-descent parser that emits ASTs for noun, verb, prepositional, and compound-sentence structures.],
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
  [*Top 20 in Nigeria*, IEEEXtreme 19.0, IEEE's 24-hour global programming competition.],
  [*Top 50 Finalist and Team Lead*, SquadCo National Hackathon. Judged on API performance and system design.],
  [*3rd Place*, Quasito Systems Design Hackathon.],
  [*Technical Lead*, Stalwart Crest Students Innovation Club.],
  ..instructor_achievement,
)
