# AI-supported workflows in research

Workshop 2 at the WiGe Forschungs-Kolloquium, Witten/Herdecke, 1 December 2026, 14:30–15:30, room E.001.

English throughout. You drive. The room answers a few short questions and does not type. The hour runs in four parts: what an agent is and where it is strong, a finished paper that one prompt specified, limits and checks, and then practicalities and responsibility. The demonstration starts from the finished paper and works backwards through the flowchart: the figure and the abstract first, then the data, the bibliography and the mock review. The deposit was prepared and not submitted.

A second prompt set points the same shape at life expectancy and GDP per capita. The review prompts take whatever starting list you name.

## Run of show

| Min | What happens | Where |
| --- | --- | --- |
| 0–3 | What an agent is. A chatbot answers and waits. An agent pursues a goal, writes the next step itself, and keeps going | What is an agent? |
| 3–6 | The map: question to publication. The demonstration starts at the paper and works backwards | From idea to publication |
| 6–9 | Where agents are strong and where they are not. Shen's table | What are agents good at? |
| 9–12 | How much of the work moves to the agent, from you to Project APE | How much do you hand over? |
| 12–14 | What you write down once: journals, figures, and what the agent must not do. The link is `SKILL.md` | Storing general preferences |
| 14–16 | Read the example prompt: from the idea to a compiled short paper | Demonstration: Cursor |
| 16–17 | What the agent does once that prompt is sent: literature, files, analysis, figure, then stop | After you send the prompt |
| 17–20 | Open `examples/parties/paper.html`. Abstract, figure, Conservatives, discarded comment | Open the paper |
| 20–24 | Inspect the download. A script makes another specification cheap to try; we did not run a sweep | Inspect the data, then try a different choice |
| 24–27 | Scraping, when the page is the source. Where would you refuse? | When the source is a website |
| 27–30 | The bibliography as a file. Five entries; the ParlGov one is a data citation, not an opened article | The bibliography is a file |
| 30–34 | A mock review, two referee roles, then the reply. Two kept, two discarded, nothing submitted | A mock review, and then a reply |
| 34–37 | Product development against research. Popescu's table, now with the demo behind it | Were agents built for research? |
| 37–38 | Hand the same work over, and the practice at checking it goes | Using agents means less practice |
| 38–40 | You still sign the code and the text. Open the figure, the merge log, and the claims | We need to verify code and outputs |
| 40–44 | What can go wrong. Only the refused citation claims happened in this project; the rest are checks | What can go wrong |
| 44–47 | Sensitive data: the agent sees mock rows, not the file. Public files in this demo | Data protection |
| 47–49 | Four ways to run the same prompt | Several ways to run the same prompt |
| 49–52 | Which model is enough. Cursor's plan and Anthropic's models are different bills | Which model is enough? |
| 52–55 | Six procedures from earlier projects. The file is `.cursor/skills/research-workflow/SKILL.md` | Skills I keep |
| 55–58 | Open: do agents make the work better, or only faster? Who checks it? | Do agents improve or harm research? |
| 58–60 | Open: do we disclose the use, and where is the line? | Do we need to disclose the use? |

The references slide comes after the close. It is not timed.

Speaker notes carry the timing. The click-through note names the file and the sentence for each stop.

## How the room is asked

Three short questions. After coffee, a mixed room either goes quiet or turns the last ten minutes into tech support. Nobody needs a laptop open.

1. **At the mock review.** Ask whether they would have kept the discarded sentence, the one that calls the Chapel Hill vote an expert estimate. No opened page says that.
2. **Open, on whether agents help.** "Do they make the work better, or only faster?" A few minutes. Do not answer it for them. The questions are on the slide.
3. **Open, on disclosure.** "Do we need to disclose the use?" A few minutes. The room draws the line. The slide does not.

## What you open

[`examples/parties/paper.html`](examples/parties/paper.html) is the demonstration. Open it in this order if you need the files behind it.

1. `paper.html` — abstract, figure, result, literature, revision note
2. `references.bib` — the five records the paper is allowed to cite
3. `mock-review.md` — two comments kept, two discarded
4. `output/figure.png` — the image the script wrote
5. `data/MERGE.md` — 279 parties in, 139 in the figure, 140 left out
6. `review/claims.csv` — claims with a locator, including the refused sentences
7. `deposit/metadata.json` — draft. Nothing was uploaded

The ParlGov election file ends on 25 June 2023. The expert survey was fielded at the end of 2024, and the Chapel Hill file records election year 2024 beside the Conservative vote of 23.7. That gap is why the two vote shares disagree. Say so when you open the Conservatives.

The review does not explain that gap by claiming the Chapel Hill column is an expert guess. The opened papers call vote share an auxiliary variable and point the definition at a codebook this folder did not open. The sentence that says otherwise is in `review/claims.csv`, marked refused. Ask the room whether they would have kept it.

## The prompts

- [prompts/paper.md](prompts/paper.md) — the one prompt behind the paper you open
- [prompts/parties.md](prompts/parties.md) — the same job split into five prompts, if you want to show the steps
- [prompts/indicators.md](prompts/indicators.md) — the same five beats for life expectancy and GDP per capita
- [prompts/review.md](prompts/review.md) — the literature loop on its own. You name the starting list
- [.cursor/skills/research-workflow/SKILL.md](.cursor/skills/research-workflow/SKILL.md) — the Cursor skill. Six procedures from earlier projects. The slide "Skills I keep" is the short version

Four ways to run any of these:

- An editor agent (Cursor, Copilot, Windsurf), with the folder as context
- A terminal agent (Claude Code, Codex, Gemini CLI)
- Any chat model, if a person runs the script and reads the log
- The script alone, once it exists. Rendering does not need a model

## Render the slides

From this folder, with [Quarto](https://quarto.org):

```bash
quarto render slides/workshop.qmd
```

Open `slides/workshop.html`. Arrow keys move. The design follows `inspo/`.

Outside materials, and where each one is used, are in [SOURCES.md](SOURCES.md).

To rebuild the paper later, from `examples/parties/`:

```bash
Rscript scripts/build.R
quarto render paper.qmd
```

## Decisions

- You drive. Discussion only, no typing
- The demonstration is the finished paper. The indicator prompts stay as the other option. The review prompts take whatever starting list you give them
- Spoken English, with these slides
- The folder is finished before the day. Do not regenerate it in the room
