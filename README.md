# resume

Single-source resume in [Typst](https://typst.app). One `.typ` file, several
variants selected at build time. Private repo.

---

## One-time setup

### 1. Typst CLI

Not in Debian's repos. Grab the static binary:

```sh
curl -fsSL https://github.com/typst/typst/releases/latest/download/typst-x86_64-unknown-linux-musl.tar.xz \
  | tar -xJ -C /tmp
mkdir -p ~/.local/bin
install /tmp/typst-x86_64-unknown-linux-musl/typst ~/.local/bin/
typst --version
```

Make sure `~/.local/bin` is on your `PATH` (add to `~/.zshrc` if not).

Alternative, if you'd rather manage it with cargo:

```sh
cargo install --locked typst-cli
```

### 2. Neovim

Two pieces: `tinymist` (the language server — completion, diagnostics,
formatting) and `typst-preview.nvim` (live browser preview with cursor sync).

With `lazy.nvim`:

```lua
{
  "mason-org/mason.nvim",
  opts = { ensure_installed = { "tinymist" } },
},
{
  "chomosuke/typst-preview.nvim",
  ft = "typst",
  build = function() require("typst-preview").update() end,
  opts = {},
},
```

And configure the server:

```lua
vim.lsp.config("tinymist", {
  settings = {
    formatterMode = "typstyle",
    exportPdf = "never",   -- Makefile owns PDF output; see note below
  },
})
vim.lsp.enable("tinymist")
```

Note on `exportPdf`: tinymist can export on every keystroke. Leave it `never`
so the only PDFs that exist are the ones `make` produced — otherwise you get
stray files with names that don't match the variant scheme.

If Neovim doesn't recognise `.typ`:

```lua
vim.filetype.add({ extension = { typ = "typst" } })
```

**Battery warning:** tinymist recompiles as you type. On a laptop away from
power, set `tinymist.syntaxOnly` to `onPowerSaving`.

### 3. JetBrains / Zed

Both work — there's a Typst plugin for JetBrains IDEs and Zed has a Typst
extension backed by the same `tinymist` server. Neovim has the best preview
story right now, so that's the recommended default, but nothing here is
editor-specific. The Makefile is the real interface.

---

## Daily use

```sh
make            # build every variant into out/
make trading    # build one variant
make watch      # live rebuild, general variant
make watch V=trading
make clean
```

In Neovim, `:TypstPreview` opens the live browser preview. That's the loop for
actual editing; `make` is for producing the file you attach to an application.

---

## Variants

Defined at the top of `resume.typ`. Add a row to `profile` and a name to
`VARIANTS` in the Makefile to create a new one.

| Variant   | Contents                                     | Use for                          |
|-----------|----------------------------------------------|----------------------------------|
| `general` | Valkyrie, RuneStone-Bank, Rosetta            | Default. General SWE roles.      |
| `trading` | Valkyrie, RuneStone-Bank + summary           | Exchanges, market infrastructure |
| `fintech` | Valkyrie, RuneStone-Bank, Vantage + summary  | Payments, fraud, risk            |
| `full`    | Everything                                   | Two pages. Rarely what you want. |

Behind the scenes this is `sys.inputs`, so nothing is edited by hand and
nothing needs flipping back.

---

## Git workflow

Branches aren't the right tool here — variants are a build flag, so `main`
holds the truth and you rebuild rather than merge.

```sh
git init && git branch -M main
gh repo create resume --private --source=. --remote=origin
git add . && git commit -m "typst resume"
git push -u origin main
```

Use branches only for real edits you're unsure about — rewriting a project's
bullets, trying a different layout. Merge or drop them.

### PDFs are gitignored

Built output doesn't belong in version control; the `.typ` file plus a commit
hash reproduces any PDF exactly. CI builds all four variants on every push to
`main` and uploads them as an artifact, so there's always a downloadable set
without committing binaries.

If you'd rather keep a permanent record of exactly what you sent somewhere, tag
it: `git tag binance-2026-07 && git push --tags`. That's more honest than a
folder of near-identical PDFs.

---

## Gotchas

- `#` starts a code expression in Typst. Write `C\#`, not `C#`. This will bite
  you at least once.
- Typst is **not** LaTeX. Syntax doesn't transfer; the
  [docs](https://typst.app/docs/) are short and worth an hour.
- `typst watch` writes on every keystroke. Don't point it at a PDF you have
  open in a viewer that locks files.
