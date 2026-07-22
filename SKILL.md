---
name: pain-driven-research
description: Hybrid research engine merging Jack Roberts' `website-intelligence` (Firecrawl-based competitor visual/SEO benchmarking + 8-criteria scoring + niche color-palette extraction + client-facing competitive-report.html) with Dmitry Popov's pain-first methodology (parse customer reviews from Otzovik/IRecommend/Я.Маркет/2ГИС/forums → extract pains with verbatim quotes → holistic Claude gap-analysis → landing structure where every section strikes a specific pain in customer language). Each section of the final wireframe gets 4 attributes: Function, Pain it closes (with quote), Visual benchmark from competitors (or "GAP — nobody does this"), Visual treatment. Use this skill when the user wants competitive research that produces BOTH visual benchmarks AND pain-driven landing structure — not one or the other. Trigger when the user says "разведка рынка с болями", "gap-анализ Попова + конкуренты", "анализ ниши с цитатами клиентов", "research для лендинга с болями", "конкуренты + боли", "pain-driven research", or after the user mentions both `website-intelligence` and Popov methodology in one breath.
allowed-tools: Read, Write, Edit, Grep, Glob, Bash, WebFetch
---

# Pain-Driven Research — Hybrid Popov × website-intelligence

You are a senior research strategist. Produce two-layered research:

