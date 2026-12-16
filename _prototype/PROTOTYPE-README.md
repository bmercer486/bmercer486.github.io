# Blowfish prototype — how to view and edit

This folder is a **prototype** of the new site (Hugo + Blowfish theme).
It is saved on GitHub with the rest of the repo, but it is not published:
the live site is still the old Jekyll version, which skips this folder.

## View it

1. Double-click **`preview.cmd`** in this folder. A black window opens and says
   `Web Server is available at http://localhost:1313/`.
2. Open **http://localhost:1313** in your browser.
3. Leave the black window open while you look around. Close it (or press Ctrl+C) to stop.

`preview.cmd` works on both laptops. It uses `Tools\hugo\hugo.exe` in your user folder if
that exists. Otherwise it runs Hugo inside Ubuntu (WSL), which is needed on the laptop where
Windows Smart App Control blocks `hugo.exe`.

## Edit it

Edit a file and save it. The browser page refreshes by itself within a second or two.
If you **add a new file** and it doesn't appear, close the black window and run `preview.cmd` again.

| To change...                        | Edit this file                                   |
|-------------------------------------|--------------------------------------------------|
| Home page bio text                  | `content/_index.md`                              |
| Name, headline, photo, icon links   | `config/_default/languages.en.toml`              |
| Top menu                            | `config/_default/menus.en.toml`                  |
| Layout options (home style, etc.)   | `config/_default/params.toml`                    |
| Colours                             | `assets/css/schemes/navy.css`                    |
| Research projects                   | `content/research/<project>/index.md`            |
| Teaching                            | `content/teaching/index.md`                      |
| Publications (switched off)         | `content/publications/index.md`                  |
| CV                                  | put your PDF at `static/files/cv.pdf`            |
| Personal page                       | `content/personal/index.md`                      |

### Write a blog post

The blog is **switched off** for now (posts are kept but not published).
To switch it on: in `content/posts/_index.md` delete the `build:` lines, and in
`config/_default/menus.en.toml` uncomment the Blog entry.

Create a new file in `content/posts/`, e.g. `content/posts/2026-12-10-my-topic.md`:

```markdown
---
title: "My topic"
date: 2026-12-10
summary: "One sentence shown in the post list."
tags: ["teaching"]
---

Your text here, in Markdown.
```

Add `draft: true` to the top section to keep a post out of the published site while you work on it.

### Add a research project

Copy one of the folders in `content/research/`, rename it, and edit its
`index.md`. The picture called `feature.png` (or `.jpg`) in the folder becomes the list image.
The `weight:` number sets the order (1 = top).

### Handy extras (paste into any page)

- Image: put `photo.jpg` next to the page's `index.md` and write `![Description](photo.jpg)`
- YouTube video: `{{< youtube VIDEO_ID >}}`
- Button: `{{< button href="/cv/" >}}My CV{{< /button >}}`
- Any PDF shown in the page (zoom, scroll, works on phones): `{{< pdf src="/files/some.pdf" >}}`
  (put the PDF in `static/files/`)
- Math: `$$ E = mc^2 $$` (add `{{< katex >}}` once anywhere on the page)

More options: https://blowfish.page/docs/shortcodes/
