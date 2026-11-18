# A few prompts, a whole project

Workshop 2 at the [WiGe Forschungs-Kolloquium](inspo/), Witten/Herdecke, 1 December 2026, 14:30–15:30, room E.001.

English slides for a mixed faculty: economics, politics, sociology, and neighbors. The hour is one pipeline, run in public, then one prompt the room can touch. It is an introduction to agentic workflows, a look at several tools, and a summary of what stays with the researcher.

The example is life expectancy and GDP per capita from Our World in Data. It is public, small, and obviously descriptive. The same five prompts fit a text corpus, a survey extract, or a folder of PDFs if you swap the sources and the question.

## Run of show

| Min | What happens | Slide |
| --- | --- | --- |
| 0–8 | Contract for the hour, hands on where projects stall, what an agent returns | The hour → An agent returns files |
| 8–14 | The five beats, and four ways to run them | One pipeline → Several ways to run it |
| 14–22 | Other jobs the loop covers, then the five prompts | The same loop → Five prompts |
| 22–42 | Live run from an empty folder. The hold slide stays up | While it runs |
| 42–46 | Pairs: where should it stop and wait? | Where should it stop |
| 46–54 | One prompt, three doors. Or the room names a twist and you run it | You try one prompt |
| 54–60 | What you still judge. One sentence to a neighbor | What you still do |

Speaker notes on each slide carry the timing and the instruction.

## How the room is asked

Three beats, instead of an open question period. After coffee, a mixed room either goes quiet or turns the last ten minutes into tech support.

1. **Hands, at the start.** "Where does a project stall for you?" Read it once, wait, count out loud. Use the largest group to decide where you linger in the demo.
2. **Pairs, after they have seen files.** "Where should the agent stop and wait?" Ninety seconds, then two voices. This is also the moment before anything is uploaded. Ask "publish, or wait?" and then run the prompt that waits.
3. **One sentence, at the end.** "The first thing I would hand over is ______. " Neighbor first. Two people out loud if a minute remains. Stop at 15:30.

The question is on the slide in large type so you can stand in the pause.

If laptops are not ready, the middle block changes shape and the hour still works. Ask for one constraint ("Europe only", "add the year 2000") and run it as the next prompt. Success for the room is a file they watched you open.

## The pipeline

Full prompt text: [prompts/pipeline.md](prompts/pipeline.md).

1. **Get.** Download the two CSV files. Leave them untouched. Write the source note.
2. **Merge.** Inner join on country code and year. Write the log, including five keys that failed.
3. **Show.** One scatter plot for 2019, and the table behind it.
4. **Write.** A Quarto note that loads those files. Render HTML. Numbers in the prose come from code.
5. **Share.** README a stranger can rerun. Commit. Push only if a repository was named. Draft a data deposit and stop before publish.

Four ways to run the same text:

- An editor agent (Cursor, Copilot, Windsurf), with the folder as context
- A terminal agent (Claude Code, Codex, Gemini CLI)
- Any chat model, if a person runs the script and reads the log
- The script alone, once it exists. Rendering does not need a model

The live path can be whichever is already installed. The slides do not depend on one vendor.

## Prepare on the day

- An empty folder, the five prompts, and a network connection for the two downloads
- A finished backup of the same run, on disk, in case the hall network fails. Open it and say so
- The deposit prompt stops until you reply `publish`. Do not log a Dataverse session that can publish in one keystroke
- Slides rendered on the machine you will present from

## Render the slides

From this folder, with [Quarto](https://quarto.org) installed:

```bash
quarto render slides/workshop.qmd
```

Open `slides/workshop.html`. Arrow keys move. The design follows `inspo/`: left-aligned, one claim per slide, notes under each slide.

## Still to decide

The deck currently assumes the recommended answers. Change these and the slides should change with them.

- You drive the full pipeline, and the room tries one prompt if laptops are ready
- The live tool is whatever is already on your machine. The deck stays product-neutral
- The example stays the two Our World in Data files
- You speak English, with these slides
- Audience input stays the three beats above
- Before 14:30, keep both an empty folder and a finished backup
