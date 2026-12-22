# Abraham Bankole's resume

This is the source for my resume. The content and layout live in
[`resume.typ`](resume.typ), and Typst builds the PDFs.

The repository is the source of truth. Google Drive only holds the finished
PDFs so they are easy to access and submit from a phone, tablet, or PC.

## Resume variants

| Variant | Best for | Included projects |
| --- | --- | --- |
| `general` | General software engineering | Valkyrie, Sköll, RuneStone-Bank |
| `trading` | Exchanges and market infrastructure | Valkyrie, Sköll, RuneStone-Bank |
| `optiver` | Optiver Amsterdam Software Engineer Internship | Valkyrie, Sköll, RuneStone-Bank |
| `autodesk` | Autodesk Fusion 360 Software Engineer Internship | Valkyrie, Sköll, RuneStone-Bank |
| `fintech` | Scale AI product, payments, fraud, and data systems | RuneStone-Bank, Vantage, SqlQueryStress.Avalonia |
| `career_fair` | General technical career fairs | Valkyrie, RuneStone-Bank, Vantage |
| `meta_pe` | NVIDIA backend and infrastructure engineering | Valkyrie, RuneStone-Bank, SqlQueryStress.Avalonia |
| `meta_network` | Cloudflare network and systems engineering | Valkyrie, Sköll, SqlQueryStress.Avalonia |
| `jump_systems` | Jump Trading systems engineering internship | Unpacker, Valkyrie, Sköll |
| `jump_ui` | Jump Trading UI software engineering internship | LLL Laboratory, Valkyrie, SqlQueryStress.Avalonia, Vantage |
| `linux_systems` | Linux, infrastructure and systems engineering | Unpacker, Bristle, One-Front |
| `python_engineering` | Python engineering and Linux tooling | Blog Media Toolchain, Locksmith, Bristle |

All variants include the LLL Laboratory and The Skillsforge experience entries. Relevant
coursework and technical skills are tailored to the target role. Each resume
starts with Education after the contact header, with no opening summary paragraph.
The achievements section lists competition results; Java lessons are not included.

## Setup

The resume requires [Typst](https://typst.app/) and, on Linux, GNU Make.

### Omarchy and other Arch-based Linux systems

Install both tools from the official Arch repositories:

```sh
sudo pacman -S --needed typst make
```

### Windows

Install Typst with WinGet, then restart the terminal so the command is added to
`PATH`:

```powershell
winget install --id Typst.Typst
```

GNU Make is optional on Windows. The included PowerShell build script provides
the same full-build workflow.

## Making changes

1. Pull the latest version before editing:

   ```sh
   git pull
   ```

2. Edit `resume.typ`. Most ordinary updates only require changing the text in
   the relevant experience, project, skills, or achievement section.

3. On Linux, build the most relevant variant and open its PDF to check the
   result:

   ```sh
   make general
   make trading
   make fintech
   ```

   These commands create PDFs in `out/without-instructor/`. To build all twenty-four
   PDFs and the three firm-named copies, run:

   ```sh
   make
   ```

   On Windows, build all twenty-four PDFs and the three firm-named copies with:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1
   ```

   To build selected variants on Windows, pass their names as one string:

   ```powershell
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1 -Variants "trading fintech"
  ```

  For the two Meta-targeted resumes:

  ```powershell
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1 -Variants "meta_pe meta_network"
  ```

4. After checking the PDF, save the change to GitHub:

   ```sh
   git add resume.typ
   git commit -m "update resume"
   git push
   ```

Use a more specific commit message when possible, such as `update Valkyrie
project bullets`.

## Publishing to Google Drive on Windows

Google Drive for desktop exposes the intended account at `G:`. Build the PDFs,
then copy all twenty-four into `G:\My Drive\Resume\Latest`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/publish-to-drive.ps1
```

The publisher preserves the build folders in Drive:

- `Latest/with-instructor/`
- `Latest/without-instructor/`

Both folders use the same clean filenames, such as
`Abraham_Bankole_Resume_general.pdf`. They currently contain identical PDFs; the
folder structure remains for compatibility with existing Drive organization.
The publisher also updates the root of `Latest` and publishes firm-named copies
for Scale AI, NVIDIA, and Cloudflare in all three locations. Those copies map to
the `fintech`, `meta_pe`, and `meta_network` profiles respectively.

If the Drive letter changes, override it for that run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/publish-to-drive.ps1 -Destination "H:\My Drive\Resume\Latest"
```

Only finished PDFs are published. The Git repository, temporary files, and
build folders are not synced through Drive.

The Drive helper is Windows-specific because it targets Google Drive for
desktop. On Omarchy, use GitHub to sync the source repository and run `make`
locally. A Linux Drive mount can still be used, but its path must be configured
separately.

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
top of `resume.typ` controls its coursework, technical skills, and optional projects.
The `instructor` build input is retained for compatibility and no longer changes
resume content.

To add a new variant, add its profile to `resume.typ` and its name to `VARIANTS`
in the `Makefile`.

## Generated files

- `out/with-instructor/` and `out/without-instructor/` contain the same variants;
  both folders remain for compatibility with existing links and scripts.
- `make clean` removes all locally generated PDFs.

Generated PDFs are intentionally ignored by Git because they can always be
rebuilt from `resume.typ`. GitHub Actions also builds the variants after every
push and stores them as a workflow artifact.
