# Spec: LDS data engineering learning site

Status: approved

## Problem Statement

People joining London Data Service (LDS) data engineering have no single place that explains what LDS does, how the platform fits together, how to get set up, or how to make a first change. What exists is spread across many repositories, written for people who already know the platform, and describes several ways of working.

## Solution

A public, static learning site. It takes someone who can write SQL, but may not know dbt, Git workflows, Snowflake or NHS data, from "what is LDS?" to a merged pull request. It orients and teaches. It is not an operations runbook or a technical reference: that stays in `LondonDataService.docs`, which the site links to.

Version 1 is the whole site structure, with "Start here" and "Journey of a record" written and every other page a clearly marked placeholder.

## User Stories

1. As a new starter, I want to know what LDS does and who it serves, so that I understand the purpose of my work.
2. As a new starter, I want to know how the team works and where to ask for help, so that I do not get stuck.
3. As a new starter, I want a first-week checklist, so that I know what to do and in what order.
4. As a new starter, I want to follow one record from a GP practice to a subscriber, so that I can place every repository and term I meet.
5. As a new starter, I want to know what is live and what is still being built, so that I do not look for things that do not exist yet.
6. As a SQL writer new to dbt and Git, I want terms explained when they first appear, so that I can follow a page without prior knowledge.
7. As a learner, I want a made-up project to practise on, so that I can start before I have Snowflake access and without touching real data.
8. As a learner, I want to take a change from branch to merged pull request in my own copy, so that mistakes are harmless.
9. As a contributor, I want one common way of working, and to see where a repository differs, so that I can move between repositories.
10. As a reader, I want to search the site, use it on a phone and choose dark mode, so that it suits how I work.
11. As a reader using assistive technology, I want the site and its diagrams to be accessible, so that I can use all of it.
12. As a reader, I want missing information to be visibly marked, so that I do not mistake a gap for a fact.
13. As a content author, I want simple instructions for running the site and adding a page, so that I can contribute without knowing Astro.
14. As the site owner, I want unsafe content and broken links caught before merge, so that nothing sensitive or broken is published.
15. As the site owner, I want to decide when the site goes live, so that nothing is published before sign-off.
16. As someone who already knows some dbt, Git or Snowflake, I want to start at my own level, so that I do not repeat what I know.
17. As a learner, I want to practise each skill and check my answer, so that I can work on my own with confidence.

## Implementation Decisions

### Content

- **Names:** "London Data Service (LDS)". OneLondon is the collaborative programme of London's integrated care boards (ICBs), hosted by North East London ICB; it formed LDS. OLIDS is the "One London Integrated Data Set". "OneLondon Data and Analytics Services" is not used. The site is titled "Learn LDS data engineering".
- **Language:** British English, plain words, acronyms explained at first use.
- **Structure:** Start here; Understand the platform; Understand the data; Get set up; Learn dbt; Learn Git; Learn Snowflake; First contribution; How we build; Glossary and links. The three "Learn" sections come after version 1. "Get set up" covers only installing tools and getting access.
- **GP suppliers:** EMIS and TPP are live. Medicus is described as agreed and planned, not live, with no date.
- **Community and mental health:** "LDS also receives data from several community and mental health services, mostly through TPP extracts." Services are not named.
- **Commissioning data:** national and local data comes through DSCRO, provided by NECS, and is copied into files. Azure Synapse reads them and works out which organisations may receive each record, and each organisation's share is loaded into Snowflake. The datasets are named on "Where data comes from". In 2027, `lds.core.engine` is planned to load this data straight into Snowflake. The site gives no more technical detail than this.
- **Team:** all of LDS, by job title, with no numbers or names. Work is tracked in Azure Boards, and in GitHub issues for some repositories.
- **OLIDS record journey (live):**
  1. A GP practice or service records care in EMIS or TPP.
  2. The supplier's extract arrives as files in cloud storage.
  3. Files are loaded into raw Snowflake tables.
  4. Sequenced: the latest version of each record is marked, data types are tidied and LDS identifiers are added.
  5. Transformed: the latest version of each record is reshaped into OLIDS.
  6. Combined and enriched: suppliers are joined, and data from the Personal Demographics Service (PDS), property references (UPRN), the national data opt-out and terminology is added.
  7. Shared: each subscriber sees only the records allocated to it, through Snowflake data sharing.
- **Intended journey (in development):** a separate, labelled section covers the newer repositories. `lds.core.engine` generates ingestion for each dataset from one settings file, giving the latest state and the full history of each record. `lds.transform.conformed` makes source data consistent. `lds.datapoints` holds shared definitions that produce standard facts about patients. `LondonDataService.Egress` is for sending data out. The section never reads as if these were live.
- **Repositories:** personal repositories are treated as moving to the NHSISL organisation. A repository is linked only once it is public; otherwise it is named without a link.
- **Common way of working:**
  - Branches: `<type>/<issue-number>-<short-description>`, for example `fix/42-handle-missing-dates`, with types `feat`, `fix`, `docs`, `refactor`, `test` and `chore`.
  - A failing test first, on DuckDB with synthetic data.
  - A pull request with one reviewer and a changelog entry.
  - Releases numbered `vX.Y.Z`.
  - A short table shows where each repository differs today.
