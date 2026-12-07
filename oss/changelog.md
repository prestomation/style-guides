# Changelog (L1)

These rules apply to each entry in a changelog and in release notes. The base rules in
[base/base.md](../base/base.md) also apply. The tone rules T-01 to T-10 are strict here.

## Entries

- **C-01** Write 1 bullet for each user-facing change. Write 3 sentences or fewer in the
  bullet. The bold lead is the first sentence.
- **C-02** Write the bold lead as a noun phrase of 2 to 5 words. Do not use articles in it.
- **C-03** Do not start the lead with `The app can now` or a similar phrase. Cut it to the
  noun.
- **C-04** Make the lead complete without the rest of the bullet. A tool can quote it alone.
- **C-05** Say what the user gets. Do not describe the mechanism or list each new field.
  Put that detail in the user docs or the PR body. If a cut would lose a real fact, write 2
  bullets with one change in each. Do not cut the fact.
- **C-06** Describe only the behavior that a user can see. Do not name internal parts.
- **C-07** Do not write an entry for a change that only developers see, such as CI or
  agent rules.
- **C-08** Give a breaking change its own bullet under `Changed`. The bullet says what the
  user must change.
- **C-09** Credit an outside contributor with `(Thanks @user!)` at the end of the bullet.
  The credit is outside the sentence limit.
- **C-10** A stable section describes all changes since the last stable release. Merge the
  beta entries as a user who upgrades from the last stable sees them.
- **C-11** Link the lead of an `Added` bullet to the guide page of the feature. The project
  layer sets the link form.

A project layer sets how a bullet refers to an issue, and what a release tool reads.

## Examples

| Before | After | Rules |
| --- | --- | --- |
| `**You can now export your whole library to a file.**` | `**Library export.**` | C-02, C-03 |
| `**Search.** We rebuilt the index and added 4 fields.` | `**Search by author.**` | C-05 |
| `**Faster CI.** Tests run in parallel.` | Do not add an entry. | C-07 |
