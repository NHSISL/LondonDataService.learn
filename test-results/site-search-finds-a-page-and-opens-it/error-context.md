# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: site.spec.ts >> search finds a page and opens it
- Location: tests/browser/site.spec.ts:54:1

# Error details

```
Test timeout of 30000ms exceeded.
```

```
Error: locator.click: Test timeout of 30000ms exceeded.
Call log:
  - waiting for getByRole('dialog').getByRole('link', { name: 'Identifiers and pseudonymisation' }).first()

```

# Page snapshot

```yaml
- generic [ref=e1]:
  - link "Skip to content" [ref=e2] [cursor=pointer]:
    - /url: "#_top"
  - generic [ref=e3]:
    - banner [ref=e4]:
      - generic [ref=e5]:
        - link "Learn LDS data engineering" [ref=e7] [cursor=pointer]:
          - /url: /LondonDataService.learn/
        - generic [ref=e10]:
          - button "Search" [ref=e11] [cursor=pointer]:
            - generic [aria-hidden] [ref=e14]: Search
            - generic [ref=e15]:
              - generic [ref=e16]: Ctrl
              - generic [ref=e17]: K
          - dialog "Search" [ref=e18]:
            - search "Search this site" [ref=e23]:
              - textbox "Search" [active] [ref=e24]: pseudonymisation
              - button "Clear" [ref=e25] [cursor=pointer]
              - generic [ref=e27]:
                - paragraph [ref=e28]: No results for pseudonymisation
                - list
        - generic [ref=e29]:
          - link "GitHub" [ref=e31] [cursor=pointer]:
            - /url: https://github.com/NHSISL/LondonDataService.learn
          - generic [ref=e36]:
            - generic [ref=e37]: Select theme
            - combobox "Select theme" [ref=e38] [cursor=pointer]:
              - option "Dark"
              - option "Light"
              - option "Auto" [selected]
    - navigation "Main":
      - list [ref=e42]:
        - listitem [ref=e43]:
          - group [ref=e44]:
            - generic "Start here" [ref=e45] [cursor=pointer]
            - list [ref=e49]:
              - listitem [ref=e50]:
                - link "What LDS does" [ref=e51] [cursor=pointer]:
                  - /url: /LondonDataService.learn/start-here/what-lds-does/
              - listitem [ref=e52]:
                - link "How the team works" [ref=e53] [cursor=pointer]:
                  - /url: /LondonDataService.learn/start-here/how-the-team-works/
              - listitem [ref=e54]:
                - link "Your first week" [ref=e55] [cursor=pointer]:
                  - /url: /LondonDataService.learn/start-here/first-week/
        - listitem [ref=e56]:
          - group [ref=e57]:
            - generic "Understand the platform" [ref=e58] [cursor=pointer]
            - list [ref=e62]:
              - listitem [ref=e63]:
                - link "Journey of a record" [ref=e64] [cursor=pointer]:
                  - /url: /LondonDataService.learn/platform/journey-of-a-record/
              - listitem [ref=e65]:
                - link "What OLIDS is" [ref=e66] [cursor=pointer]:
                  - /url: /LondonDataService.learn/platform/what-is-olids/
              - listitem [ref=e67]:
                - link "What we are building next" [ref=e68] [cursor=pointer]:
                  - /url: /LondonDataService.learn/platform/building-next/
        - listitem [ref=e69]:
          - group [ref=e70]:
            - generic "Understand the data" [ref=e71] [cursor=pointer]
            - list [ref=e75]:
              - listitem [ref=e76]:
                - link "Where data comes from" [ref=e77] [cursor=pointer]:
                  - /url: /LondonDataService.learn/data/sources/
              - listitem [ref=e78]:
                - link "What a row means" [ref=e79] [cursor=pointer]:
                  - /url: /LondonDataService.learn/data/what-a-row-means/
              - listitem [ref=e80]:
                - link "Identifiers and pseudonymisation" [ref=e81] [cursor=pointer]:
                  - /url: /LondonDataService.learn/data/identifiers/
        - listitem [ref=e82]:
          - group [ref=e83]:
            - generic "Get set up" [ref=e84] [cursor=pointer]
            - list [ref=e88]:
              - listitem [ref=e89]:
                - link "Git and GitHub" [ref=e90] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/git-and-github/
              - listitem [ref=e91]:
                - link "dbt" [ref=e92] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/dbt/
              - listitem [ref=e93]:
                - link "Snowflake access" [ref=e94] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/snowflake-access/
              - listitem [ref=e95]:
                - link "Local development" [ref=e96] [cursor=pointer]:
                  - /url: /LondonDataService.learn/set-up/local-development/
        - listitem [ref=e97]:
          - group [ref=e98]:
            - generic "First contribution" [ref=e99] [cursor=pointer]
            - list [ref=e103]:
              - listitem [ref=e104]:
                - link "Your first pull request" [ref=e105] [cursor=pointer]:
                  - /url: /LondonDataService.learn/first-contribution/walkthrough/
        - listitem [ref=e106]:
          - group [ref=e107]:
            - generic "How we build" [ref=e108] [cursor=pointer]
            - list [ref=e112]:
              - listitem [ref=e113]:
                - link "Repository map" [ref=e114] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/repository-map/
              - listitem [ref=e115]:
                - link "Naming" [ref=e116] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/naming/
              - listitem [ref=e117]:
                - link "Testing" [ref=e118] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/testing/
              - listitem [ref=e119]:
                - link "Versioning" [ref=e120] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/versioning/
              - listitem [ref=e121]:
                - link "Review" [ref=e122] [cursor=pointer]:
                  - /url: /LondonDataService.learn/how-we-build/review/
        - listitem [ref=e123]:
          - group [ref=e124]:
            - generic "Glossary and links" [ref=e125] [cursor=pointer]
            - list [ref=e129]:
              - listitem [ref=e130]:
                - link "Glossary" [ref=e131] [cursor=pointer]:
                  - /url: /LondonDataService.learn/reference/glossary/
              - listitem [ref=e132]:
                - link "Links" [ref=e133] [cursor=pointer]:
                  - /url: /LondonDataService.learn/reference/links/
    - main [ref=e137]:
      - heading "Learn LDS data engineering" [level=1] [ref=e140]
      - generic [ref=e142]:
        - generic [ref=e143]:
          - paragraph [ref=e144]: This site helps you get started in London Data Service (LDS) data engineering. You need to know some SQL. You do not need to know dbt, Git, Snowflake or NHS data.
          - paragraph [ref=e145]: The site is still being written. Pages that are not ready say so.
          - generic [ref=e146]:
            - generic [ref=e148]:
              - link "Start here" [ref=e149] [cursor=pointer]:
                - /url: /LondonDataService.learn/start-here/what-lds-does/
              - generic [ref=e150]: What LDS does, how the team works, and your first week.
            - generic [ref=e154]:
              - link "Understand the platform" [ref=e155] [cursor=pointer]:
                - /url: /LondonDataService.learn/platform/journey-of-a-record/
              - generic [ref=e156]: How a record travels from its source to a subscriber.
            - generic [ref=e160]:
              - link "Understand the data" [ref=e161] [cursor=pointer]:
                - /url: /LondonDataService.learn/data/sources/
              - generic [ref=e162]: Where data comes from and what a row means.
            - generic [ref=e166]:
              - link "Get set up" [ref=e167] [cursor=pointer]:
                - /url: /LondonDataService.learn/set-up/git-and-github/
              - generic [ref=e168]: Git, dbt, Snowflake and your own computer.
            - generic [ref=e172]:
              - link "First contribution" [ref=e173] [cursor=pointer]:
                - /url: /LondonDataService.learn/first-contribution/walkthrough/
              - generic [ref=e174]: One change, from a branch to a merged pull request.
            - generic [ref=e178]:
              - link "How we build" [ref=e179] [cursor=pointer]:
                - /url: /LondonDataService.learn/how-we-build/repository-map/
              - generic [ref=e180]: Repositories, naming, testing, versioning and review.
            - generic [ref=e184]:
              - link "Glossary and links" [ref=e185] [cursor=pointer]:
                - /url: /LondonDataService.learn/reference/glossary/
              - generic [ref=e186]: What the words mean and where to read more.
          - paragraph [ref=e189]:
            - text: Looking for table definitions or release notes? They are in the
            - link "LDS documentation" [ref=e190] [cursor=pointer]:
              - /url: https://github.com/NHSISL/LondonDataService.docs
            - text: .
        - link "Edit page" [ref=e193] [cursor=pointer]:
          - /url: https://github.com/NHSISL/LondonDataService.learn/edit/main/src/content/docs/index.mdx
```

