# Issues (L1)

These rules apply to issue titles, issue bodies and issue forms. The base rules in
[base/base.md](../base/base.md) also apply.

## Rules

- **I-01** The title names the thing and the place.
- **I-02** The body has 3 parts in this sequence. Add a part only if the issue needs it.
  1. What was seen.
  2. What is asked.
  3. `Done when`, with a check that a person can do.
- **I-03** Ask the maintainer before you file a follow-up issue.
- **I-04** Write one problem in one issue.
- **I-05** If a form section does not apply, remove it. Give the reason in one line.
- **I-06** Labels and help text in an issue form follow the base rules. A label is a noun
  phrase. Do not put a question or thanks in a label.

This guide does not set a rule about comments on an issue. The project layer sets that rule.

## Example

```markdown
Title: Export: a book with no author is not in the file

What was seen: An export of 20 books gave a file with 19 rows. The missing book has no
author.

What is asked: Export each book, with or without an author.

Done when: An export of a library with a book that has no author has 1 row for each book.
```
