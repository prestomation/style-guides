# Base style (L0)

These rules apply to all English text that people read. The rules come from ASD-STE100
Simplified Technical English. They apply to these types of text:

- User docs and changelog entries.
- PR titles, PR bodies and review comments.
- Issue text and replies to outside people.
- Commit messages and code comments.

Other locales are translations. The checklist in [checklist.md](checklist.md) helps before a commit.
Rule D-10 in [oss/docs.md](../oss/docs.md) applies to them.
Text in the maintainer's own voice has one exemption, rule Y-03 in
[oss/replies.md](../oss/replies.md).

## Words

- **W-01** Use one word for one thing, and one meaning for one word. Do not change words for
  variety. A project layer keeps the list of approved names.
- **W-02** Use the shortest common word. Write `start`, `use` and `show`, not `initiate`,
  `utilize` and `surface`.
- **W-03** Do not use slang, idiom or metaphor. Write `how it works`, not `under the hood`.
- **W-04** Do not use contractions. Write numbers as numerals (`3 tasks`), except at the start
  of a sentence.
- **W-05** Use `must` for a requirement and `can` for a possibility. Do not use `may`,
  `might`, `should` or `could`.
- **W-06** Use `if` for a condition and `when` for a time. Write `make sure that`, not
  `ensure`.
- **W-07** Do not put more than 3 nouns in a row. Write `the list of tasks that are due`, not
  `the due task list view`.
- **W-08** Name the noun. Do not write `nothing`, `anything` or `something` if a real noun
  fits.
- **W-09** Say what a thing does. Do not write about what the software does not do. In user
  text, `yet`, `for now` and `in a later version` are a sign of this fault. The 1 exception is
  a limit that the user meets on the screen and must act on. Write it as an instruction, such
  as `If your name is missing, link your user to a person in Settings → People`. The result of
  an event can have a negative, as in S-06.
  - Before: `Notifications do not use the person yet.`
  - After: remove the sentence.
- **W-10** A product or platform name takes no article. Write `Open Firefox`, not
  `Open the Firefox`. Keep the article for a common noun that the name modifies.

  | Wrong | Right | Rule |
  | --- | --- | --- |
  | `Open the Firefox.` | `Open Firefox.` | W-10 |
  | `Open Android app.` | `Open the Android app.` | W-10, S-05 |

- **W-11** Do not use a term that the text has not explained, such as `a tie`. Say what happens.
  - Before: `The order of the list is the order of the turns, and it decides a tie. If you add
    a person, the count of completions starts again for each person.`
  - After: `If 2 people have done the task the same number of times, it goes to whichever of
    them comes next in the list. When a new person is added to the rotation, all completion
    counts are reset.`

## Sentences

- **S-01** Write 20 words or fewer in an instruction, and 25 words or fewer in a description.
- **S-02** Give one instruction or one idea in each sentence.
- **S-03** Use the simple present tense to describe. Use the imperative to instruct.
- **S-04** Do not use an `-ing` form as the main verb. Write `before you start the app`, not
  `before starting the app`. An `-ing` form is correct as a noun, such as `synchronizing the
  tasks takes 2 minutes`.
- **S-05** Do not omit an article. Do not omit `that` after `make sure`, `confirm` and
  `check`.
- **S-06** Put a condition before its instruction or its result. Write `If the book is late,
  the app sends a notice`. Start with `If` for a condition or `When` for an event. Then
  give the result for the thing that the reader cares about. Do not make a noun of an action,
  such as `a skip` or `a save`, the subject of a result.
  - Before: `A skip does not change the person`
  - After: `If a task is skipped, the assigned user does not rotate`
  - After, for an event: `When a new person is added to the rotation, all completion counts are
    reset.`

  The name of a process is a correct subject for a fact about that process, such as
  `The sync runs each hour`.
- **S-07** Do not use parentheses for a second thought. Write a new sentence, or remove it.
- **S-08** Do not use an em dash, a semicolon in prose, or a rhetorical question.

## Paragraphs

- **P-01** Write 6 sentences or fewer and 1 topic in a paragraph. Put the topic sentence
  first.
- **P-02** Use a numbered list for steps. Use bullets for items with no sequence. Do not put
  more than 2 items in a series in one sentence.
- **P-03** Put a warning before the step that it applies to. Write it as a command.
- **P-04** Use a table for data with 2 or more attributes in each row. Keep the cells short.
- **P-05** Write a heading as a noun phrase or a command, such as `Install the app`.

## Voice

- **V-01** State the fact first. Then say what it is for. Do not open with a problem or a
  scene.
- **V-02** Write about the software and the settings, not about people. Text about the
  effect of a setting can name people, as in W-11.
- **V-03** Do not give human traits to software. It does not `know`, `want` or `remember`.
  Write what it does, such as `stores` or `reads`.
- **V-04** Give a reason only if the maintainer stated it. Do not invent a reason.
- **V-05** Do not invent a context that the software does not have.
- **V-06** Use the active voice if the reader does the action. The passive voice is correct
  if the actor is obvious or is the software. It is also correct after `If` or `When` if the
  actor does not matter, such as `If a task is skipped`.

## Tone

- **T-01** Do not write for effect. Do not use `simply`, `just`, `note that` or `it is important to
  note`.
- **T-02** In UI text, help text and a short value line, cut the empty subject and verb.
  Write `Due every 6 months`, not `It comes due every 6 months`. In documentation, a full
  sentence is correct if the subject names a real thing.
- **T-03** Do not tell a story. Do not repeat a point in different words.
- **T-04** Do not use a contrast formula. This applies to both forms, `not X, but Y` and
  `X, not Y`. Write Y.
- **T-05** Do not use a colon that sets up a reveal.
- **T-06** Do not use an aphorism or a line that you wrote to sound neat.
- **T-07** Do not use a dramatic fragment. An example is `No setup. No fuss.`
- **T-08** Do not put quotation marks around a name that you made up.
- **T-09** Do not use a stock phrase, such as `worth noting`, `in short` or `out of the box`.
- **T-10** Do not use alliteration, wordplay or a pun.

## Examples

| Before | After | Rules |
| --- | --- | --- |
| `Simply tap Save, and you're done!` | `Select Save.` | T-01, W-04 |
| `The app knows when a book is late.` | `The app marks a book as late on its due date.` | V-03 |
| `Starting the sync may take a while.` | `The first sync can take 2 minutes.` | S-04, W-05 |
| `Not a list, but a plan for each day.` | `The app shows the tasks due each day.` | T-04, W-09 |
