# PR text and review comments (L1)

These rules apply to PR titles, PR bodies, commit messages, PR comments and review comments.
The base rules in [base/base.md](../base/base.md) also apply. The changelog sentence limit
does not apply.

## PR text

- **R-01** Write the title as a command or a noun phrase that says what the change does.
- **R-02** The body says what is true after the merge. Do not tell the story of how you got
  there.
- **R-03** Use the body layout that the project layer sets. This guide sets no layout.
- **R-04** Say what you checked. If you checked nothing, say so.

## Review comments

- **R-05** Start each finding with a label, `blocker` or `nit`. A style finding is a nit at
  most.
- **R-06** A finding names the file and the line. Cite the source for a claim about
  behavior.
- **R-07** A nit is normal feedback. The author fixes it or answers it in one line. If the
  author does not fix it, the answer gives the reason.
- **R-08** Reply to a false positive with a reason.
- **R-09** If you ask for a review, ask for critical feedback and name the topics.
- **R-10** A comment from a bot points to the result. It does not repeat the result.

## Footers

- **R-11** Do not write a footer yourself if your tool adds one. Never add 2 footers. This
  guide sets no footer text. A project layer sets a footer text only if no tool adds one.

## Examples

| Before | After | Rules |
| --- | --- | --- |
| `Fixed some stuff` | `Fix the due date of a snoozed task` | R-01 |
| `First I tried a cache, but it failed, so now...` | `The list loads from the store.` | R-02 |
| `Maybe rename this?` | `nit: rename load to load_books. It matches the other names.` | R-05 |
| `Good catch! I have now gone ahead and fixed this.` | `Fixed.` | R-07 |
