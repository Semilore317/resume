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
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Software Engineering, Programming Principles and Paradigms, Computer Organization and Architecture",
    languages: "Java, C#, C++, TypeScript, Kotlin, Python, SQL, JavaScript",
    platforms: "Spring Boot, .NET, React, Angular, PostgreSQL, Kafka, Debezium, Liquibase",
    infrastructure_label: "Tools & Infrastructure",
    infrastructure: "Docker, Docker Compose, Azure, Git, GitHub, Linux",
  ),
  trading: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Computer Organization and Architecture, Probability II, Statistical Inference II",
    languages: "C#, C++, Java, Python, TypeScript, SQL",
    platforms: ".NET 10, WebSockets, REST APIs, xUnit, CMake",
    infrastructure_label: "Tools & Infrastructure",
    infrastructure: "PostgreSQL, Kafka, Docker, Azure, Git, GitHub, Linux",
  ),
  optiver: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Computer Organization and Architecture, Probability II, Statistical Inference II",
    languages: "C++, Python, Java, C#, TypeScript, SQL",
    platforms: "C++20, CMake, .NET 10, WebSockets, REST APIs, xUnit",
    infrastructure_label: "Systems & Infrastructure",
    infrastructure: "Linux, Git, Docker, PostgreSQL, Kafka, Azure, GitHub",
  ),
  fintech: (
    rosetta: false,
    vantage: true,
    skoll: false,
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: "Software Engineering, Systems Programming, Information Management Systems, Systems Analysis, Data Structures, Introduction to Algorithms, Programming Principles and Paradigms",
    languages: "Java, Kotlin, TypeScript, SQL, C#, Python",
    platforms: "Spring Boot, Ktor, REST APIs, PostgreSQL, Kafka, Debezium, Memgraph, Server-Sent Events",
    infrastructure_label: "Infrastructure & Security",
    infrastructure: "Docker, Docker Compose, Azure, JWT, Spring Security, Git, GitHub, Linux",
  ),
  health_insurance: (
    rosetta: false,
    vantage: true,
    skoll: false,
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: "Software Engineering, Systems Programming, Information Management Systems, Systems Analysis, Data Structures, Introduction to Algorithms, Programming Principles and Paradigms",
    languages: "Java, Kotlin, TypeScript, SQL, C#, Python",
    platforms: "Spring Boot, Ktor, REST APIs, PostgreSQL, Kafka, Debezium, Memgraph, Server-Sent Events",
    infrastructure_label: "Infrastructure & Security",
    infrastructure: "Docker, Docker Compose, Azure, JWT, Spring Security, Git, GitHub, Linux",
  ),
  career_fair: (
    rosetta: false,
    vantage: true,
    skoll: false,
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Software Engineering, Computer Organization and Architecture",
    languages: "TypeScript, Java, C#, C++, Kotlin, Python, SQL",
    platforms: "React, Angular, Spring Boot, .NET, PostgreSQL, Kafka, Debezium, Memgraph",
    infrastructure_label: "Tools & Infrastructure",
    infrastructure: "Docker, Docker Compose, Azure, Git, GitHub, Linux",
  ),
  meta_pe: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: true,
    runestone: false,
    track: "meta_pe",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Computer Organization and Architecture, Software Engineering",
    languages: "Python, C#, C++, Java, TypeScript, SQL",
    platforms: ".NET 10, xUnit, CMake, PostgreSQL, Docker",
    infrastructure_label: "Systems & Protocols",
    infrastructure: "Linux/UNIX, TCP/IP, HTTP, WebSockets, REST, GitHub Actions, Git",
  ),
  meta_network: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: true,
    runestone: false,
    track: "meta_network",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Computer Organization and Architecture, Software Engineering",
    languages: "Python, C#, C++, Java, Shell, PowerShell",
    platforms: ".NET 10, xUnit, CMake, Docker, GitHub Actions",
    infrastructure_label: "Networking & Systems",
    infrastructure: "TCP/IP, HTTP, WebSockets, REST, Linux/UNIX, Git",
  ),
).at(variant)

