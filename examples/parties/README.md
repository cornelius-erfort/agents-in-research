# Expert placements and the latest vote

A finished project for the workshop on 1 December 2026. The demonstration opens `paper.html`. Do not rebuild it during the hour.

1. `paper.html` — the short paper. Every count in the prose comes from the csv files
2. `references.bib` — five records, and no others
3. `mock-review.md` — two comments kept, two discarded
4. `output/figure.png` — the image the script wrote
5. `data/MERGE.md` — rows in, rows kept, rows left out
6. `review/claims.csv` — claims with a locator, including the refused sentences
7. `deposit/metadata.json` — a deposit prepared, and not published

The raw files were downloaded on 18 November 2026. ParlGov's election file ends on 25 June 2023. The expert survey was fielded at the end of 2024. For some parties the two vote shares belong to different elections. The British Conservatives are the row to open if that question comes up.

## Rerun later

From this folder:

```bash
Rscript scripts/build.R
quarto render paper.qmd
```

The script reads `data/raw/` and does not download.

The single prompt for the paper is in [`../../prompts/paper.md`](../../prompts/paper.md). The same job, split into steps, is in [`../../prompts/parties.md`](../../prompts/parties.md). The indicator version is in [`../../prompts/indicators.md`](../../prompts/indicators.md). The review prompts are in [`../../prompts/review.md`](../../prompts/review.md). This run started from five named records and did not add papers.
