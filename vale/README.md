# Vale style STE

The style `STE` checks some of the base rules with [Vale](https://vale.sh). Use it with the
third-party package `ai-tells`, which checks most of the tone rules.

| File | Rule | Checks |
| --- | --- | --- |
| [Motivation.yml](STE/Motivation.yml) | V-01 | An opener that gives a reason to care |
| [Personification.yml](STE/Personification.yml) | V-03 | Software with human traits |
| [Marketing.yml](STE/Marketing.yml) | U-03 | A marketing verb in UI text |

## Use the package

1. Copy [example.vale.ini](example.vale.ini) to the root of the project as `.vale.ini`.
2. Run `vale sync`.
3. Run `vale` on the Markdown files.

Each push to `main` of this repo builds `STE.zip` and puts it on the release with the tag
`latest`. A project reads that URL, so a project gets each rule change at once.

A new rule can find old text in a project. If the project CI checks only added lines, old
text does not fail.

## Turn off a rule

To turn off a rule for one file, add a line to that file section of `.vale.ini`. Give the
reason in a comment:

```ini
# The guide is about travel, so "travels" names a user action.
STE.Personification = NO
```

To turn off a rule for some lines, put Vale comments around the lines. Give the reason:

```markdown
<!-- The quote is a user message. -->
<!-- vale STE.Personification = NO -->
The user wrote: "The app knows me."
<!-- vale STE.Personification = YES -->
```

## Add project words

Add a project style, such as `styles/Project/`, after `STE` in `BasedOnStyles`. Put the
project nouns and approved names there.
