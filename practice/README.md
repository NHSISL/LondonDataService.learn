# Practice project

A small dbt project for the "Learn dbt" lessons. It brings together records from two vet clinics that use different computer systems.

Everything in it is made up. The [design](../docs/design/practice-project.md) explains the story, and the problems left in the data on purpose.

## Run it

You need Python 3.13. In VS Code, choose **File > Open Folder**, open this `practice` folder, then open a terminal.

On **Windows**, in PowerShell:

```powershell
py -3.13 -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

On **Mac or Linux**:

```sh
python3.13 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

This installs dbt version 2. It is free to use under the [dbt Product Licensing Agreement](https://www.getdbt.com/dbt-product-license-agreement). Downloading it means you agree to those terms.

Then load the data, and build and test the models:

```sh
dbt seed
dbt build --select path:models
```

The first run downloads the DuckDB driver, so you need to be online. The database is a file called `vet_clinics.duckdb`. You can delete it and start again at any time.

If you use a terminal outside VS Code, first set `DBT_SEND_ANONYMOUS_USAGE_STATS` to `false`, so that dbt sends no usage statistics. VS Code does this for you when you open the `practice` folder.

## Move through the week

The data arrives in five deliveries, from Monday (day 1) to Friday (day 5). You see all five unless you choose a day:

```sh
dbt build --select path:models --vars "practice_day: 2"
```

From day 3 there is one warning, because a visit arrives for an animal we were never sent. It is there on purpose.

## Find your way around

| Folder | What it holds |
| --- | --- |
| `seeds/pawtrack`, `seeds/vetbase` | What each clinic sent |
| `seeds/expected` | The right answers for each day |
| `models/sequenced` | Every version of each record, with the latest marked |
| `models/transformed` | Each clinic's data in the same shape |
| `models/combined` | Both clinics together |
| `models/shared` | The finished tables |

## Check your SQL before you run it

```sh
dbt lint
dbt compile --static-analysis strict
```

The first checks that your SQL is laid out consistently. The second finds mistakes such as a misspelt column, without building anything.

## Check every day at once

```sh
python check_every_day.py
```

Every pull request that changes this folder runs this on Windows, Mac and Linux, and checks the SQL too.