- **First-week checklist:** meet the team and your buddy; complete information governance training; get GitHub access with two-factor sign-in; request Snowflake access; install VS Code, Git and Python; read the record journey; run the practice project; open a first pull request.
- **Setup instructions:** Windows first (VS Code and PowerShell), with short notes for Mac and Linux.

### Skills sections (after version 1)

These sections are for the whole team, from people new to a tool to people who use it every day. The aim is for everyone to be able to work independently.

- **Order:** dbt, then Git, then Snowflake. Version 1 is launched first, and each section or level is its own release.
- **Learn dbt** has three levels: foundation, intermediate and advanced. It ends with a longer task.
- **dbt version:** lessons use version 2, in the full `dbt` edition. It is free, but has [its own licence](https://www.getdbt.com/dbt-product-license-agreement), which also covers dbt's VS Code extension. The open source edition, `dbt-oss`, is the fallback. The practice project also works on version 1, which LDS repositories use, and lessons point out where the two differ.
- **DuckDB first:** all the dbt lessons run on the learner's own computer. The same project is then deployed to Snowflake at the end of "Learn Snowflake".
- **Learn Git** explains how Git works. It shows each step in VS Code first, then the matching Git command.
- **Learn Snowflake** is practised with made-up data only, in an account for internal staff. Learners also deploy the practice project there with dbt. It is an existing account, and people ask the service desk for access. Learners deploy from VS Code with their own login, and automatic checks never connect to it. A short guide explains what the spending limit means in practice on the smallest warehouse size. The site never gives the account's name, address or roles.
- **Starting dbt before Git:** "Get set up" gives the few Git commands needed to copy the practice project, and leaves the explanation to "Learn Git".
- **Each lesson** says what the reader will be able to do and what to read first. It has a short explanation, a worked example, an exercise with a hidden answer, and a short quiz.
- **Quizzes** give feedback straight away, work with a keyboard and screen reader, and save nothing.
- **Trying it out:** colleagues at different levels try each section before it is released.
- Lessons link to the official documentation instead of repeating it.

### Practice project (after version 1)

The [design](../design/practice-project.md) has the detail. A small fictional dbt project in this repository. Two made-up vet clinic systems feed one common model, mirroring how EMIS and TPP feed OLIDS. It runs on DuckDB, and later on the Snowflake practice account too. Learners work in their own fork, a colleague reviews, and they merge there. `LondonDataService.reference` and OLIDS_Share are then suggested for a first real contribution.

### Public content rules

Never include:

- patient data, or realistic-looking examples taken from real records
- account identifiers, hostnames, internal URLs, role names or credentials
- details of security controls, masking or row access policy design: say that identifiers are protected, not how
- staff names, internal tickets, unreleased plans (other than those agreed above) or subscriber-specific arrangements

Only sensitive or security matters need asking about before a fact from a private repository is used. Content from `LondonDataService.docs` is linked to, and copied only with the owner's agreement.

Missing facts appear on the page as a visible `TODO`, and one command lists them all.

### Site

- Astro Starlight, static output, Markdown and MDX. Node 26 (the current long-term support release), pinned, with a lockfile.
- Served from `https://nhsisl.github.io/LondonDataService.learn/`, so every link must work under that base path.
- No React in version 1: nothing in it needs interaction. No certificates or progress tracking. Quizzes come with the skills sections.
- The record journey diagram is static, works in light and dark mode, and has a full text equivalent.
- OneLondon branding: the logo from OneLondon's website, unaltered, on a white panel in dark mode so it stays readable. The site says in text that OneLondon is hosted by NHS North East London ICB. The NHS logo is left out until its use beside OneLondon's is confirmed. Dark teal for links and headings; bright cyan for decoration only, as it is too pale for text. Logos are not covered by the repository's licence.
- WCAG 2.2 AA, with an accessibility statement naming North East London ICB as the responsible organisation and `isl.support@nhs.net` as the contact.
- Licence: AGPL-3.0, as for the other public LDS repositories.

### Delivery

- GitHub issues in this repository under the milestones "Version 1", "Learn dbt", "Learn Git", "Learn Snowflake" and "After version 1". One pull request per issue, reviewed and merged by the owner.
- Publishing a GitHub release publishes the site from that release's tag, which must be `vX.Y.Z`, on `main` and in the changelog. Merging to `main` publishes nothing. Pre-releases are ignored. An earlier release can be published again by hand.

## Testing Decisions

Tests check the built site as a reader meets it, served under its real base path, not how it is built. They run on every pull request:

- the site builds with no errors, and no internal link is broken
- in a browser: search returns a result; pages have no sideways scrolling on a phone; light and dark mode both work; automated accessibility checks pass on every page
- content checks: no credentials, no valid NHS numbers, no Snowflake account addresses

Automated accessibility checks find only some problems, so launch includes a manual keyboard and screen reader check. Content checks support the owner's review; they do not replace it.

The practice project, and every dbt exercise answer, run on pull requests that change them. They use DuckDB and made-up data, on Windows, Mac and Linux, and on dbt versions 1 and 2.

## Out of Scope

- Operations runbooks and full technical reference
- Accounts, databases, servers, analytics
- Changes to any other LDS repository

## Open Questions

See [open questions](../open-questions.md).
