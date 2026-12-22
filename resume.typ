// ============================================================
// Abraham Bankole - resume
// Typst. Compile:  typst compile resume.typ
// Live preview:    typst watch resume.typ
// ============================================================

// ---- variant selection -------------------------------------
// Chosen at build time:  typst compile --input variant=trading resume.typ
// Falls back to "general" when no --input is given.
#let variant = sys.inputs.at("variant", default: "general")
#let profile = (
  general: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: none,
    languages: "Java, C#, C++, TypeScript, Kotlin, Python, SQL, JavaScript",
    frameworks: "Spring Boot, .NET, React, Angular",
    data_label: "Data & Messaging",
    data: "PostgreSQL, Kafka, Debezium, Liquibase",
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
    frameworks: ".NET 10, WebSockets, REST APIs, xUnit, CMake",
    data_label: "Data & Messaging",
    data: "PostgreSQL, Kafka",
    infrastructure: "Docker, Azure, Git, GitHub, Linux",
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
    frameworks: "C++20, CMake, .NET 10, WebSockets, REST APIs, xUnit",
    data_label: "Data & Messaging",
    data: "PostgreSQL, Kafka",
    infrastructure: "Linux, Git, Docker, Azure, GitHub",
  ),
  autodesk: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: false,
    runestone: true,
    track: "base",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Software Engineering, Programming Principles and Paradigms, Computer Organization and Architecture",
    languages: "C++, C#, Java, TypeScript, Python, Kotlin, SQL",
    frameworks: "C++20, .NET 10, Spring Boot, React, Angular",
    data_label: "Data & Messaging",
    data: "PostgreSQL, Kafka, Debezium",
    infrastructure: "Git, GitHub, Docker, Linux, Azure",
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
    frameworks: "Spring Boot, Ktor, REST APIs, Server-Sent Events",
    data_label: "Data & Messaging",
    data: "PostgreSQL, Kafka, Debezium, Memgraph",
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
    frameworks: "React, Angular, Spring Boot, .NET",
    data_label: "Data & Messaging",
    data: "PostgreSQL, Kafka, Debezium, Memgraph",
    infrastructure: "Docker, Docker Compose, Azure, Git, GitHub, Linux",
  ),
  meta_pe: (
    rosetta: false,
    vantage: false,
    skoll: false,
    unpacker: false,
    runestone: true,
    track: "meta_pe",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Computer Organization and Architecture, Software Engineering",
    languages: "Python, C#, C++, Java, TypeScript, SQL",
    frameworks: ".NET 10, xUnit, CMake",
    data_label: "Data & Storage",
    data: "PostgreSQL",
    infrastructure: "Linux/UNIX, TCP/IP, HTTP, WebSockets, REST, GitHub Actions, Git",
  ),
  jump_systems: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: true,
    runestone: false,
    track: "jump_systems",
    coursework: "Operating Systems, Systems Programming, Computer Organization and Architecture, Data Structures, Introduction to Algorithms, Software Engineering",
    languages: "Python, C++, C#, Java, Shell, PowerShell",
    frameworks: ".NET 10, C++20, CMake, xUnit, doctest",
    data_label: "Networking & Protocols",
    data: "TCP/IP, HTTP, WebSockets, REST",
    infrastructure: "Linux/UNIX, Docker, Git, GitHub Actions",
  ),
  jump_ui: (
    rosetta: false,
    vantage: true,
    skoll: false,
    unpacker: false,
    runestone: false,
    track: "jump_ui",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Software Engineering, Computer Organization and Architecture",
    languages: "TypeScript, Python, JavaScript, Java, C#, SQL",
    frameworks: "React, Angular, REST APIs, Server-Sent Events",
    data_label: "Real-time Data & APIs",
    data: "WebSockets, REST, Server-Sent Events",
    infrastructure: "Linux, Git, Docker, GitHub Actions",
  ),
  linux_systems: (
    rosetta: false,
    vantage: false,
    skoll: false,
    unpacker: true,
    runestone: false,
    track: "base",
    coursework: "Operating Systems, Systems Programming, Computer Organization and Architecture, Data Structures",
    languages: "C#, C++20, Java, Bash, Python, SQL",
    frameworks: ".NET 10, Spring Boot, xUnit",
    data_label: "Data & Storage",
    data: "PostgreSQL, Liquibase",
    infrastructure: "Linux, CMake, CTest, FPM, Docker, GitHub Actions, Git",
  ),
  python_engineering: (
    rosetta: false,
    vantage: false,
    skoll: false,
    unpacker: false,
    runestone: false,
    track: "base",
    coursework: "Operating Systems, Systems Programming, Computer Organization and Architecture, Data Structures",
    languages: "Python, C#, Java, C++20, Bash, SQL",
    frameworks: "Typer, Pydantic, Pillow, boto3",
    data_label: "Data & Testing",
    data: "NumPy, Rasterio, PostgreSQL, unittest",
    infrastructure: "Linux, uv, Ruff, Pyright, GitHub Actions, FFmpeg, Docker, Git",
  ),
  meta_network: (
    rosetta: false,
    vantage: false,
    skoll: true,
    unpacker: false,
    runestone: false,
    track: "meta_network",
    coursework: "Data Structures, Introduction to Algorithms, Operating Systems, Systems Programming, Computer Organization and Architecture, Software Engineering",
    languages: "Python, C#, C++, Java, Shell, PowerShell",
    frameworks: ".NET 10, xUnit, CMake",
    data_label: "Protocols",
    data: "TCP/IP, HTTP, WebSockets",
    infrastructure: "Docker, GitHub Actions, Linux/UNIX, Git",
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
} else if variant == "jump_systems" {
  "Systems & Infrastructure Engineer | Computer Science Student"
} else if variant == "meta_network" {
  "Network & Systems Engineer | Computer Science Student"
} else if variant == "jump_ui" {
  "UI & Software Engineer | Computer Science Student"
} else if variant == "career_fair" {
  "Backend & Systems Software Engineer | Computer Science Student"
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
#if profile.coursework != none [
  #v(-0.15em)
  #text(size: 8.9pt)[*Relevant Coursework:* #profile.coursework]
]