#let show_rosetta = profile.rosetta
#let show_vantage = profile.vantage
#let show_skoll = profile.skoll
#let show_unpacker = profile.unpacker
#let show_runestone = profile.runestone
#let meta_track = profile.track
// -------------------------------------------------------------

#let name = "Abraham Bankole"
#let tagline = if variant == "meta_pe" {
  "Production & Systems Engineer | Computer Science Student"
} else if variant == "meta_network" {
  "Network & Systems Engineer | Computer Science Student"
} else if variant == "career_fair" {
  "Backend & Systems Software Engineer | Computer Science Student"
} else if variant == "health_insurance" {
  "Software Engineer | Health Insurance Technology"
} else {
  "Software Engineer | Computer Science Student"
}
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
  paper: if variant == "optiver" { "a4" } else { "us-letter" },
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
  "Researcher & Software Engineer | LLL Laboratory",
  "TypeScript, React, Python, Geospatial Data",
  "Remote | Jun 2026 - Present",
)
#if meta_track != "base" {
  bullets(
    [Engineered a reproducible Python pipeline over nine European Commission GHSL rasters, enabling browser-based comparison of population and built-surface change across 563,450 equal-area 200 m cells for 2000, 2010, and 2020.],
    [Consolidated 16 graphs and 100 source records into a provenance-aware model, with automated source, coverage, and provenance checks before evidence reached the research interface.],
  )
} else if variant in ("trading", "optiver") {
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
  "Section Leader (Volunteer) | Stanford Code in Place X",
  "Selected to lead weekly small-group sessions in introductory programming as part of Stanford University's Code in Place X program.",
  text(style: "italic")[Oct 2026 – Present],
)
#v(0.5em)

#entry(
  "Backend Intern | SkillsForge",
  "Java 21, Spring Boot, Spring Security, PostgreSQL, Liquibase",
  "Ibadan, Nigeria | Jan 2026 - Mar 2026",
)
#if meta_track != "base" {
  bullets(
    [Implemented validated expense APIs, stateless JWT authentication, permission-gated transaction flows, and user-scoped data access in a shared Spring Boot backend.],
    [Replaced automatic Hibernate schema generation with Liquibase migrations for user accounts and transaction ownership, making PostgreSQL schema changes repeatable across environments.],
  )
} else {
  bullets(
    [Implemented validated expense APIs, stateless JWT authentication, permission-gated transaction flows, and user-scoped data access in a shared Spring Boot backend.],
    ..if variant not in ("trading", "optiver") {
      ([Added Liquibase migrations for user accounts and transaction ownership, replacing automatic Hibernate schema generation with controlled PostgreSQL schema changes.],)
    } else {
      ()
    },
  )
}

// ============================================================
= Projects

#if show_unpacker [
  #entry(
    link("https://github.com/Semilore317/Unpacker")[Unpacker | GitHub],
    "C#, .NET, Avalonia, Linux, FPM, GitHub Actions",
    "Jan 2026 - Present",
  )
  #bullets(
    [Built a Linux desktop workflow that extracts five tar archive formats, discovers executables, generates launchers and .desktop entries, and creates DEB, RPM, or Pacman packages through FPM.],
    [Automated user-local and system-wide installation with package-manager detection, dependency inspection, symlink creation, desktop integration, and tracked files for clean removal.],
  )
]

