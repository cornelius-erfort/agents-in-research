# Five prompts: a literature review

The same loop as the data prompts. You name the starting set. The agent does not decide what the field is.

The prompts name files and checks. They do not name a product. A Zotero export, a folder of PDFs, Elicit, Consensus, Semantic Scholar, OpenAlex, an editor agent, or a chat can supply the text. The check is the row: a claim without a place in an opened paper is marked refused and kept in the file.

Run them in order. Inspect the files after each prompt before you send the next one.

The finished result of one run, on the papers behind the party files, is in `examples/parties/review/`. Point the same prompts at the papers for the indicator files, or at any short list, when the room is not working on parties.

## 1 · Get

```text
Here is the question, and here is the starting list. Do not add papers.

Question: [the question]
Starting list: [DOIs, or paths to PDFs already in the folder]

Write review/SEARCH.md with:
- the question
- the date
- for each item, what you actually opened (PDF, abstract, or the citation only)
- what you did not search

If a PDF will not open, record that and stop on that item. Do not invent a paper,
a page, or a quotation. This is not a systematic review. Say so in the log.
```

## 2 · Extract

```text
Read review/SEARCH.md and only the pages it says were opened.

Write review/papers.csv with one row per item on the starting list:
paper id, authors, year, title, venue, DOI, and whether a PDF, a manuscript,
or only the record was opened.

Write review/claims.csv with one row per sentence:
id, paper id, status, claim, locator.

Status is "opened" only when the locator is a page named in the search log.
If a sentence would be useful and no opened page says it, keep the row and
set status to "refused". Do not delete refused rows.
```

## 3 · Show

```text
Print, from the two csv files:
- how many records were opened, and how many are citation only
- how many claims have status opened
- every refused claim, with the reason in the locator column

Do not add a claim in this step.
```

## 4 · Write

```text
Add a short section to the note. It must read review/claims.csv and
review/papers.csv in code.

The section states:
- the question, from review/SEARCH.md
- that the search log lists what was not opened
- the count of opened claims and the count of refused claims
- the refused claims themselves

Every citation in the prose has to be a paper id in papers.csv.
Render the note and show me the section.
```

## 5 · Stop

```text
Show me the refused rows again.

Do not add papers. Do not call the review complete, exhaustive, or up to date.
Do not email it, upload it, or submit it.

Stop there, until I reply with another list or with "publish".
```
