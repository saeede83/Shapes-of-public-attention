# Analysis plan: Three shapes of public attention

**Project:** Three shapes of public attention (Wikipedia pageviews piece)
**Analyst:** saeideh
**Created:** 2026-05-08
**Target delivery:** 2026-05-08 (same day)
**Status:** In progress
**Venue:** Substack (long form)

---

## Business question

What can three contrasting Wikipedia attention curves — a sudden death (Queen Elizabeth II), a multi-decade compounding topic (climate change), and an annual cyclical event (Halloween) — teach us about how to read public attention data, and what does each shape reveal that surveys and search-trend data tend to miss?

The deliverable is a Substack-length essay (1,500 to 2,500 words) anchored in real data, with two or three publication-quality charts. The argument should land for a reader who is not a data person but cares about how we measure attention.

---

## Sub-questions and sequencing

| # | Sub-question | Output | Dep | Effort |
|---|---|---|---|---|
| 1 | What is the daily pageview series for each of the three articles, en.wikipedia, user-agent only, July 2015 to today? | Cleaned CSV with one row per (article, date) | None | 30m |
| 2 | What does basic profiling reveal: gaps, range, mean, median, peak, distribution shape per series? | EDA report, distribution plots | Q1 | 30m |
| 3 | For Queen Elizabeth II: what is the exact peak day, peak magnitude relative to baseline, and decay half-life from peak? | Spike characterization table + chart | Q1 | 30m |
| 4 | For climate change: what is the long-run trend slope and how does it relate to known events (IPCC reports, COPs, major news)? | Trend plot with annotated events | Q1 | 45m |
| 5 | For Halloween: what is the seasonal-strength score, peak-to-trough ratio, and the day-of-year pattern? | Seasonality decomposition + cycle plot | Q1 | 30m |
| 6 | Does each series fit its archetype cleanly, or is the pattern more complex than the label suggests? | Comparison table + interpretation | Q3, Q4, Q5 | 30m |
| 7 | What would surveys and Google Trends miss about each topic that the pageview shape captures? | Synthesis paragraph per case | Q6 | 30m |

**Total estimated effort:** 3 hours 45 minutes
**Buffer (15%):** ~35 minutes
**Revised:** ~4 hours 20 minutes for analysis, then drafting on top.

Q3, Q4, Q5 can run in parallel since each operates on its own series. Q1 and Q2 must be serial.

---

## Data plan

| Data needed | Source | Availability | Notes |
|---|---|---|---|
| Daily pageviews, Death of Queen Elizabeth II | Wikipedia REST API, per-article endpoint | Confirmed (article exists from Sept 2022) | Will return zero or 404 before article creation date — expected, not a bug |
| Daily pageviews, Climate change | Wikipedia REST API | Confirmed (full history 2015 to today) | The slow-burn case |
| Daily pageviews, Halloween | Wikipedia REST API | Confirmed (full history) | The cyclical case |
| Survey/search context for synthesis | Pew, Google Trends, news archives | Available, manual | Used in interpretation, not main analysis |

**API endpoint:** `https://wikimedia.org/api/rest_v1/metrics/pageviews/per-article/en.wikipedia.org/all-access/user/{article}/daily/{start}/{end}`

**Why agent=user:** filters out bots and spiders, which can dominate traffic on viral articles and would otherwise contaminate the spike characterization in particular.

**Why all-access:** mobile and desktop combined, since the substantive question is total public attention, not platform mix. We can split if it becomes interesting.

---

## Approach summary

For each of the three articles, pull the daily series, profile it with the `programmatic-eda` skill, then characterize its shape using the analytical tool best fit to its archetype: peak detection and decay fitting for the spike, trend extraction and event annotation for the slow burn, seasonal decomposition for the cycle. Compare the three shapes side by side. Then write the piece, leading with the contrast and using each case to make a point about what attention data does and does not measure.

---

## Risks and dependencies

| Risk | Probability | Impact | Mitigation |
|---|---|---|---|
| Death of Queen Elizabeth II article only exists from Sept 2022, so the pre-period is empty rather than a baseline | High | Low — actually fine for the analysis | Note in caveats, use the page on Elizabeth II herself as a comparison baseline if needed |
| Bot traffic contamination on viral articles | Medium | Medium — would distort decay estimates | Use `agent=user` filter; verify by comparing user vs all-agents counts |
| Wikipedia API rate limits or transient 429s | Low | Low | Add retry logic; pulls are small (3 articles, ~10 years of dailies) |
| Halloween's "cycle" might be confounded by year-over-year growth in the article itself | Medium | Low | Decompose multiplicatively, not just additively |
| Same-day deadline means no time for second-pass refinement | High | Medium | Cut to one chart per shape if needed; aim for a tight v1 over a sprawling first draft |

---

## Out of scope

- Cross-language Wikipedia comparisons (English only)
- Comparison to Google Trends data (mentioned in interpretation, not analyzed)
- Survey data analysis (referenced as context, not pulled)
- Forecasting future attention

Scope changes require a revised time estimate.

---

## Next steps

1. Pull data for the three articles (sub-question 1)
2. Run `programmatic-eda` on the combined dataset
3. Run shape-specific analyses in parallel
4. Synthesize and draft