# Test source

```ts
  1  | import { existsSync, readFileSync } from 'node:fs';
  2  | import AxeBuilder from '@axe-core/playwright';
  3  | import { expect, test } from '@playwright/test';
  4  | 
  5  | // The build's own list of pages, so a new page is checked without changing this file.
  6  | const sitemap = 'dist/sitemap-0.xml';
  7  | if (!existsSync(sitemap)) throw new Error('No built site found. Run `npm run build` first.');
  8  | const base = '/LondonDataService.learn/';
  9  | const pages = [...readFileSync(sitemap, 'utf8').matchAll(/<loc>([^<]+)<\/loc>/g)].map(
  10 |   (match) => new URL(match[1]!).pathname.slice(base.length) || './',
  11 | );
  12 | pages.push('404.html');
  13 | 
  14 | // Starlight's search button is named "Search" and shows "Search Ctrl K". The extra text is a shortcut
  15 | // hint, also given in aria-keyshortcuts, and saying "Search" to voice control works. Only this rule on
  16 | // this button is ignored.
  17 | const accepted = new Set(['label-content-name-mismatch: button[data-open-modal=""]']);
  18 | 
  19 | const wcag = ['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'wcag22aa'];
  20 | 
  21 | test('the list of pages is not empty', () => {
  22 |   expect(pages.length).toBeGreaterThan(10);
  23 | });
  24 | 
  25 | for (const path of pages) {
  26 |   for (const colorScheme of ['light', 'dark'] as const) {
  27 |     test(`${path} passes accessibility checks in ${colorScheme} mode`, async ({ browser }) => {
  28 |       const context = await browser.newContext({ colorScheme });
  29 |       const page = await context.newPage();
  30 |       await page.goto(path);
  31 |       await expect(page.locator('html')).toHaveAttribute('data-theme', colorScheme);
  32 |       const { violations } = await new AxeBuilder({ page }).withTags(wcag).analyze();
  33 |       const problems = violations
  34 |         .flatMap(({ id, nodes }) => nodes.map((node) => `${id}: ${node.target.join(' ')}`))
  35 |         .filter((problem) => !accepted.has(problem));
  36 |       expect(problems).toEqual([]);
  37 |       await context.close();
  38 |     });
  39 |   }
  40 | 
  41 |   // 320 pixels is the narrowest width WCAG 2.2 AA asks for; 390 is a common phone.
  42 |   test(`${path} does not scroll sideways on a phone`, async ({ page }) => {
  43 |     for (const width of [320, 390]) {
  44 |       await page.setViewportSize({ width, height: 800 });
  45 |       await page.goto(path);
  46 |       const overflow = await page.evaluate(
  47 |         () => document.documentElement.scrollWidth - document.documentElement.clientWidth,
  48 |       );
  49 |       expect(overflow, `at ${width} pixels wide`).toBe(0);
  50 |     }
  51 |   });
  52 | }
  53 | 
  54 | test('search finds a page and opens it', async ({ page }) => {
  55 |   await page.goto('./');
  56 |   await page.getByRole('button', { name: 'Search' }).click();
  57 |   await page.getByRole('dialog').getByRole('textbox').fill('pseudonymisation');
> 58 |   await page.getByRole('dialog').getByRole('link', { name: 'Identifiers and pseudonymisation' }).first().click();
     |                                                                                                          ^ Error: locator.click: Test timeout of 30000ms exceeded.
  59 |   await expect(page.getByRole('heading', { level: 1 })).toHaveText('Identifiers and pseudonymisation');
  60 | });
  61 | 
  62 | test('a reader can switch to dark mode, and the choice is kept', async ({ page }) => {
  63 |   await page.emulateMedia({ colorScheme: 'light' });
  64 |   await page.goto('./');
  65 |   await page.getByRole('combobox', { name: 'Select theme' }).first().selectOption('dark');
  66 |   await expect(page.locator('html')).toHaveAttribute('data-theme', 'dark');
  67 |   await page.goto('reference/glossary/');
  68 |   await expect(page.locator('html')).toHaveAttribute('data-theme', 'dark');
  69 | });
  70 | 
```