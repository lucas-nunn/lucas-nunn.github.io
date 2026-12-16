# Wiki — lucasnunn.com (agent memory)

Agent-first project memory. Not for human consumption.

## Project

- Personal site for Lucas Nunn (cognitive neuroscience / neurofeedback)
- Single-page static site: `index.html` (GitHub Pages)
- Warm dark mono aesthetic; light theme via `prefers-color-scheme` / `data-theme`

## Active workstreams

| ID | Topic | Status |
|----|--------|--------|
| bg-2026-07 | Grainy / dynamical-systems background redesign | **shipped** Turing grain + mouse on live site |
| layout-2026-07 | Identity icons + scrollable projects feed | shipped (filters deferred) |
| writing-2026-12 | Jekyll posts + W0n feed rows | built + verified locally, not yet committed |

## Projects feed (newest → oldest visually; idx = chrono age)

| display | idx | Title | created | URL |
|---------|-----|--------|---------|-----|
| top | W0n | (posts, auto via Liquid) | — | /writing/… |
| mid | P02 | Chapter One Coffee | 2026-12-16 | https://chapter-one-coffee.com (repo lucas-nunn/chapter-two; external, "Visit ↗") |
| bottom | P01 | NeuroAI vibing | 2026-09-15 | /projects/neuroai-vibing/ (`_projects/neuroai-vibing.md`) |

- ⚠ REMOVED (2026-12-16, user request): Variational Vitro (ai-sentience-scholars, last commit 2026-04-28) dropped from feed; projects renumbered so NeuroAI vibing = P01, Chapter One Coffee = P02. Older notes below that say P02 = NeuroAI vibing are superseded.
- ⚠ CONFLICT / SUPERSEDED (2026-12-16): former P02 Vision-Language Brain Alignment (visuo_llm_ram_rescue, 2026-05-31), P03 Beta-VAE Cortical Alignment (PSM-NeuroAI-Final, 2026-06-11), P04 J-Space Brain Alignment (natural-j-scenes, 2026-08) were **merged by user request** into one entry "NeuroAI vibing" = P02. Their GitHub links now live only on the project page. Page is a placeholder; user is writing it up.
- Project pages: `_projects/slug.md` collection → `/projects/slug/`, layout `post`, front matter `title`, `idx` (e.g. P02), `kind` (default Project), `date` (latest commit), `description`. Homepage project rows are still hand-written (not looped). Label shows `idx · kind · d Mon YYYY` (no read time).
- **Project dates = latest GitHub commit** (user rule, 2026-12-16; fetched via public API `repos/lucas-nunn/<repo>/commits?per_page=1`). P01 ai-sentience-scholars 2026-04-28; P02 = max of visuo_llm_ram_rescue 2026-08-15, natural-j-scenes 2026-08-16, PSM-NeuroAI-Final 2026-09-15. Shown as `.kind` subline "Project · Mon YYYY" on homepage (hand-written) and as `date` in project front matter (label "P02 · Project · 15 Sep 2026"). Always set `date` in `_projects/*.md`: Jekyll defaults a collection doc's date to build time. Note: the "created" dates in the table above are first-commit-ish dates; they differ from these.
- Changing `_config.yml` needs a preview-server restart (`jekyll serve --watch` does not reload config).

- Visual order: newest at top, oldest at bottom
- **P0x indices are chronological** (P01 = oldest), not list position — renumbered 2026-07-19 after wrong P01=top
- Display titles are human-readable (not raw repo names); README H1 used when clear
- About (2026-12-16, user request): bio is now exactly "interested in minds, brains, computers, contemplation, and metta" (lowercase start, no "I'm", no trailing period — intentional, user request) — the FU Berlin / Neurosphere sentence and its link were removed. ⚠ SUPERSEDES earlier note that "Neurosphere" links to https://neurosphere.io/. `<meta name=description>` / `og:description` still mention FU Berlin + Neurosphere (left as-is pending user decision).
- Mobile projects: `.meta` is `display:none` by default (only shown on fine-pointer hover) so invisible "GitHub ↗" no longer squeezes titles left; `.big` is `flex:1;min-width:0` and wraps

## Writing / posts (added 2026-12-16)

