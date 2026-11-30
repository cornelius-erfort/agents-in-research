---
name: research-workflow
description: >-
  Prepare, analyze, and write up a research project without inventing data
  or sending anything. Use when downloading or merging files, fitting a model,
  making a figure or table, writing or revising a paper, checking citations,
  scraping a site, or preparing a deposit or a draft.
---

# Research workflow

## Inspect a file before using it

After a download or a merge, print the row count, the column names, and a few rows. Record how many rows went in, how many stayed, and how many were left out, and why.

If a download fails, stop. Do not invent a file, a row, or a value. Do not impute.

Restricted microdata stays out of git and out of the chat. Work from a codebook or a few mock rows.

## Keep estimation separate from figures

A model that takes hours is its own script. Figures and tables are a later script. Rerun the later script when a label, a cutoff, or a colour changes. Do not refit the model to change a plot.

Write parameters at the top of the script that uses them. Estimation writes saved results. The figure script only reads them.

If the job does not fit on this machine, name the machine it runs on and stop.

## Keep the manuscript and the repository apart

Prose lives in the manuscript. The repository holds preparation, analysis, and the files the paper reads: the figure, the table, the merge log.

Do not rewrite the argument in the code folder. Do not commit microdata or anything else that cannot be redistributed. If a script is being retired, leave it. Do not repair it.

## Cite only a page that was opened

The bibliography is the list of records actually opened. The paper may cite only those. Every number in the prose comes from a table or a figure a script wrote.

If a sentence is not on a page that was opened, keep the row in the claims file and mark it refused. In a mock review, keep a comment that catches an overclaim. Discard a comment that adds a fact the files do not support.

## Find a stable source before scraping

Before writing a scraper, look for the way the site already sends the data: a public interface, a GraphQL endpoint, or JSON embedded in the page. Use a selector only after that. Use a browser last.

Write one script someone else can run again, with a delay between requests. Leave a short note of which endpoint was chosen and why.

## Prepare the file, then stop

Write the figure, the draft, or the deposit record. Then stop. Do not upload, send, or submit.

If the question, the claim, or what would count as a failure is unclear, stop and ask.
