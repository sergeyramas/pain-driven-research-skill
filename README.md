# Pain-Driven Research — Claude Code skill for competitor GAP analysis from real customer reviews

> A **Claude Code skill** that turns a niche keyword into a competitor GAP analysis backed by verbatim buyer quotes — and a landing page structure where every section closes a named pain.

**Claude Code skill** | Works with: Codex CLI · Gemini CLI

<!-- ENGLISH -->

## What it does

Most competitive research for a landing page ends in a scoring table nobody acts on. This **AI agent** workflow runs two layers at once: a visual layer (Firecrawl-based competitor scraping, 8-criteria scoring, niche color palette, client-facing HTML report) and a pain layer (customer reviews parsed from Otzovik, IRecommend, marketplaces, 2GIS and forums, with quotes preserved verbatim). Both feed a single holistic GAP analysis run in one long context — no RAG, because gaps live in *absence* and retrieval only finds *presence*.

The output is not a report for the shelf. It is a wireframe where each section carries four attributes: the job it does, the pain it closes (with the customer's own quote), the competitor doing it best — or the marker "GAP — nobody does this" — and the concrete UI treatment.

**Before:** you have SERP results, competitor sites and reviews, but the site is still assembled from taste and habit.
**After:** every section exists because a specific buyer said a specific thing, and you know exactly which claim no competitor in the niche is making.

## Requirements

- **Agent:** Claude Code (primary) | Codex CLI | Gemini CLI
- **Tools / MCPs:** Firecrawl (MCP `mcp__firecrawl__*` or REST via `FIRECRAWL_API_KEY`); Read / Write / Edit / Grep / Glob / Bash / WebFetch
- **Accounts / API keys:** Firecrawl key required. Apify key optional — only for Avito-blocked niches.
- **OS:** macOS / Linux

## Installation

```bash
curl -fsSL https://raw.githubusercontent.com/sergeyramas/pain-driven-research-skill/main/install.sh | bash
```

Or manually:

```bash
git clone https://github.com/sergeyramas/pain-driven-research-skill ~/.claude/skills/pain-driven-research
```

Restart Claude Code / Codex after install.

## Usage

Tell your agent one of these trigger phrases:

- "pain-driven research for <niche> in <city>"
- "competitor GAP analysis with real customer quotes"
- "research the niche and give me a landing structure that closes buyer pains"

Provide: niche, city/geo, output folder, and — optionally — a source brand URL and a path to already-approved client copy that must not be rewritten.

## How it works

Eight phases, linear and holistic by design. Phase 1 discovers the SERP through Firecrawl search across five intent buckets (commercial, price, reviews, research, B2B). Phase 2 scrapes the top competitors into structured markdown. Phase 3 mines reviews and preserves each quote with its date and source URL. Phase 4 scores competitors on 8 criteria and extracts the niche palette into a print-ready HTML report. Phase 5 reads everything into one context and sorts findings into 7 buckets — saturation, gaps, weak spots, customer language, visual conventions, trust patterns, conversion patterns. Phases 6–7 turn that into a wireframe and section copy written in the buyers' own words.

It deliberately drops Perplexity and NotebookLM from the classic pipeline: Firecrawl search does SERP discovery deterministically and cheaper, and a direct holistic dump beats RAG retrieval at finding what is missing.

## Live examples

Reports produced by this pipeline:

- [Fiberglass mesh niche — ROCKMESH](https://sergeyramas.vercel.app/examples/competitive-analysis-rockmesh)
- [Concrete products niche — Fundament21](https://sergeyramas.vercel.app/examples/competitive-analysis-fundament21)

---

<!-- RUSSIAN -->

## На русском

### Что делает

Гибрид двух методик: pain-first подход Дмитрия Попова (боли покупателей из отзывов дословными цитатами) и визуальный слой `website-intelligence` Джека Робертса (Firecrawl-скрейпинг конкурентов, скоринг по 8 критериям, палитра ниши, клиентский HTML-отчёт). Оба слоя сходятся в одном holistic GAP-анализе на длинном контексте — без RAG, потому что разрыв живёт в отсутствии, а retrieval находит только присутствие.

На выходе — не отчёт в стол, а каркас сайта: у каждой секции четыре атрибута — функция, закрываемая боль (дословной цитатой клиента), визуальный эталон у конкурентов или пометка «GAP — этого не делает никто», и конкретный UI-приём.

**До:** есть выдача, конкуренты и отзывы — но сайт всё равно собирается на вкусе.
**После:** каждая секция существует потому, что конкретный покупатель сказал конкретную фразу, и понятно, какое утверждение в нише не делает никто.

### Требования

Firecrawl (MCP или REST-ключ `FIRECRAWL_API_KEY`). Apify-ключ — опционально, только для ниш, упирающихся в Avito.

### Установка

```bash
curl -fsSL https://raw.githubusercontent.com/sergeyramas/pain-driven-research-skill/main/install.sh | bash
```

### Триггер-фразы

- "разведка рынка с болями"
- "gap-анализ Попова + конкуренты"
- "анализ ниши с цитатами клиентов"
- "research для лендинга с болями"

### Живые примеры

- [Стеклопластиковая сетка — ROCKMESH](https://sergeyramas.vercel.app/examples/competitive-analysis-rockmesh)
- [ЖБИ и фундаменты — Фундамент21](https://sergeyramas.vercel.app/examples/competitive-analysis-fundament21)

---

## Author

[@sergeyramas](https://github.com/sergeyramas) — I publish proven AI agent processes as reusable skills at [sergeyramas.vercel.app](https://sergeyramas.vercel.app).
