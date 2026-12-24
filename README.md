# LondonDataService.learn

A learning site for people joining London Data Service (LDS) data engineering: what LDS does, how the platform fits together, how to get set up, and how to make a first change.

**Read the site:** <https://nhsisl.github.io/LondonDataService.learn/>

**Status:** early version. Some pages are not written yet, and say so.

| You want to | Go to |
| --- | --- |
| Change the site or add a page | [CONTRIBUTING.md](CONTRIBUTING.md) |
| See what is planned | [The spec](docs/requirements/learning-site.md) and [the issues](https://github.com/NHSISL/LondonDataService.learn/issues) |
| See what we do not know yet | [Open questions](docs/open-questions.md) |
| Look up a table, column or release | [LondonDataService.docs](https://github.com/NHSISL/LondonDataService.docs) |

## Run the site on your computer

### 1. Install Git and Node

On **Windows**, open PowerShell and run:

```powershell
winget install Git.Git
winget install OpenJS.NodeJS.LTS
```

Close PowerShell and open it again, then run `node --version`. It must start with `v26`, and be at least the version in [`.nvmrc`](.nvmrc).

On **Mac or Linux**, install Git and [nvm](https://github.com/nvm-sh/nvm). Once you have a copy of the site (step 2), run `nvm install` inside its folder to get the right version of Node.

### 2. Get a copy of the site

```sh
git clone https://github.com/NHSISL/LondonDataService.learn.git
cd LondonDataService.learn
npm ci
```

`npm ci` installs the exact versions of the tools the site needs.

### 3. Start it

```sh
npm run dev
```

Open the address it shows. The page updates when you save a file. Press `Ctrl+C` to stop.

Search does not work here. To try it, run `npm run build` and then `npm run preview`.

## Publish the site

Merging to `main` does not change the live site. Once the owner has agreed to publish, open **Actions > pages > Run workflow** and run it on `main`.

[Issue 26](https://github.com/NHSISL/LondonDataService.learn/issues/26) will change this, so that the site is published from a numbered release.

## Licence

[AGPL-3.0](LICENSE). The OneLondon logo and icon are not covered by this licence and belong to their owner. They come from [OneLondon's website](https://www.onelondon.online/) and must not be altered.
