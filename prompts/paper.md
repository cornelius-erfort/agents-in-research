# One prompt: a short paper

This is the prompt behind the demonstration. The finished paper is `examples/parties/paper.html`. It was not regenerated in the room. The same shape, with different URLs and a different question, is the indicator project in `prompts/indicators.md`.

The prompt names files and checks. It does not name a product. An editor agent, a terminal agent, or a chat model can take it. If the model only returns text, a person runs the script and opens the figure.

```text
Write a short paper in paper.qmd and render it to HTML. Work only from the
files and the list below. If a download or a PDF fails, stop and tell me.
Do not invent a file, a row, a DOI, or a quotation.

Question: where do experts place these parties on left-right, and what
parliamentary vote share can we attach? The paper is descriptive. It must
not report an effect of position on votes.

1. Download these three public files. Save them under data/raw/. Do not edit
   them. Write data/SOURCES.md with the URL, the download date, and the citation.
   - https://github.com/chesdata/chesdata.github.io/releases/download/ches-europe/CHES_2024_final_v2.csv
   - https://parlgov.org/data/parlgov-development_csv-utf-8/view_party.csv
   - https://parlgov.org/data/parlgov-development_csv-utf-8/view_election.csv

2. Merge on the Chapel Hill party id and the ParlGov `chess` column.
   Parliamentary elections only. Latest election per ParlGov party.
   If one Chapel Hill id matches several ParlGov parties, keep the row with a
   vote share, then the latest election, then the higher share.
   Keep a party only with a left-right score and a vote share, and only if
   the election is on or after 2019-01-01. Do not impute.
   Write data/MERGE.md and output/unmatched.csv with rows in, rows kept, and
   rows left out.

3. A script writes output/figure.png and output/table.csv.
   Expert left-right on the x-axis, ParlGov vote share on the y-axis.
   Then open the image file the script saved and check the caption against it.
   Do not draw a chart by describing one.

4. Literature, from this list only. Do not add papers.
   Write review/claims.csv with one row per claim and a locator.
   If a useful sentence is not on an opened page, keep the row and mark it
   refused. Write references.bib with one entry per record actually opened.
   The paper may cite only keys in that file.
   - 10.1016/j.electstud.2025.102981
   - 10.1016/j.electstud.2021.102420
   - 10.1111/j.1475-6765.2009.01912.x
   - 10.1016/j.electstud.2006.03.007
   - 10.7910/dvn/2vz5zc

5. The paper reads the csv files in code. Any number in the prose comes from
   that code. Include the figure, the merge rule, and the refused claims.

6. Write mock-review.md. Then revise the paper: keep a comment that catches
   an overclaim, and discard a comment that adds a fact the files do not
   support. Say which you discarded.

7. Prepare deposit/metadata.json and stop. Do not publish, upload, or submit.
```
