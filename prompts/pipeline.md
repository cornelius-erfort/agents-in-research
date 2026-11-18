# Five prompts

One pipeline. The prompts name files and checks. They do not name a product.

Default example, so the hour has something to run:

- Life expectancy: <https://ourworldindata.org/grapher/life-expectancy.csv>
- GDP per capita: <https://ourworldindata.org/grapher/gdp-per-capita-worldbank.csv>
- Question for the figure: across countries in 2019, how does GDP per capita line up with life expectancy?

Swap both URLs and the question and the same five prompts fit another project. A text corpus, a survey extract, or a folder of PDFs can replace the two spreadsheets. Keep the five beats: get, merge, show, write, share.

Run them in order, in an empty folder. Inspect the files after each prompt before you send the next one.

## 1 · Get

```text
Download these two public CSV files and do nothing else with them:

- https://ourworldindata.org/grapher/life-expectancy.csv
- https://ourworldindata.org/grapher/gdp-per-capita-worldbank.csv

Save them under data/raw/ with stable filenames. Do not edit the raw files.
Write data/SOURCES.md with the URL, the date you downloaded each file, the
license if the page states one, and the column names.

If a download fails, stop and tell me. Do not invent a file.
```

## 2 · Merge

```text
Read data/SOURCES.md and the raw files. Merge them on Code and Year.
Keep a row only when both files have that country-year, and only when Code
is non-empty. Write data/analysis/merged.csv from code.

Write data/MERGE.md with:
- rows in each raw file
- rows in the merged file
- how many keys failed to match
- five example keys that failed

Do not impute. Do not drop a column because it looks unused.
```

## 3 · Show

```text
Using data/analysis/merged.csv, write a script that saves:

- output/figure.png — one scatter plot of countries in 2019,
  GDP per capita on the x-axis, life expectancy on the y-axis
- output/table.csv — the columns Code, Entity, GDP per capita,
  and life expectancy for the points in the figure

Label the axes. The plot is descriptive.
Print the file paths and the number of countries when you are done.
```

## 4 · Write

```text
Write note.qmd, a short Quarto note. It must:

- embed output/figure.png
- read output/table.csv in code
- state the source URLs and the download date from data/SOURCES.md
- state the merge rule and the row counts from data/MERGE.md
- say that the figure is descriptive

If a number appears in the prose, it has to come from code.
Render the note to HTML and show me the rendered file.
```

## 5 · Share

```text
Update README.md so a stranger can rerun this from a fresh clone:
the two URLs, the script, and the render command.

Show me git status and the list of files you would commit.
Commit the project files. Do not commit caches or secrets.

If I have given you a GitHub repository, push.
Then prepare a data deposit, without publishing it:
- deposit/metadata.json with the title, the year, the sources, and the authors
- deposit/FILES.md listing each file to upload and the citation the note should use

Stop there. Do not publish, upload, or send anything until I reply "publish".
```
