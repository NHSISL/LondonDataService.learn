# Contributing

Thank you for helping to improve this site. This guide is for everyone who changes it, including people using AI tools.

Before you start, [run the site on your computer](README.md#run-the-site-on-your-computer).

## Keep it safe to publish

**This repository is public.** Anyone can read its files, issues, pull requests and history. Deleting something later does not remove it from the history.

Never include:

- patient data, or realistic-looking examples taken from real records
- account identifiers, hostnames, addresses of internal systems, role names, passwords or keys
- how identifiers are protected: say that they are, not how
- staff names, internal tickets, or arrangements with one subscriber
- plans that have not been agreed for publication

Use examples that are clearly made up, such as "Made-up Surgery".

**If you are not sure, leave it out and ask the site owner privately.** Do not ask in an issue, because issues are public too.

An automatic check looks for passwords, keys, valid NHS numbers and Snowflake account addresses. It cannot spot everything, so you and your reviewer still need to look.

## Keep it accurate

- Do not guess. If a fact is missing, [add a `TODO`](#mark-something-we-do-not-know).
- Do not describe something planned as if it exists. Say that it is in development.
- Check how something works in its code or documentation before you describe it.
- Link to [LondonDataService.docs](https://github.com/NHSISL/LondonDataService.docs) for reference detail. Ask the site owner before copying from it.
- Name a private repository without linking to it.

## Make a change

1. Find or open an [issue](https://github.com/NHSISL/LondonDataService.learn/issues) that says what the change is for.
1. Make a branch from `main` named `<type>/<issue-number>-<short-description>`, such as `docs/42-explain-snapshots`. The types are `feat`, `fix`, `docs`, `refactor`, `test` and `chore`.
1. Make the change. Keep it to one purpose.
1. Add a line to [CHANGELOG.md](CHANGELOG.md) under "Unreleased".
1. Run `npm run check` and fix anything it finds.
1. Open a pull request. Say what changed, how you tested it, and what the reviewer should look at closely. Write `Closes #42` to link it to its issue.
1. A colleague reviews it and merges it.

The first time you run `npm run check`, install its test browser with `npx playwright install chromium`.

## Add a page

1. Create a file in `src/content/docs/`, in the folder for its section. Name it in lowercase with hyphens, such as `data/what-a-row-means.mdx`.
1. Start the file with its title and a one-sentence description:

   ```mdx
   ---
   title: What a row means
   description: How to work out what one row in a table stands for.
   ---
   ```

1. Write the page below that. Start headings at `##`, because the title is already the main heading.
1. Add the page to `sidebar` in `astro.config.mjs`, without the file ending: `'data/what-a-row-means'`.

To write a page that is still a placeholder, replace its `<Placeholder>` block and the `import` line above it.

### Link to another page

Write the full path, with a slash at the end:

```md
[Journey of a record](/LondonDataService.learn/platform/journey-of-a-record/)
```

It must include `/LondonDataService.learn/`, because that is where the live site is. The build fails if a link between pages is wrong.

### Mark something we do not know

Add a visible `TODO` to the page:

```mdx
import Todo from '@components/Todo.astro';

<Todo question="Who approves access requests?" />
```

Then add the question to [docs/open-questions.md](docs/open-questions.md). When it is answered, remove it from both places. `npm run todos` lists every `TODO` on the site.

### Write clearly

- Write for someone who knows SQL, but not dbt, Git, Snowflake or NHS data.
- Use short sentences, everyday words and British English.
- Explain each abbreviation the first time a page uses it.
- Use "you" for the reader.
- Make link text say where the link goes. Avoid "click here".
- Give every image a text alternative. If a diagram can be made from real text, do that instead.

## Publish a release

Only the site owner decides when to publish. The bottom of each page shows which release the live site came from.

1. Choose the next version number, such as `1.2.0`. Raise the last number for corrections, the middle one for new content, and the first one for a major change to the site.
1. Open a pull request that adds a heading such as `## [1.2.0] - 2026-01-31` to [CHANGELOG.md](CHANGELOG.md), just below `## [Unreleased]`, so that the unreleased entries sit under it.
1. Once it is merged, open **Releases > Draft a new release** on GitHub. Create the tag `v1.2.0` on `main`, and publish the release.

The site is then published automatically. Publishing stops if the tag is not in the form `v1.2.0`, is not on `main`, or has no changelog entry. Pre-releases are never published.

To go back to an earlier release, open **Actions > pages > Run workflow**, keep the branch as `main`, and enter its tag.

## Write clean code

These apply to components, scripts, styles, tests and workflows:

- **Use clear names.** A name should say what something is or does, without needing a comment.
- **Do one thing.** Keep each function, component and pull request to one purpose.
- **Say it once.** Keep each fact or rule in one place, and reuse it.
- **Keep it simple.** Build what is needed now, not what might be needed later.
- **Explain why, not what.** Use a comment only for a reason the code cannot show.
- **Leave nothing behind.** Remove unused code, commented-out code and leftover test files.
- **Test it first.** For a fix or new behaviour, write a test, see it fail, then make it pass.
- **Never hide a problem.** Do not skip a test or switch off a check to make it pass. If an exception is right, make it as narrow as you can and write down why.
- **Think before adding a tool.** Add a package only when it saves more work than it brings, and fix its exact version.

Use React only where a reader needs to interact with something. Prefer Astro components, which add nothing for the reader to download.

## What the checks do

| Command | What it checks |
| --- | --- |
| `npm run check:content` | Passwords, keys, valid NHS numbers and Snowflake account addresses |
| `npm test` | The scripts in `scripts/` |
| `npm run check:types` | Mistakes in component and test code |
| `npm run build` | That the site builds and links between pages work |
| `npm run test:browser` | Accessibility, phone layout, light and dark mode, and search. Run `npm run build` first |

`npm run check` runs them all, in this order. So does every pull request.

The [practice project](practice/README.md) has its own checks, which run when a pull request changes it.
