# Abraham Bankole's resume

This is the source for my resume. The content and layout live in
[`resume.typ`](resume.typ), and Typst builds the PDFs.

The repository is the source of truth. Google Drive only holds the finished
PDFs so they are easy to access and submit from a phone, tablet, or PC.

## Resume variants

| Variant | Best for | Included projects |
| --- | --- | --- |
| `general` | General software engineering | Valkyrie, Sköll, RuneStone-Bank, Rosetta |
| `trading` | Exchanges and market infrastructure | Valkyrie, Sköll, RuneStone-Bank |
| `fintech` | Payments, fraud, and risk | Valkyrie, RuneStone-Bank, Vantage |

Each variant is built both with and without the Java instructor achievement.

## Making changes

1. Pull the latest version before editing:

   ```sh
   git pull
   ```

2. Edit `resume.typ`. Most ordinary updates only require changing the text in
   the relevant experience, project, skills, or achievement section.

3. Build the most relevant variant and open its PDF to check the result:

   ```sh
   make general
   make trading
   make fintech
   ```

   These commands create PDFs in `out/without-instructor/`. To build every
   variant both with and without the instructor achievement, run:

   ```sh
   make
   ```

4. After checking the PDF, save the change to GitHub:

   ```sh
   git add resume.typ
   git commit -m "update resume"
   git push
   ```

Use a more specific commit message when possible, such as `update Valkyrie
project bullets`.

## Publishing to Google Drive

Google Drive for desktop exposes the intended account at `G:`. To rebuild all
variants and copy the six finished PDFs into
`G:\My Drive\Resume\Latest`, run:

```sh
make publish-drive
```

Instructor copies have `_with_instructor` in their filenames. If the Drive
letter changes, override it for that run:

```sh
make publish-drive DRIVE_LATEST="H:/My Drive/Resume/Latest"
```

Only finished PDFs are published. The Git repository, temporary files, and
build folders are not synced through Drive.

## Live preview

For a continuously rebuilding preview of the general variant:

```sh
make watch
```

Use another variant with `make watch V=trading` or `make watch V=fintech`.
Any editor with Typst support is fine; no editor-specific setup is required by
this repository.

## How variants work

The selected variant comes from Typst's `variant` input. The profile near the
top of `resume.typ` controls which optional projects and summary appear. The
`instructor` input controls whether the Java instructor achievement appears.

To add a new variant, add its profile to `resume.typ` and its name to `VARIANTS`
in the `Makefile`.

## Generated files

- `out/with-instructor/` contains instructor versions.
- `out/without-instructor/` contains standard versions.
- `make clean` removes all locally generated PDFs.

Generated PDFs are intentionally ignored by Git because they can always be
rebuilt from `resume.typ`. GitHub Actions also builds the variants after every
push and stores them as a workflow artifact.
