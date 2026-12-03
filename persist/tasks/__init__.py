"""Task families and suite generation."""

from __future__ import annotations

import json
import random
from pathlib import Path

from ..core import Task
from . import api_report, clean_table, csv_to_json

FAMILIES = {m.FAMILY: m for m in (csv_to_json, clean_table, api_report)}


def get_family(name: str):
    return FAMILIES[name]


def generate_suite(n_per_family: int = 50, seed: int = 0, families=None, start: int = 0) -> list[Task]:
    """Deterministically generate base tasks. String seeds are hash-seed independent.

    `start` offsets the task index, which also appears in task ids and file names, so a second
    suite (for example the phase 2 training tasks) cannot be confused with the first.
    """
    tasks = []
    for fam in families or FAMILIES:
        for i in range(start, start + n_per_family):
            tasks.append(FAMILIES[fam].generate(random.Random(f"{seed}-{fam}-{i}"), i))
    return tasks


def content_key(task: Task) -> str:
    """Identity of a task's content, ignoring its id and file names."""
    return json.dumps([task.family, sorted(task.files.values()), task.service_data, task.expected],
                      sort_keys=True, default=str)


def exclude_tasks(tasks: list[Task], others: list[Task]) -> list[Task]:
    """Drops tasks whose id or content also occurs in `others` (train/test separation)."""
    ids, keys = {t.task_id for t in others}, {content_key(t) for t in others}
    return [t for t in tasks if t.task_id not in ids and content_key(t) not in keys]


def save_tasks(tasks: list[Task], path: str | Path) -> None:
    Path(path).parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w") as f:
        for t in tasks:
            f.write(t.to_json() + "\n")


def load_tasks(path: str | Path) -> list[Task]:
    with open(path) as f:
        return [Task.from_dict(json.loads(line)) for line in f if line.strip()]