// ============================================================
= Technical Skills

#set text(size: 9.5pt)
*Languages:* #profile.languages \
*Frameworks:* #profile.frameworks \
*#profile.data_label:* #profile.data \
*Tools & Infrastructure:* #profile.infrastructure
#set text(size: 10pt)

// ============================================================
= Experience

#entry(
  "Researcher & Software Engineer | LLL Laboratory",
  if variant == "python_engineering" {
    "Python, NumPy, Rasterio, Geospatial Data"
  } else if variant == "linux_systems" {
    "Node.js, Python, GitHub Actions"
  } else {
    "TypeScript, React, Python, Geospatial Data"
  },
  "Remote | Jun 2026 - Present",
)
#if variant == "python_engineering" {
  bullets(
    [Engineered a reproducible Python pipeline over nine European Commission GHSL rasters, enabling browser-based comparison of population and built-surface change across 563,450 equal-area 200 m cells for 2000, 2010, and 2020.],
    [Added provenance manifests and regression tests to make the multi-source research dataset traceable and repeatable across processing runs.],
  )
} else if variant == "linux_systems" {
  bullets([Added provenance manifests and regression tests to make the multi-source research dataset traceable and repeatable across processing runs.])
} else if meta_track != "base" and variant != "jump_ui" {
  bullets(
    [Engineered a reproducible Python pipeline over nine European Commission GHSL rasters, enabling browser-based comparison of population and built-surface change across 563,450 equal-area 200 m cells for 2000, 2010, and 2020.],
    [Consolidated 16 graphs and 100 source records into a provenance-aware model, with automated source, coverage, and provenance checks before evidence reached the research interface.],
  )
} else if variant == "jump_ui" {
  bullets(
    [Built an accessible React research platform organizing 42 Lagos urban-development questions across stakeholders, research lenses, and evidence relationships.],
    [Built a reproducible Python pipeline over nine European Commission GHSL rasters, enabling browser-based comparison of population and built-surface change across 563,450 equal-area 200 m cells for 2000, 2010, and 2020.],
  )
} else if variant in ("trading", "optiver") {
  bullets(
    [Built a reproducible pipeline over nine European Commission GHSL rasters, enabling browser-based comparison of population and built-surface change across 563,450 200 m equal-area cells for 2000, 2010, and 2020.],
  )
} else {
  bullets(
    [Built an accessible React research platform organizing 42 Lagos urban-development questions across stakeholders, research lenses, and evidence relationships.],
    [Built a reproducible pipeline over nine European Commission GHSL rasters, enabling browser-based comparison of population and built-surface change across 563,450 200 m equal-area cells for 2000, 2010, and 2020.],
  )
}

#entry(
  "Volunteer Section Leader | Stanford Code in Place X",
  none,
  "Remote | Oct 2026 - Nov 2026",
)
#bullets(
  [Taught Python basics and led weekly small-group exercises in a course taken by over *3,500 students*.],
)
#v(0.5em)

