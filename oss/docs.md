# User docs (L1)

These rules apply to user docs, the README and user-facing strings. The base rules in
[base/base.md](../base/base.md) also apply.

## What a doc holds

- **D-01** Do not describe the UI. The user can see it. Write what the user does and what
  the software does in response.
- **D-02** Start a feature section with what the software supports or does. Then say what
  it is useful for.
- **D-03** Say what is true now. Do not tell how the text got to this state. Remove old
  states, old numbers and rejected options. The history stays in git.
- **D-04** Edit the doc that owns the fact. Do not add a dated list of changes or a second
  file with the change.
- **D-05** Keep a date only if the software depends on that date.
- **D-06** Keep the README short. Put the detail of a feature in the user guide.
- **D-07** Link the nearest guide page that says what a feature does.

## Strings and images

- **D-08** Write a UI label in 1 to 4 words. Write a tooltip or a help text in 1 sentence. Rule
  U-07 in [ui-text.md](ui-text.md) sets the form of a name and a limit of 3 words for it.
- **D-09** Write a command or service description in 1 or 2 sentences. The first sentence
  says what it does. The second sentence gives a limit that the user must obey, if there is one.
- **D-10** Other locales are translations. They do not follow the base rules. Keep their
  keys and placeholders the same as the English source.
- **D-11** Give each image alt text that says what the image shows.
- **D-12** In the help text of a form field, write only what a user needs to fill in the
  field. Put edge cases and side effects in the user guide. An example of such a detail is
  `If a task is skipped, the assigned user does not rotate`.

## Examples

| Before | After | Rules |
| --- | --- | --- |
| `A green dot shows the task is done.` | `Mark a task done. The app stops its reminders.` | D-01 |
| `We first tried a daily sync. Now the sync runs each hour.` | `The sync runs each hour.` | D-03 |
| `Updated 2025: export now supports CSV.` | `Export supports CSV.` | D-03, D-05 |

## Worked examples

### Help text for a setting

The context is a help text for a setting that picks the urgency of a notification. On
Android, a notification channel gets its importance when Android creates the channel.
The importance is set only at that time.

Before:

```text
An Android channel keeps the settings it was created with, so give the channel a new name to
change it.
```

After:

```text
To change the urgency, give the channel a new name.
```

Rules that the After text shows:

- The After text has 1 sentence, and the sentence gives one idea. (D-08, S-02)
- The sentence is an imperative with the purpose first. (S-03, S-06)
- The After text holds only what the user needs. The user guide says that a
  channel gets its importance when Android creates the channel. (D-12)
