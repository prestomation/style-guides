# UI text (L1)

These rules apply to text that a user reads in an app, such as a label, a chip, a heading or a
hint. The base rules in [base/base.md](../base/base.md) also apply. The idea is that a UI
element shows a state or helps the user act. If an element does neither, remove it.

Colour, cards and icon sets are visual choices. Each project sets them in its own frontend
rules. This guide has no visual rules.

## Rules

- **U-01** Do not show developer words in the UI. This includes a database key, a storage
  note, `client-side` and the name of the tool that built the app. Write what the user can
  do or see.
  - Before: `Saved to local storage (client-side).`
  - After: `Saved on this device.`
- **U-02** Show a status chip or a badge only for an exception, such as `Not connected`,
  `Error` or `Syncing 3 items`. Do not show a chip for a normal state, such as `OK`,
  `Active`, `Connected` or `Live`.
  - Before: a chip `OK` on a healthy item.
  - After: no chip. A chip shows only when the item has a problem.
<!-- The rule names the words that it bans. -->
<!-- vale STE.Marketing = NO -->
- **U-03** Do not use a marketing verb or a slogan in a tool. The verbs are `elevate`,
  `supercharge`, `unleash`, `empower` and `seamless`. Say what the tool does.
  - Before: `Supercharge your team's velocity`
  - After: `Assign bugs, track progress, and ship updates.`
<!-- vale STE.Marketing = YES -->
- **U-04** A helper line must not repeat the label of its button or link. Give new
  information, or remove the line.
  - Before: button `Add reference`, hint `Click here to add a reference`
  - After: button `Add reference`, hint `Use a link or a file name.`
- **U-05** Do not use an emoji in a heading, a button or a bullet. A project layer sets
  its icon set.
  - Before: a heading `Lights` with a bulb emoji
  - After: `Lights`
- **U-06** Write a section label in sentence case. Do not use uppercase with letter spacing.
  - Before: `ACCOUNT SETTINGS` in capitals with wide letter spacing
  - After: `Account settings`

## Related rules

- Rule D-08 in [docs.md](docs.md) sets the length of a UI label and a help text.
- Rule T-02 in [base.md](../base/base.md) cuts the empty subject and verb in UI text.
