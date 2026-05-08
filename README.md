# Three shapes of public attention

A data analysis and writing project on what Wikipedia pageviews reveal about public attention. Three articles, each meant to embody a textbook attention shape, none of which behave the way the textbook says.

## What's here

The Substack-length essay this project produced, with charts embedded:

- [`three_shapes_draft.md`](three_shapes_draft.md) — the finished draft (~2,100 words, four charts)
- [`three_shapes_preview.html`](three_shapes_preview.html) — self-contained HTML preview with charts inline

The supporting analysis:

- [`analysis_plan.md`](analysis_plan.md) — sub-questions, data dependencies, sequencing, risks
- [`eda_outputs/findings_summary.md`](eda_outputs/findings_summary.md) — top findings and interpretation
- [`eda_outputs/`](eda_outputs/) — cleaned data, exploratory notebooks, all charts as PNG
- [`session_transcript.md`](session_transcript.md) — reconstruction of the working session that produced this

The raw data:

- [`pageviews-20150701-20260507.csv`](pageviews-20150701-20260507.csv) — daily views for Halloween, Climate change, and the Death of Queen Elizabeth II redirect (the redirect is unused in the final analysis)
- [`pageviews-20150701-20260507-QE.csv`](pageviews-20150701-20260507-QE.csv) — daily views for the canonical Death and state funeral of Elizabeth II article and the Elizabeth II article itself

## Method

Wikipedia pageviews were pulled from the Wikimedia REST API (en.wikipedia.org, agent=user, all-access, 2015-07-01 through 2026-05-05) via the pageviews.wmcloud.org interface. Each daily series was decomposed into trend, seasonal, and residual components using STL with an annual period. Anomaly detection used residual magnitude on the STL output. Trend strength and seasonal strength scores follow the Hyndman & Athanasopoulos definitions.

## The three findings

**Halloween** has a near-perfect annual cycle (seasonal strength 0.97) with a peak-to-baseline ratio of 71x. The cycle is also shrinking: the October 31 peak fell 74 percent between 2017 and 2025.

**Climate change** attention on Wikipedia peaked in December 2021 around COP26 and has fallen 65 percent since. The "slow burn" framing the project started with did not survive contact with the data.

**Death of Queen Elizabeth II** produced two separate spike shapes. The page about her hit 8.4 million views on the day she died (2022-09-08), 227x its baseline. The new article about her death and funeral peaked eleven days later on the funeral itself (2022-09-19) at 223,000 views. The half-life of the funeral-article spike was approximately one day.

## How this was built

The analysis was structured using the [data-analytics-skills](https://github.com/nimrodfisher/data-analytics-skills) plugin (33 structured analysis workflows), packaged for Cowork. The packaged plugin file is included as [`data-analytics.plugin`](data-analytics.plugin).

The skills used in sequence: `analysis-planning` → `programmatic-eda` → `time-series-analysis` → `data-narrative-builder` → `visualization-builder`.

## License

The analysis and writing are released under MIT. The data is from Wikimedia, available under the Wikimedia Foundation Terms of Use.
