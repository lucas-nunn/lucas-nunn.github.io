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
| writing-2026-12 | Jekyll posts + W0n feed rows + projects collection | **shipped** 036ecf5 (2026-12-16), Pages build green, live URLs 200, /wiki/ now 404 |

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

## Background perf rewrite (2026-12-16, **shipped** d367713; TICK_HZ = 30 chosen by user)

- **Problem (user: "laggy on Firefox"):** measured in a deterministic node harness at 1080p/dpr1.5 (1440×810 buffer): old render ≈ 60 ms/frame fresh, ≈ 234 ms/frame after 30 min uptime (60 fps budget = 16.7 ms). Causes, by size: (1) grain hash used 3× `Math.sin` per pixel with frame-seeded args that grow with uptime → large-argument range reduction gets slow (worse in Firefox/fdlibm), lag grows over time; (2) per-pixel `exp` + bilinear sim sampling + divisions; (3) extra full-res canvas + `drawImage` each frame.
- **Fix (render path only; sim/seed/stir code untouched):** canvas backing store = half-res buffer (CSS stretches; no bufCanvas/drawImage); per-column/row LUTs for sim sampling, diag, glow (Gaussian separable); integer hash (lowbias32 → 3×10-bit uniforms) replaces sin hash; Uint32 pixel writes; invert-blob test limited to its bounding box. New ≈ 9.4 ms/frame, constant over uptime (V8).
- **Equivalence evidence:** with grain zeroed, old vs new output **bit-identical** (maxΔ=0, 0 px differ) over 45 frames × {desktop, mobile} × {dark, light} incl. pointer move + invert blob (~10.5k px affected, verified exercised). Grain stats identical (sd 8.79 dark / 5.11 light desktop; ~96% of px change per frame both). Only change by design: grain RNG values (statistically same white noise).
- **Speed coupling discovered:** sim steps, stirring, glow/invert easing and grain are all **per rendered frame** → faster rendering = faster-evolving animation. Old effective rate is whatever the device managed (≈17 fps in Claude pane at 1440×900; lower in Firefox). Added `TICK_HZ` (default 30, use divisors of 60) gating the whole update; per-tick output identical to old per-frame output. In-pane result: old 17 fps / 72% janky frames; new@30 60 fps / 0% janky.
- **Validation tooling (scratchpad, ephemeral):** `scratchpad/bgtest/harness.mjs` (stub DOM, seeded Math.random, fixed clock, captures putImageData) + `compare.mjs old.html new.html` (diff/grain/timing). A/B page `scratchpad/ab/` served by launch config `bg-ab` on :4100 — OLD vs NEW at 15/20/30/60 ticks/s, keys 0–4, HUD shows browser fps/p95/jank.
- **Decision (2026-12-16):** user chose TICK_HZ = 30 after A/B. Shipped d367713, Pages build green, live site verified.

## Writing / posts (added 2026-12-16)

- **Stack:** Jekyll (GitHub Pages native build, Jekyll 3.10). User chose this over a Node build script / hand-written HTML.
- **Author flow:** `_posts/YYYY-MM-DD-slug.md` with front matter `title`, `date`, `description` → served at `/writing/slug/` (permalink in `_config.yml`). Drafts go in `_drafts/` (unpublished).
- **Layout:** `_layouts/post.html` (default for posts via `_config.yml` defaults) + `assets/post.css`. Static tiled-SVG grain + corner glow, no canvas JS. Color tokens are **duplicated** from `index.html :root` — keep in sync.
- **Back bars (2026-12-17, user request):** the small "← Lucas Nunn" crumb (top) and "← Back home" (footer) were replaced by full-width `<a class="backbar">` bars, direct children of `<body>` (outside `.post`). Each holds `.backbar-inner` (arrow + label) plus an `aria-hidden` `.backbar-fill` with an inverted copy of the same markup (fill = `--bone` bg / `--ink` text) clipped by `clip-path: inset(0 0 0 calc((1 - var(--p)) * 100%))`, so the sweep comes from the right and letters flip exactly at the edge. ⚠ SUPERSEDED trigger: was hover/focus/tap (.6s transition); user then asked for **scroll instead of hover** and chose "scrubbed by scroll": inline script in `post.html` sets `--p` = fraction of the bar visible in the viewport (snap <.01→0, >.99→1), eased 0.2/frame via rAF (snaps under reduced motion). Top bar is full at load and empties as you scroll in; bottom fills as it rises into view. Arrow/label translate also scale with `--p`. No hover effect now; keyboard focus = 2px `--fog` outline. No JS → plain unfilled bars. `post.css` linked with `?v={{ site.time | date: '%s' }}` cache-buster.
- Tried and **reverted by user (2026-12-16):** animated grain-only background on posts (shared `_includes/bg.js` with `data-grain-only` flag, homepage-style text-shadow, `?v=` cache-buster on post.css). User previewed it and said "nevermind undo it" — don't re-propose unprompted. Gotcha learned: changed post.css can be served stale from browser cache; add a cache-buster if post.css layout changes materially.
- **Homepage:** `index.html` now has empty front matter (`---`) so Liquid runs; feed loops `site.posts` above projects. Row = `.vrow.vrow-post`, idx `W0n`, `.kind` subline "Essay · Mon YYYY", meta "Read →" (same tab). Inherits blob-invert hover since it is a `.vrow`.
- **W-numbering:** chronological, W01 = oldest (same rule as P0x), computed in Liquid both on homepage and in the post label. Not stored in front matter.
- **Markdown conversion convention:** Obsidian `# Section` → `##` (rendered as small uppercase divider), `**Bold line**` pseudo-headings → `###` (Obsidian soft breaks would otherwise merge them into the paragraph under kramdown).
- **Posts:**

| W | date | slug | title | source |
|---|------|------|-------|--------|
| W01 | 2026-12-16 | beginners-mind | A 2026 Beginner's Mind in Neuroscience and AI | `~/main/a 2026 Beginner's Mind in Neuroscience and AI.md` |

- W01 grammar pass (2026-12-17, user said "apply all fixes"): 24 edits incl. post/blog, ?, bacterium, did→would, we/you consistency, developed/scaled parallelism, on the precipice, constitute the death of, hyphenations (free-market, real-life, resting-state), commas. Voice/informal phrasing deliberately untouched. User also edits the post directly between pushes — re-read before editing.
- W01 copy edits applied (user approved "obvious typos only"): "I have since" → "I have learned since"; "overtin" → "Overton"; "protoypical" → "prototypical". Nothing else changed.
- **Local preview:** system Ruby is 2.6 → Jekyll needs pinned deps. Working recipe (into a throwaway GEM_HOME): `ffi 1.15.5`, `i18n 1.14.1`, `public_suffix 4.0.7`, then `jekyll 3.10.0`, `kramdown-parser-gfm`, `webrick`; `jekyll build -s . -d <out>` and serve `<out>` with `python3 -m http.server`.
- W01 `[^pali]` (2026-12-17, user request) after "This is, of course, quite obvious." → Pali Canon on anattā: Anattalakkhaṇa Sutta SN 22.59 + Vajirā Sutta SN 5.10 (chariot simile), SuttaCentral Sujato translations (both URLs 200, titles verified via suttaplex API). kramdown auto-renumbers: pali=1, tao=2. Post uses `_underscore_` italics (user's style) — match it.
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
