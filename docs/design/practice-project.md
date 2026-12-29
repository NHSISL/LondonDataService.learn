# Design: the practice project

Status: for review. Issue: [11](https://github.com/NHSISL/LondonDataService.learn/issues/11).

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
dbt build --vars "practice_day: 2"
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
  requirements.txt  exact versions of dbt and DuckDB
  seeds/            the five days of data, and expected results
  models/           one folder for each layer
  macros/           code that differs between DuckDB and Snowflake
  tests/
  exercises/        a starting point and an answer for each lesson
```

## Tools

- **Python 3.13 and dbt Core 1.12**, pinned to exact versions. LDS repositories use Python 3.13 and dbt Core 1.11 or 1.12. dbt version 2 is now what new installations get by default, so the setup steps must ask for our version.
- **DuckDB** for all exercises and all automatic checks.
- **Snowflake** only when a person deploys from VS Code. Each learner uses their own login and their own schema. Automatic checks never connect to Snowflake.

## What has been tried

A rough version with the weights tables ran on DuckDB. Over the five days:

- the correction, deletion and late record gave the right result for each day
- the record delivered twice appeared once
- rebuilding from nothing gave the same result as going day by day
- a unit test ran, and a model made ten million rows

Not tried yet: Snowflake, Windows, and the other tables.

## To decide

1. Is a vet clinic story right for the whole team?
1. Should the layers use LDS's names, as above, or the common dbt names (`staging`, `intermediate`, `marts`)?
1. Should the project stay on dbt version 1, to match LDS repositories?
