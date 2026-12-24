# Notes for AI agents

Read these before you change anything, and follow them in full:

1. [CONTRIBUTING.md](CONTRIBUTING.md): safety, accuracy, how to make a change, and the clean code rules.
1. [The spec](docs/requirements/learning-site.md): what has been agreed. Where it and a page disagree, ask.

These also apply to you:

- Never merge or approve a pull request, push to `main`, force-push, or publish the site unless the owner asks you to.
- Do not run anything against a Snowflake account.
- A fact from a private repository may be sensitive. If it might be, ask the owner in your conversation with them, not in an issue or pull request.
- If you find that something already agreed is wrong, say so. Do not quietly change it or work around it.
- Say plainly what you did not test.

A change is done when `npm run check` passes, `CHANGELOG.md` has an entry, any missing facts are marked as a `TODO`, and a pull request is open for a person to review.
