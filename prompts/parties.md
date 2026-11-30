# Five prompts: parties

These five prompts are the demonstration split into steps. The single prompt that specifies the whole paper is `prompts/paper.md`. The finished paper is `examples/parties/paper.html`.

The prompts name files and checks. They do not name a product.

Run them in order. Inspect the files after each prompt before you send the next one. The finished result of this run is in `examples/parties/`.

## 1 · Get

```text
Download these three public files and do nothing else with them:

- https://github.com/chesdata/chesdata.github.io/releases/download/ches-europe/CHES_2024_final_v2.csv
- https://parlgov.org/data/parlgov-development_csv-utf-8/view_party.csv
- https://parlgov.org/data/parlgov-development_csv-utf-8/view_election.csv

Save them under data/raw/ with those filenames. Do not edit the raw files.
Write data/SOURCES.md with the URL, the date you downloaded each file, and the
citation on the project page.

If a download fails, stop and tell me. Do not invent a file.
```

## 2 · Merge

```text
Read data/SOURCES.md and the raw files.

Join the Chapel Hill party id to the ParlGov `chess` column.
Keep parliamentary elections only. For each ParlGov party, keep its latest
parliamentary election.

If one Chapel Hill id matches several ParlGov parties, keep the row that has
a vote share, then the latest election, then the higher share. Write down how
many ids were ambiguous.

Keep a party only when it has a left-right score (`lrgen`) and a vote share,
and only when that election is on or after 2019-01-01.
Do not impute.

Write data/analysis/merged.csv from code.
Write data/MERGE.md with rows in, rows kept, rows left out, and five parties
that were left out, each with the reason.
Write output/unmatched.csv with every party left out.
```

## 3 · Show

```text
Using data/analysis/merged.csv, write a script that saves:

- output/figure.png — one scatter plot.
  Expert left-right (lrgen) on the x-axis, ParlGov vote share on the y-axis.
  Label parties at or above 30 percent.
- output/table.csv — country, party, lrgen, the ParlGov vote share,
  the CHES vote column, the gap between those two votes, and the election date.
- output/counts.csv — the counts named in data/MERGE.md, one row.

The note will load these files. Print the paths and the number of parties.
```

## 4 · Write

```text
Write note.qmd. It must:

- embed output/figure.png
- read output/table.csv and output/counts.csv in code
- state the sources, the merge rule, and the counts
- state that the figure is descriptive
- name one party where the two vote shares differ, and read both numbers from the table

If a number appears in the prose, it has to come from code.
Render the note to HTML and show me the rendered file.
```

## 5 · Share

```text
Update README.md so a stranger can rerun this from a fresh clone:
the three URLs, the script, and the render command.

Show me git status and the list of files you would commit.
Commit the project files. Do not commit caches or secrets.

If I have given you a GitHub repository, push.
Then prepare a data deposit, without publishing it:
- deposit/metadata.json with the title, the year, the sources, and the authors
- deposit/FILES.md listing each file to upload and the citation the note should use

Stop there. Do not publish, upload, or send anything until I reply "publish".
```

The literature review beside this project is a separate set of prompts, in `prompts/review.md`. It starts from a list of papers. It does not start from a search the agent invents. The finished review is in `examples/parties/review/`.
