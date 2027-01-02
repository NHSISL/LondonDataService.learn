"""Builds and tests the project for each day of the week: python check_every_day.py"""

import json
import os
import subprocess
import sys
from pathlib import Path

PROJECT = Path(__file__).parent
DAYS = range(1, 6)
PASSED = {"success", "pass", "warn"}


def run_dbt(*arguments):
    # dbt version 2 ignores the project setting that turns off usage statistics.
    environment = {**os.environ, "DBT_SEND_ANONYMOUS_USAGE_STATS": "false"}
    subprocess.run(["dbt", *arguments], cwd=PROJECT, env=environment, check=True)


def check_that_tests_ran():
    """dbt succeeds even when it finds nothing to do, so look for the tests that matter."""
    results = json.loads((PROJECT / "target" / "run_results.json").read_text(encoding="utf-8"))["results"]
    passed = [result["unique_id"] for result in results if result["status"] in PASSED]
    for kind in ("matches_expected", "unit_test."):
        if not any(kind in unique_id for unique_id in passed):
            sys.exit(f"No {kind} tests ran.")


def main():
    run_dbt("seed")
    for day in DAYS:
        print(f"\nDay {day}", flush=True)
        run_dbt("build", "--select", "path:models", "--vars", json.dumps({"practice_day": day}))
        check_that_tests_ran()


if __name__ == "__main__":
    main()
