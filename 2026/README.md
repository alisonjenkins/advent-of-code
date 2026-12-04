# Advent of Code 2026 (Fortran)

One fpm project for the year. Each day is a module in `src/`, a small program in `app/`, and a [test-drive](https://github.com/fortran-lang/test-drive) suite in `test/`.

## Setup

`direnv allow` (or `nix develop`) gives you `gfortran`, `fpm`, `fortls`, `fprettify`, `just`, `hyperfine` and `gdb`.

## Workflow

```sh
just new 3        # scaffold day 3: src/day03.f90, app/day03.f90, test/test_day03.f90, examples/day03.txt
# paste the example input and expected answers into test/test_day03.f90 (red),
# then implement part1/part2 in src/day03.f90 until `just test` is green
just test         # run every suite
just run 3        # run day 3 on input/day03.txt (release build)
just run 3 examples/day03.txt
just fmt          # fprettify
```

`src/day00.f90` is a worked example (and a green baseline); delete it along with its `app/`, `test/` and `examples/` files and its two lines in `test/main.f90` when you start day 1.

`input/` is git-ignored because Advent of Code asks that puzzle inputs are not republished; put the real input at `input/dayNN.txt`. Remove the `input/*` lines from `.gitignore` if you would rather commit them.

`src/aoc_io.f90` has the shared helpers: `read_lines`, `split_lines` (handy for example input in tests) and `to_int64`.