#entry(
  "Backend Intern | The Skillsforge",
  "Java 21, Spring Boot, Spring Security, PostgreSQL, Liquibase",
  "Ibadan, Nigeria | Jan 2026 - Mar 2026",
)
#if variant in ("linux_systems", "python_engineering") {
  bullets(
    [Added Liquibase migrations for user accounts and transaction ownership, replacing automatic Hibernate schema generation with controlled PostgreSQL schema changes.],
  )
} else if meta_track != "base" {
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
#if variant in ("linux_systems", "python_engineering") [
  = Open Source

  #entry(
    link("https://github.com/TruePadawan/SqlQueryStress.Avalonia")[SqlQueryStress.Avalonia | Open Source Contributor],
    "Eight merged pull requests",
    "Sep - Oct 2026",
  )
  #bullets(
    [Implemented SQL Server query workers with per-iteration parameter substitution and cancellation, plus a load engine that coordinates workers on dedicated threads.],
    [Added xUnit tests for parameter row rotation, error handling, cancellation, and worker completion.],
  )
] else if variant == "general" [
  = Open Source

  #entry(
    link("https://github.com/TruePadawan/SqlQueryStress.Avalonia")[SQLQueryStress Avalonia Port | Contributor],
    none,
    "Oct 2026",
  )
  #bullets(
    [Implemented SQL Server query workers with per-iteration parameter substitution and cancellation, plus a load engine that coordinates workers on dedicated threads.],
    [Added xUnit tests for parameter row rotation, error handling, cancellation, and worker completion.],
  )
]

#if variant == "general" [= Personal Projects] else [= Projects]

#if show_unpacker [
  #entry(
    link("https://github.com/Semilore317/Unpacker")[Unpacker | GitHub],
    "C#, .NET, Avalonia, Linux, FPM, GitHub Actions",
    "Jan 2026 - Present",
  )
  #if variant == "linux_systems" {
    bullets(
      [Built a Linux desktop workflow that extracts five tar archive formats, discovers executables, generates launchers and .desktop entries, and creates DEB, RPM, or Pacman packages through FPM.],
      [Automated user-local and system-wide installation with package-manager detection, dependency inspection, symlink creation, and desktop integration.],
    )
  } else {
    bullets(
      [Built a Linux desktop workflow that extracts five tar archive formats, discovers executables, generates launchers and .desktop entries, and creates DEB, RPM, or Pacman packages through FPM.],
      [Automated user-local and system-wide installation with package-manager detection, dependency inspection, symlink creation, desktop integration, and tracked files for clean removal.],
    )
  }
]

#if variant == "linux_systems" [
  #entry(
    link("https://github.com/Semilore317/bristle")[Bristle | GitHub],
    "Bash, Linux",
    "Dec 2026 - Present",
  )
  #bullets(
    [Developed a Bash utility for discovering and safely removing build artifacts across multiple programming ecosystems.],
    [Implemented mount-boundary checks, symlink protection, and device/inode revalidation.],
  )

  #entry(
    link("https://github.com/Semilore317/One-Front")[One-Front | GitHub],
    "C++20, raylib, CMake, CTest",
    "Sep 2026 - Present",
  )
  #bullets(
    [Developed a 2D platformer in C++20 and raylib.],
    [Implemented collision handling, moving platforms, camera movement and programmatic level construction.],
    [Successful CMake builds and CTest verification on both Ubuntu and Windows.],
  )
]

#if variant == "python_engineering" [
  #entry(
    link("https://github.com/Semilore317/blog/tree/main/tools/media")[Blog Media Toolchain | GitHub],
    "Python, Typer, Pillow, Pydantic, FFmpeg, uv",
    "Dec 2026 - Present",
  )
  #bullets(
    [Built a typed Python CLI that generates responsive images, progressive MP4, and adaptive HLS using Pillow and FFmpeg.],
    [Versioned staged assets from source content and processing recipes, with Ruff and Pyright checks in GitHub Actions.],
  )

  #entry(
    link("https://github.com/Semilore317/Locksmith")[Locksmith | GitHub],
    "Python, CustomTkinter, PyInstaller, Linux",
    "Apr 2025",
  )
  #bullets(
    [Implemented the Python backend for a collaborative desktop password manager, including data models and local storage.],
    [Resolved PyInstaller import and resource-path issues for the Linux executable, with DEB, RPM, and Arch release packages.],
  )

  #entry(
    link("https://github.com/Semilore317/bristle")[Bristle | GitHub],
    "Bash, Linux",
    "Dec 2026 - Present",
  )
  #bullets(
    [Developed a Bash utility for discovering and safely removing build artifacts across multiple programming ecosystems.],
    [Implemented mount-boundary checks, symlink protection, and device/inode revalidation.],
  )
]

