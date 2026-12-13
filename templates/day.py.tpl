#!/usr/bin/env python3
from typing import Any

from shared import utils
from shared.logger import logger

# Run mode overrides; defaults are defined in utils.run_day
OVERRIDES = dict(  # noqa: C408
    example_data=True,
    # submit_solution=False,
    debug=True,
)


def solve_part_a(input_data: str) -> Any:
    # TODO: implement solution for part A
    result = None
    for line in utils.input_data_to_list(input_data):
        logger.debug(line)
    return result


def solve_part_b(input_data: str) -> Any:
    # TODO: implement solution for part B
    result = None
    for line in utils.input_data_to_list(input_data):
        logger.debug(line)
    return result


def main() -> None:
    """
    Solve both parts and submit the solutions for the specified year and day
    This is part of the template and does not need to be changed
    """
    utils.run_day({year}, {day}, solve_part_a, solve_part_b, **OVERRIDES)


if __name__ == '__main__':
    main()
