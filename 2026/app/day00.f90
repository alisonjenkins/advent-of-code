!> Run with: fpm run day00 -- examples/day00.txt
program run_day00
  use, intrinsic :: iso_fortran_env, only: int64
  use aoc_io, only: string_t, read_lines
  use day00, only: part1, part2
  implicit none

  character(:), allocatable :: path
  type(string_t), allocatable :: lines(:)
  integer :: arg_len

  if (command_argument_count() >= 1) then
    call get_command_argument(1, length=arg_len)
    allocate (character(arg_len) :: path)
    call get_command_argument(1, path)
  else
    path = "input/day00.txt"
  end if

  call read_lines(path, lines)

  print "(a,i0)", "Part 1: ", part1(lines)
  print "(a,i0)", "Part 2: ", part2(lines)
end program run_day00
