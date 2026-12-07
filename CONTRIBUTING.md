# Contributing

- Each rule change is a PR. The owner approves each PR.
- Do not change a rule ID. A project can cite the ID in its override list.
- Give a new rule the next free ID in its group.
- Add the ID of a removed or renamed rule to [removed.md](removed.md) in the same PR.
- Write in the style of [base/base.md](base/base.md). The Vale check runs on each Markdown file.
- Use generic examples, such as `the app`, `a task` or `a book`.
- Do not add private facts. Do not add project names, issue numbers, internal links or keys.
- When the owner gives feedback on text, update the rules in the same change. Update the
  guide, a Vale rule or both.
- All files are under [CC BY 4.0](LICENSE). A contribution is under the same license.

## Private names

The public-safe scan can also block private names. Put them in the optional repository secret
`PUBLIC_SAFE_EXTRA`, one name on each line. The names are never in the repo. If the secret is
not set, the scan uses only the patterns in `ci/banned.txt`.
