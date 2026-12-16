# Brian Mercer's personal website

Personal/academic site for Brian Mercer, hosted on GitHub Pages at
https://bmercer486.github.io. This repo is public, so anything committed is
visible to anyone.

The owner is new to web development. Explain steps in plain language, and keep
the site easy to edit by hand (plain Markdown files, few places to change things).

## Current state

There are two sites in this repo:

- Repo root: the OLD site (hand-built Jekyll). This is what is live now.
  GitHub Pages rebuilds it on every push to `main`.
- `_prototype/`: the NEW site (Hugo + Blowfish theme). Not live yet. Jekyll
  skips folders starting with `_`, so pushing it does not publish it.

Work happens on the `draft` branch, which is pushed to sync the owner's two
laptops. Merge `draft` into `main` only when the owner says something is finished.
There is no GitHub Actions workflow yet.

## Structure of the new site (`_prototype/`)

| Path | What it is |
|---|---|
| `content/_index.md` | Home page bio |
| `content/research/<project>/index.md` | Research subpages; `feature.png` is the list image, `weight` sets the order |
| `content/teaching/index.md` | Teaching page |
| `content/cv/index.md` | CV page; the PDF itself is `static/files/cv.pdf` |
| `content/personal/index.md` | Personal page (placeholder text) |
| `content/posts/`, `content/publications/` | Switched off with `build:` settings in the front matter |
| `config/_default/languages.en.toml` | Name, photo, icon links |
| `config/_default/menus.en.toml` | Top menu |
| `config/_default/params.toml` | Theme options, home layout |
| `assets/css/schemes/navy.css` | Colours, including the dark mode overrides |
| `assets/css/custom.css` | Our other style changes |
| `assets/img/headshot-home.jpg` | Home photo: `headshot.jpg` with background added above the head |
| `layouts/partials/home/split.html` | Home page layout in use (`sidebar` and `glance` are unused alternatives) |
| `layouts/partials/bm/photo.html` | Photo cropping and sizing |
| `layouts/shortcodes/pdf.html` | Embedded PDF viewer, using PDF.js from `static/lib/pdfjs/` |
| `static/layout-previews/` | Screenshots from comparing layouts; delete before launch |
| `themes/blowfish/` | Copy of Blowfish v3.12.0, minus its demo site. Do not edit; override in `layouts/` or `assets/` |

`PROTOTYPE-README.md` in that folder is the owner's how-to guide for editing.
Keep it up to date when the structure changes.

## Previewing

Double-click `_prototype/preview.cmd`, then open http://localhost:1313. It picks
the right way to run Hugo (extended, v0.171.2) for each of the owner's two laptops:

- If `%USERPROFILE%\Tools\hugo\hugo.exe` exists, it runs that directly.
- Otherwise it runs Hugo inside WSL Ubuntu, at `~/.local/bin/hugo`. That laptop's
  Windows Smart App Control blocks `hugo.exe`; leave that protection on.

To run it from PowerShell instead, use the matching command, from the repo root:

```powershell
& "$HOME\Tools\hugo\hugo.exe" server --source _prototype --disableFastRender --bind 127.0.0.1 --baseURL http://localhost:1313/
```

```powershell
wsl -d Ubuntu --cd "$PWD\_prototype" -- bash -lc "hugo server --poll 700ms --disableFastRender --bind 0.0.0.0 --baseURL http://localhost:1313/"
```

- `--poll` is needed with WSL because WSL does not get file-change events from Windows folders.
- Edits to existing files reload by themselves. New files in `assets/`,
  `layouts/` or `static/` may need a server restart.
- Do not delete `_prototype/public/` while the server runs; it serves from there.
- A replaced PDF or image may need a hard refresh (Ctrl+F5).
- Always let the owner review locally before publishing.

## Git

`git` is not on the Windows PATH. The owner pushes with GitHub Desktop, which
bundles a copy at
`%LOCALAPPDATA%\GitHubDesktop\app-<version>\resources\app\git\cmd\git.exe`.
That copy can commit, but had no saved GitHub sign-in for pushing (Dec 2026).

End every reply with a short reminder to push before ending the session, so the
other laptop can pick up the work. Say so if there are uncommitted changes,
since those need committing first.

## Decisions

- Hugo + Blowfish, chosen over Quarto, Hugo Blox and Jekyll. It must not look
  like al-folio, the theme a colleague uses (jorisremmers.com).
- Writing style: never use bold or similar emphasis to highlight key words in
  site content. This includes the owner's name in citations. Journal names in
  italics are kept as citation style.
- Home: name, icon links and bio on the left, photo on the right. No banner,
  tagline, cards or welcome sentence.
- The bio states the current TU/e role first, then technical background, then
  the focus on engineering education since 2018. It does not mention Illinois.
- Menu: Home, Research, Teaching, CV, Personal, centred as one group. "Home"
  replaces the site name, and there are no dropdowns.
- Research: a list with images, plus a subpage per project.
- No Publications page; Google Scholar and the CV cover it.
- Blog: hidden for now, but keep the ability to turn it on.
- Colours: navy/slate in light mode, neutral slate-grey (not dark blue) in dark mode.
- Icon links: LinkedIn and Google Scholar only. TU/e, ORCID and GitHub are
  commented out in `languages.en.toml`.
- It must look good on phones; check both laptop and phone widths.

## Next steps

1. Write the Personal page.
2. Update the Teaching page: it still describes only the Illinois job. The CV
   has the TU/e role, course names, awards and grants.
3. Replace the theme's default favicon.
4. Go live, after the owner approves:
   - save the old Jekyll site to an `archive` branch
   - move the contents of `_prototype/` to the repo root
   - delete `static/layout-previews/`
   - add a GitHub Actions workflow that builds with Hugo, and set Pages to use it
   - update `.gitignore`, this file and the README for the new paths
5. Choose and connect a custom domain. The owner buys it; then set it in the
   Pages settings and update `baseURL` in `config/_default/hugo.toml`.
6. Add the TU/e profile link once that page exists.