- **Stack:** Jekyll (GitHub Pages native build, Jekyll 3.10). User chose this over a Node build script / hand-written HTML.
- **Author flow:** `_posts/YYYY-MM-DD-slug.md` with front matter `title`, `date`, `description` → served at `/writing/slug/` (permalink in `_config.yml`). Drafts go in `_drafts/` (unpublished).
- **Layout:** `_layouts/post.html` (default for posts via `_config.yml` defaults) + `assets/post.css`. Static tiled-SVG grain + corner glow, no canvas JS. Color tokens are **duplicated** from `index.html :root` — keep in sync.
- **Homepage:** `index.html` now has empty front matter (`---`) so Liquid runs; feed loops `site.posts` above projects. Row = `.vrow.vrow-post`, idx `W0n`, `.kind` subline "Essay · Mon YYYY", meta "Read →" (same tab). Inherits blob-invert hover since it is a `.vrow`.
- **W-numbering:** chronological, W01 = oldest (same rule as P0x), computed in Liquid both on homepage and in the post label. Not stored in front matter.
- **Markdown conversion convention:** Obsidian `# Section` → `##` (rendered as small uppercase divider), `**Bold line**` pseudo-headings → `###` (Obsidian soft breaks would otherwise merge them into the paragraph under kramdown).
- **Posts:**

| W | date | slug | title | source |
|---|------|------|-------|--------|
| W01 | 2026-12-16 | beginners-mind | A 2026 Beginner's Mind in Neuroscience and AI | `~/main/a 2026 Beginner's Mind in Neuroscience and AI.md` |

- W01 copy edits applied (user approved "obvious typos only"): "I have since" → "I have learned since"; "overtin" → "Overton"; "protoypical" → "prototypical". Nothing else changed.
- **Local preview:** system Ruby is 2.6 → Jekyll needs pinned deps. Working recipe (into a throwaway GEM_HOME): `ffi 1.15.5`, `i18n 1.14.1`, `public_suffix 4.0.7`, then `jekyll 3.10.0`, `kramdown-parser-gfm`, `webrick`; `jekyll build -s . -d <out>` and serve `<out>` with `python3 -m http.server`.
- **Footnotes/citations:** kramdown `[^id]` + `[^id]: …` at end of post; styled in `assets/post.css` (muted, hr hidden). W01 has `[^tao]` after "which are all online," → Laozi, *Tao Te Ching*, trans. James Legge (1891), Project Gutenberg #216 (https://www.gutenberg.org/ebooks/216, verified 200 on 2026-12-16). User-requested addition, not part of the source draft.
- **Live preview server:** `.claude/launch.json` config `jekyll` → `jekyll serve --watch --livereload` on http://localhost:4000 (LiveReload port 35729). Uses the scratchpad GEM_HOME, which is session-specific and can be wiped; if it is gone, reinstall with the recipe above and update the path.
- **Gotcha:** kramdown `smart_quotes` with named entities (`quotes`) crashes the build — don't set it.
- `_config.yml` excludes `wiki/`, `CNAME`, and the root draft notes (`consciousness-perspective.md`, `neuroconnectionist-perspective.md`). Before this, GitHub Pages' optional-front-matter plugin was likely publishing `wiki/index.md` at `/wiki/`.

## Key files

- `index.html` — live site (has Jekyll front matter since 2026-12-16)
- `_config.yml`, `_layouts/post.html`, `assets/post.css`, `_posts/` — writing system
- ⚠ CONFLICT (2026-12-16): `index.html.bak`, `demos/` and root design screenshots listed below/previously are **not present** in the repo (untracked/deleted). Treat references to them as historical.

## Established knowledge

### Current live background (as of 2026-07-18)

- `#bg` fixed layer + `::after` radial gradient
- CSS `filter: url(#turing-dither)` — SVG `feTurbulence` + hard alpha threshold
- **Problem:** full-viewport SVG filters are extremely expensive → lag
- **Look:** stipple dither, not coherent Turing labyrinth

### Prior approach (`index.html.bak`)

- Canvas 2D `ImageData` full-resolution pixel loop with `Math.random()` grain
- Static; redraws only on resize / theme change
- Soft grain only; no dynamical structure

### Design references (repo root)

1. `Screenshot_2026-07-11_16-48-02.png` — labyrinth / maze reaction-diffusion (primary aesthetic target for "chaos / phase transitions")
2. `Screenshot_2026-07-11_16-48-09.png` — particle hourglass / light-cone
3. `Screenshot_2026-07-11_17-14-41.png` — soft site gradient baseline

### User decisions (2026-07-18)

- Visuals to demo: (1) Turing RD maze, (2) particle field, (3) soft grainy + ordered chaos hints
- Reactivity to demo: ambient-only AND subtle ambient + light mouse
- Perf: butter-smooth first (low-res GPU, cap DPR/FPS)
- Validate via standalone demos, then pick winner for `index.html`

## Conflicts

- None yet. Live site SVG dither conflicts with perf goal; demos are the resolution path.
