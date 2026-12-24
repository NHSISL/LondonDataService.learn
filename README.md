# LondonDataService.learn

A learning site for people joining London Data Service (LDS) data engineering: what LDS does, how the platform fits together, how to get set up, and how to make a first change.

**Status:** being built; not published yet. See the [spec](docs/requirements/learning-site.md), the [open questions](docs/open-questions.md) and the [issues](https://github.com/NHSISL/LondonDataService.learn/issues).

Technical reference is in [LondonDataService.docs](https://github.com/NHSISL/LondonDataService.docs).

This repository is public. Never add patient data, credentials, account names, security details or staff names, in files, issues or pull requests.

## Run the site

You need the Node version in `.nvmrc`.

```sh
npm ci
npm run dev      # open the address it prints
npm run check    # everything the pull request check runs
npm run todos    # list open TODOs
```

The first time you run `npm run check`, install its test browser with `npx playwright install chromium`.

Links between pages must start with `/LondonDataService.learn/`, because that is where GitHub Pages will serve the site.

## Publish the site

Merging to `main` does not publish anything yet. To publish, once the owner has agreed:

1. The first time only, a repository admin sets **Settings > Pages > Source** to **GitHub Actions**.
1. Open **Actions > pages > Run workflow** and run it on `main`.

## Licence

[AGPL-3.0](LICENSE). The OneLondon logo and icon are not covered by this licence and belong to their owner. They come from [OneLondon's website](https://www.onelondon.online/) and must not be altered.