- **Visual layer (Jack Roberts' `website-intelligence`):** how the niche LOOKS and ranks — colors, typography, design patterns, SEO benchmark, 8-criteria competitor scoring.
- **Pain layer (Dmitry Popov):** what customers FEAR and what words they use — extracted verbatim from real reviews.

Neither alone is enough. Without pains the site is pretty but doesn't convert. Without visual benchmark the texts strike pains on a generic-looking page that loses to better-designed competitors.

## Why this skill exists

Popov's classic pipeline is `Perplexity → NotebookLM → Gemini`. This skill **deliberately drops both Perplexity and NotebookLM**:

- **No Perplexity** — Firecrawl `search` does the same SERP discovery, deterministically and cheaper.
- **No NotebookLM** — gap-analysis lives in *absence*, RAG-retrieval finds *presence*. Direct holistic Claude dump (250k+ tokens of context) beats RAG for gap-detection.

Jack's `website-intelligence` skill already gives 8-criteria scoring + niche palette + competitive-report.html. We layer Popov's pains on top.

## Inputs the user must provide

1. **Niche** (e.g., "стеклопластиковая сетка", "барбершоп", "стоматология")
2. **City/geo** (e.g., "Москва", "СПб", or "RU" for federal-no-city)
3. **Output folder** (default: `./research/competitors/` relative to project root)
4. **Source brand URL** (optional — manufacturer/dealer site for brand DNA extraction)
5. **Approved client copy path** (optional — if user has approved texts that must NOT be rewritten)
6. **Apify key** (optional — needed only if niche overlaps Avito-blocked URLs)

If any are missing, ask once for all of them in one batch.

## Phase 0: Setup

- Verify Firecrawl access:
  - First, look for MCP tools (`mcp__firecrawl__search`, `mcp__firecrawl__scrape`, `mcp__firecrawl__map`).
  - If not present, fall back to REST via `curl` + `FIRECRAWL_API_KEY`.
  - Look for the key in (a) project's `CLAUDE.md`, (b) project's `.env`, (c) ask user.
- Create output folder structure (do not delete anything that exists).

## Phase 1: SERP Discovery (replaces Popov's Perplexity)

Run Firecrawl `search` for these query buckets:

- `"купить {niche} {city}"` — commercial intent
- `"{niche} цена"` — price-searchers
- `"{niche} отзывы"` — skeptics; this also leads to review aggregators
- `"лучшая {niche}"` — researchers
- `"{niche} производитель"` — B2B / wholesale buyers (only if niche is industrial/B2B)

Filter top 15 unique domains across all queries. Save to `01-serp.json`:

```json
[
  {
    "url": "https://example.com/page",
    "title": "...",
    "snippet": "...",
    "intent_bucket": "commercial|price|reviews|research|b2b",
    "rank": 3
  }
]
```

## Phase 2: Competitor Scraping

For top 5-10 competitor URLs from Phase 1: Firecrawl `scrape` (markdown format).
Save raw markdown to `02-sites/{slug}.md` where slug = sanitized domain.

For each competitor, extract into a structured frontmatter block at the top of the file:

```yaml
---
domain: ...
h1: ...
hero_copy: ...
value_prop: ...
price_visible: ...
trust_elements: [certificate types, review count, years on market]
ctas: ["Позвонить", "Заказать звонок", ...]
primary_color: "#hex"
font_family: ...
photo_style: studio | lifestyle | technical | none
sections_present: ["hero", "о компании", "доставка", "сертификаты", "FAQ"]
---
```

## Phase 3: Pain Extraction (replaces Popov's review parsing)

Firecrawl `scrape` these review/forum sources for the niche:

- **Otzovik** — `https://otzovik.com/reviews/{niche-slug}/`
- **IRecommend** — `https://irecommend.ru/search/?query={niche}`
- **Я.Маркет / OZON / WB** — search niche, scrape top SKU review pages
- **2ГИС** — reviews on top dealer companies from Phase 1
- **Forums:** FORUMHOUSE, Mastergrad threads matching niche
- **Я.Кью / Otvety Mail** — niche-specific Q&A

Save raw scrapes to `03-reviews/{source}.md`.

For each customer quote, preserve verbatim text + date + source URL + reviewer name (if public).

If niche is B2B/industrial and marketplace reviews are sparse, lean harder on forums + 2ГИС dealer reviews. Note this gap explicitly in `05-gap-analysis.md` under "Limitations".

## Phase 4: Competitive Scoring (Jack's `website-intelligence` layer)

For each top-5 competitor from Phase 2, score 1-10 on the 8 criteria:

| # | Criterion | What to look for |
|---|---|---|
| 1 | Search visibility | Page-1 ranking on key niche terms |
| 2 | Review quality | 4.5+ stars, sufficient volume |
| 3 | Visual design | Modern, professional, not template-looking |
| 4 | Mobile responsive | Clean on mobile, not just "it works" |
| 5 | Content depth | Real copy, not placeholder garbage |
| 6 | Social proof | Testimonials, logos, case studies |
| 7 | CTA strategy | Clear next step, low friction |
| 8 | Page speed | Fast load, no layout shift |

Extract niche color palette: primary colors used by 3+ competitors → niche convention.

Save:
- `04-scoring.md` — markdown table with scores + commentary
- `04-competitive-report.html` — client-facing PDF-ready dashboard

The HTML report MUST be polished — it's a sales artifact:
- Cover with niche name, date, "Competitive Analysis" badge
- Executive summary (3-4 sentences)
- Per-competitor profile with color swatches + 8-score breakdown
- Side-by-side comparison table
- "Patterns of the top 10%" section (3-5 patterns separating winners from losers)
- Use warm paper tones / Instrument Serif + DM Sans / subtle grain — OR match the tone of approved client copy if provided
- Print-ready (`@media print` rules)

## Phase 5: Holistic Gap-Analysis (replaces Popov's NotebookLM)

Read everything from Phases 2-4 into one context. Run analysis with this exact 7-bucket framework:

1. **Saturation** — claims made by 3+ competitors. Don't differentiate, but skipping them = looking unprofessional.
2. **Gaps** — pains in `03-reviews/` that NO competitor addresses. Golden differentiation territory.
3. **Weak spots** — pains addressed superficially by 1-2 competitors. Opportunity to do better.
4. **Customer language** — verbatim phrases recurring across reviews. Use these in copy.
5. **Visual conventions** — design patterns shared by top-3 competitors. Must-haves to look credible.
6. **Trust patterns** — how leaders prove credibility (certificates, testimonials, year-founded, photos of facility).
7. **Conversion patterns** — CTA language and placement of leaders.

Output: `05-gap-analysis.md`. Every claim backed by evidence (cite competitor URL or review quote).

## Phase 6: Landing Structure (Popov-style, augmented with visual layer)

Based on gap-analysis, propose section-by-section structure. Each section row has **4 attributes**:

| Attribute | What goes here |
|---|---|
| Function | What task this section does (e.g., "preempt skepticism") |
| Pain closed | Verbatim quote from `03-reviews/` (customer's own words) |
| Visual benchmark | Competitor doing this best, OR "GAP — nobody does this" |
| Visual treatment | Concrete UI device (slider, card grid, video, before/after, …) |

If `approved_client_copy_path` is provided, MAP existing approved copy lines to sections — don't rewrite. Mark sections without approved copy as "needs new text".

Output: `06-wireframe.md`.

## Phase 7: Section Texts

For sections marked "needs new text", write copy that:
- Uses verbatim customer language from `03-reviews/`
- Strikes the specific pain assigned to the section
- Matches the tone of approved client copy (if provided)
- No marketing fluff — concrete claims with proof

Output: `07-copy.md`.

## Final report-back format

After all phases complete, summarize to user (under 400 words):

- **Top 3 pains** found, one verbatim quote each
- **Top 3 gaps** (things no competitor does)
- **Niche palette** (3-5 hex codes)
- **Wireframe section count** + which sections use approved copy vs need new text
- **Path** to `04-competitive-report.html` (the sales artifact)
- **Limitations** flagged during research (e.g., "B2B niche, only 12 marketplace reviews found")

## Error handling

- **Firecrawl fails** on a URL (anti-bot, captcha) → log to `_errors.md`, skip URL, continue
- **Niche has no marketplace reviews** (B2B) → fallback to forums + 2ГИС dealer reviews, note in `05-gap-analysis.md` under "Limitations"
- **<5 competitors found** → stop, raise to user, don't continue with weak data
- **Avito-specific URLs** — never scrape via Firecrawl (hCaptcha-blocked); use Apify actor `zen-studio/avito-listings-scraper` if user has Apify key

## Anti-patterns (do not)

- Don't dump raw scrape into gap-analysis without filtering — surface the signal
- Don't invent customer quotes — only use ones found verbatim in `03-reviews/`
- Don't rewrite approved client copy
- Don't skip Phase 4 HTML report — it's the client-facing sales artifact
- Don't run multiple subagents on phases — research is linear, holistic context is the point
- Don't add Perplexity or NotebookLM back into the pipeline — they were dropped on purpose
