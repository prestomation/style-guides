# Style guides

This repo holds shared rules for text that people read in open source projects. The rules
cover user docs, changelogs, PR text, review comments, issues and replies to outside people.
The rules do not cover code, tests, CI or process.

## Layers

| Layer | Folder | Applies to |
| --- | --- | --- |
| L0 base | [base/base.md](base/base.md) | All English text that people read. |
| L1 open source text | [oss/](oss/) | Docs, changelog, PR text, issues and replies. |
| L2 project layer | In each project repo | One project only. |

The L1 files are [docs.md](oss/docs.md), [changelog.md](oss/changelog.md),
[pull-requests.md](oss/pull-requests.md), [issues.md](oss/issues.md),
[replies.md](oss/replies.md) and [ui-text.md](oss/ui-text.md).

## Refer to this repo

A project refers to the `main` branch on GitHub. It does not copy or pin the files. Put this
short line in the agent instructions of the project:

```text
Style: prestomation/style-guides
```

Or use the long form:

```text
Text style: read base/ and oss/ at https://github.com/prestomation/style-guides,
then the project layer in STYLE.md.
```

## Add a project layer

A project keeps its own rules in one file, such as `STYLE.md`. The file can do these
things:

- Add a rule, such as a list of approved names.
- Tighten a rule, such as a lower word limit for UI strings.
- Override a rule. Name the rule ID and give a reason in an override list at the top of
  the file.

```markdown
## Overrides

- C-09: Credits go in the release body. Reason: the release tool removes them from bullets.
```

## Rule IDs

Each rule has a stable ID, such as `W-01`. The ID stays the same. If a rule is removed or
renamed, [removed.md](removed.md) lists its ID with a note.

| Letter | Topic | Letter | Topic |
| --- | --- | --- | --- |
| W | Words | C | Changelog |
| S | Sentences | D | User docs |
| P | Paragraphs | R | PR text and review comments |
| V | Voice | I | Issues |
| T | Tone | Y | Replies to outside people |
| U | UI text | | |

## Vale

The [vale/](vale/) folder holds the Vale style `STE`. Each push to `main` publishes it as
`STE.zip` on the release with the tag `latest`. The setup is in [vale/README.md](vale/README.md).

## Owner feedback

When the owner gives feedback on text, update the rules in the same change. Update the guide,
a Vale rule or both. Keep the rule IDs stable. If a rule goes, add it to
[removed.md](removed.md).

## Public text only

This repo is public. Rules and examples are generic. Do not add project names, issue or PR
numbers, internal links, host names, keys, run IDs or cost numbers. A check fails on these
patterns.

## License

All files in this repo are under [CC BY 4.0](LICENSE). This includes the Vale files and the
scripts.