#if variant not in ("fintech", "linux_systems", "python_engineering") [
#entry(
  link("https://github.com/Semilore317/valkyrie-dotnet")[Valkyrie | GitHub],
  "C#, .NET 10, WebSockets, Angular, TypeScript, xUnit, FluentAssertions",
  "Jun 2026 - Present",
)
#let valkyrie_bullets = (
  [Built a multi-instrument .NET 10 exchange simulator from scratch, combining a limit order book and matching engine with .NET REST/WebSocket APIs and an Angular dashboard.],
  [Designed the order book for O(log n) best-price access and O(1) average order lookup and cancellation using sorted price levels, indexed order IDs, FIFO queues, and integer-cent pricing.],
  [Verified matching, the order book, REST/WebSocket APIs, and LOBSTER replay with 86 xUnit tests.],
)
#let meta_valkyrie_bullets = (
  [Built a multi-instrument exchange simulator with FIFO and pro-rata matching, integer-cent pricing, O(log n) best-price access, and O(1) average order lookup and cancellation.],
  [Verified matching, order-book, REST/WebSocket, and LOBSTER replay behavior with 86 passing xUnit tests; exposed synthetic and historical feeds through REST and WebSocket APIs.],
)
#if variant == "jump_ui" {
  bullets(
    [Built a multi-instrument exchange simulator with a live Angular dashboard, streaming synthetic and historical market data over WebSockets and REST APIs.],
    [Implemented FIFO order matching and an indexed order book; verified matching, API, and replay behavior with 86 xUnit tests.],
  )
} else if meta_track != "base" {
  bullets(..meta_valkyrie_bullets)
} else if variant == "fintech" {
  bullets(valkyrie_bullets.at(0), valkyrie_bullets.at(2))
} else {
  bullets(..valkyrie_bullets)
}
]

#if variant in ("fintech", "meta_pe", "meta_network", "jump_ui") [
#entry(
  link("https://github.com/TruePadawan/SqlQueryStress.Avalonia")[SqlQueryStress.Avalonia | Open-source contribution],
  "C#, .NET 10, SQL Server, Avalonia, xUnit, multithreading",
  "Sep 2026 - Present",
)
#bullets(
  [Ported SQL Server connection, parameter-substitution, and concurrent query execution workflows from the legacy desktop app into its C\#/.NET 10 Avalonia codebase; fixed an off-by-one parameter-row bug so each run starts with the first returned row.],
  [Stress-tested 20+ concurrent threads across 10,000+ sub-millisecond query iterations; batched UI telemetry to reduce dispatcher freezes and added xUnit regression tests for workers, cancellation, orchestration, and exports.],
)
]

#if show_skoll [
  #entry(
    link("https://github.com/Semilore317/skoll-cpp")[Skoll | GitHub],
    "C++20, CMake, IXWebSocket, nlohmann/json, doctest",
    "Aug 2026",
  )
  #if meta_track in ("meta_network", "jump_systems") {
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
      [Replayed JSONL captures through the live handler for reproducible runs. Tested replay, book, portfolio, and strategy behavior with 14 doctest cases.],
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
  } else if variant == "fintech" {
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
#if variant == "jump_ui" {
  bullets(
    [Built a TypeScript dashboard that visualizes transaction relationships and clustered mule-account dependencies from a real-time auditing service.],
    [Delivered live trust-score and telemetry updates through Ktor server-sent events, avoiding polling.],
  )
} else {
bullets(
  [Built a real-time transaction-auditing layer that ingested live payment-gateway webhooks through an asynchronous Kotlin backend and exposed documented REST routes to downstream consumers.],
  [Delivered continuous trust-score and telemetry updates without polling by implementing server-sent event handlers in Ktor.],
  [Surfaced mule-account rings by modelling transaction relationships in Memgraph and presenting clustered account dependencies in a TypeScript dashboard.],
)
}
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

#bullets(
  [*Top 20 in Nigeria*, IEEEXtreme 19.0, the IEEE 24-hour global programming competition.],
  [*Top 50 Finalist and Team Lead*, SquadCo National Hackathon. Judged on API performance and system design.],
  [*3rd Place*, Quasito Systems Design Hackathon.],
)