#entry(
  link("https://github.com/Semilore317/valkyrie-dotnet")[Valkyrie | GitHub],
  "C#, .NET 10, WebSockets, Angular, TypeScript, xUnit, FluentAssertions",
  "Jun 2026 - Present",
)
#let valkyrie_bullets = (
  [Built a multi-instrument .NET 10 exchange simulator from scratch, combining a limit order book and matching engine with .NET REST/WebSocket APIs and an Angular dashboard.],
  [Designed the order book for O(log n) best-price access and O(1) average order lookup and cancellation using sorted price levels, indexed order IDs, FIFO queues, and integer-cent pricing.],
  [Verified matching, order-book, REST/WebSocket, and LOBSTER replay behavior with 86 passing xUnit tests; streamed synthetic and historical market data into the Angular dashboard.],
)
#let meta_valkyrie_bullets = (
  [Built a multi-instrument exchange simulator with FIFO and pro-rata matching, integer-cent pricing, O(log n) best-price access, and O(1) average order lookup and cancellation.],
  [Verified matching, order-book, REST/WebSocket, and LOBSTER replay behavior with 86 passing xUnit tests; exposed synthetic and historical feeds through REST and WebSocket APIs.],
)
#if meta_track != "base" {
  bullets(..meta_valkyrie_bullets)
} else if variant == "fintech" {
  bullets(valkyrie_bullets.at(0), valkyrie_bullets.at(2))
} else {
  bullets(..valkyrie_bullets)
}

#if show_skoll [
  #entry(
    link("https://github.com/Semilore317/skoll-cpp")[Skoll | GitHub],
    "C++20, CMake, IXWebSocket, nlohmann/json, doctest",
    "Aug 2026",
  )
  #if meta_track == "meta_network" {
    bullets(
      [Built a C++20 participant engine that translates WebSocket events into local order-book, fill, position, and profit-and-loss state while routing order execution through REST.],
      [Enforced 10-second connection and transfer timeouts plus HTTP response validation; covered replay, book, portfolio, and strategy behavior with 14 doctest cases.],
    )
  } else if meta_track == "meta_pe" {
    bullets(
      [Built a C++20 participant engine that consumes WebSocket market data, maintains a local book, submits REST orders, tracks positions and profit and loss, and runs a market-making strategy.],
      [Made strategy runs reproducible by capturing traffic to JSONL and replaying it through the live message path; covered replay, book, portfolio, and strategy behavior with 14 doctest cases.],
    )
  } else {
    bullets(
      [Built a C++20 trading client that consumes Valkyrie WebSocket data, maintains a local book replica, submits REST orders, and tracks position and mark-to-market P\&L.],
      [Captured WebSocket payloads to JSONL and replayed them through the live message handler; covered replay, book, portfolio, and strategy behavior with 14 doctest cases.],
    )
  }
]

#if show_runestone [
  #entry(
    link("https://github.com/Semilore317/RuneStone-Bank")[RuneStone-Bank | GitHub],
    "Java 21, Kotlin, Spring Boot, Kafka, PostgreSQL, Debezium, Docker, Azure",
    "Nov 2025 - Present",
  )
  #let runestone_bullets = (
    [Structured a Java/Kotlin modular monolith into user/security, transaction, statement, and email domains, using service interfaces for synchronous calls and Kafka events for notifications.],
    [Secured stateless JWT APIs with method-level ownership checks, restricting credit/debit to admins and transfers, histories, profiles, and statements to account owners.],
    [Implemented a transactional outbox for account and transfer events, capturing PostgreSQL WAL with Debezium and routing Kafka events to Kotlin email listeners.],
  )
  #if variant in ("trading", "optiver") {
    bullets(runestone_bullets.at(2))
  } else if variant in ("fintech", "health_insurance") {
    bullets(..runestone_bullets)
  } else {
    bullets(runestone_bullets.at(1), runestone_bullets.at(2))
  }
]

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
  ([*Java mentor*, taught object-oriented design, data structures, and REST APIs to around 30 students through weekly university sessions.],)
} else {
  ()
}

#bullets(
  [*Top 20 in Nigeria*, IEEEXtreme 19.0, the IEEE 24-hour global programming competition.],
  [*Top 50 Finalist and Team Lead*, SquadCo National Hackathon. Judged on API performance and system design.],
  [*3rd Place*, Quasito Systems Design Hackathon.],
  ..instructor_achievement,
)
