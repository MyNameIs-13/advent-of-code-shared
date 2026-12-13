# Advent of Code {year}

This repo contains my solutions for Advent of Code - https://adventofcode.com/

## Interpreter

- `.venv` is a symlink to the shared venv at `{shared_venv}`.
  Point your editor at `.venv/bin/python`, or activate it with `source .venv/bin/activate`.
- If `.venv` is missing: `ln -s {shared_venv} .venv`
- Install the dependencies (once, into the shared venv): `.venv/bin/python -m pip install -r requirements.txt`
- The aocd token must be set in `~/.config/aocd_token`.

## Updating `shared`

`shared/` is a git submodule pinned to a fixed commit of
[advent-of-code-shared](https://github.com/MyNameIs-13/advent-of-code-shared).
Changes pushed there (fixes, new helpers) only show up here after pulling them in.
Editors like Zed have no UI for this, so run it in a terminal:

```sh
git submodule update --remote shared
git add shared
git commit -m "Update shared"
```

## Creating / running a day

```sh
.venv/bin/python aoc/run_or_create_day.py <day>
```

- If `aoc/days/dayXX.py` does not exist yet, it is created from the template; then it is run.
- With the venv activated, `python aoc/run_or_create_day.py <day>` works too.
- Without a day number, today's date is used (December only).

## The day file

- Only `solve_part_a` and `solve_part_b` need editing; `main()` is boilerplate.
- The `OVERRIDES` dict toggles the run mode; only list what differs from the defaults in `utils.run_day`:
    - `example_data=True`: use the puzzle's example input instead of the real input
    - `submit_solution=False`: don't submit the answers to adventofcode.com
    - `debug=True`: debug logging (also prevents submitting)
  A new file starts with example data and debug logging on; comment those lines out to run and submit for real.
- Part B only runs once part A returns a result.
- The puzzle input is fetched by aocd.
