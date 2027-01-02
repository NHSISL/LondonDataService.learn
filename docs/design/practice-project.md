# Design: the practice project

Status: agreed. Issue: [11](https://github.com/NHSISL/LondonDataService.learn/issues/11).

## What it is for

A small dbt project that every "Learn dbt" lesson uses. It follows the same path as a record in LDS, but with animals instead of people, so nobody can mistake it for real data.

It runs on the learner's own computer with DuckDB, a database that is a single file. Later it also runs on the Snowflake practice account.

## The story

Two vet clinics use different computer systems. We bring their records together so that someone can ask one question of both, such as "what does each animal weigh now?"

| | Pawprint Vets | Riverside Vets |
| --- | --- | --- |
| System | PawTrack | VetBase |
| What arrives each day | Only new and changed records | The full list, every time |
| How a deletion shows | The record is sent again, marked as deleted | The record is missing from the list |
| Weights | Kilograms | Grams |
| Dates | `2026-03-02` | `02/03/2026` |
| Species | Words, such as `cat` | Numbers, such as `2` |

All clinics, systems and records are invented. There are no owners in the data, so there are no people in it at all.

## The tables

Each clinic sends three, with its own table and column names:

- **Animals:** species, month and year of birth, and whether it is a test record
- **Visits:** when, why, and whether the animal attended
- **Weights:** which animal, how much, and when

One small reference file turns each system's species codes into the same words.

## Five days of data

The files hold five daily deliveries, Monday to Friday. A setting called `practice_day` says how many have arrived:

```sh
dbt build --select path:models --vars "practice_day: 2"
```

Learners move through the week and watch the tables change. This teaches incremental models without needing anything to deliver files.

## Problems left in on purpose

| Problem | Example | Used to teach |
| --- | --- | --- |
| A correction | A cat's weight is typed as 27 kg, then corrected to 7.2 kg | Latest version, history |
| A deletion | A weight recorded for the wrong animal is removed | Incremental models |
| A late record | A weight taken on Monday arrives on Wednesday | Incremental models |
| The same record twice | One weight is delivered twice on Friday | Data tests |
| A record with no match | A visit for an animal that was never sent | Relationship tests |
| An unknown code | A species number missing from the reference file | Finding problems |
| A join that repeats rows | One animal has several visits and several weights | What one row means |
| Test records | An animal called "Test Test" | Filtering rules |

## The layers

| Layer | What it does | Like LDS's |
| --- | --- | --- |
| `raw` | Holds the data as each clinic sent it | Loaded |
| `sequenced` | Marks the latest version of each record, and tidies types | Sequenced |
| `transformed` | Puts each clinic's data into the same shape | Transformed |
| `combined` | Joins the clinics together and adds reference data | Combined and enriched |
| `shared` | Holds the tables that other people use | Shared |

The `raw` data is loaded with `dbt seed`, which works in the same way on DuckDB and Snowflake.

## Exercises

Each exercise has a **starting point** and an **answer**, kept in folders named after the lesson. The checks copy the project, add each answer, and run it. An answer that stops working fails the pull request.

The **final task** adds a third clinic. Its system sends nested JSON, and lists deletions in a separate file, so nothing learners have already built can simply be copied.

For the lesson on speed, a model makes millions of rows on the learner's computer, so nothing large is stored in the repository. DuckDB made ten million simple rows in about three seconds, so the lesson also needs heavier work, such as large joins, to have something slow to fix.

## Where it lives

```text
practice/
  dbt_project.yml   settings
  profiles.yml      DuckDB connection, with nothing secret in it
  requirements.txt  the exact version of dbt
  seeds/            the five days of data, and expected results
  models/           one folder for each layer
  macros/           code that differs between DuckDB and Snowflake
  tests/
  exercises/        a starting point and an answer for each lesson
```

## Tools

- **Python 3.13 and dbt version 2**, in the full `dbt` edition, pinned to an exact version. It is free, but has its own licence. The automatic checks also run dbt Core 1.12, because LDS repositories use version 1.
- **DuckDB** for all exercises and all automatic checks.
- **Snowflake** only when a person deploys from VS Code. Each learner uses their own login and their own schema. Automatic checks never connect to Snowflake.

## Decisions

1. The vet clinic story is right for the whole team.
1. The layers use LDS's names. Lessons also explain the common dbt names (`staging`, `intermediate`, `marts`).
1. Lessons use dbt version 2, and the project also works on version 1.

## Good to know

- Run `dbt seed` first, then `dbt build --select path:models`. A plain `dbt build` can read the raw tables before they are loaded, because dbt does not know that a source comes from a seed.
- Do not use `--exclude resource_type:seed` instead. It also leaves out every test that compares a table with its expected results.
- dbt version 2 ignores `send_anonymous_usage_stats` in `dbt_project.yml`. Only the `DBT_SEND_ANONYMOUS_USAGE_STATS` environment variable turns usage statistics off.
- dbt version 2 downloads its DuckDB driver the first time it runs. After that, it works without the internet.
- The full edition adds a linter (`dbt lint`) and checks for wrong columns and types before anything runs (`dbt compile --static-analysis strict`). `dbt-oss` has neither.
