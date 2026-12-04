module test_day00
  use, intrinsic :: iso_fortran_env, only: int64
  use testdrive, only: new_unittest, unittest_type, error_type, check
  use aoc_io, only: string_t, split_lines
  use day00, only: part1, part2
  implicit none
  private

  public :: collect_day00

  character(*), parameter :: nl = achar(10)
  character(*), parameter :: example = "1000"//nl//"2000"//nl//"3000"//nl

contains

  subroutine collect_day00(testsuite)
    type(unittest_type), allocatable, intent(out) :: testsuite(:)

    testsuite = [ &
                new_unittest("part1-example", test_part1_example), &
                new_unittest("part2-example", test_part2_example) &
                ]
  end subroutine collect_day00

  subroutine test_part1_example(error)
    type(error_type), allocatable, intent(out) :: error
    type(string_t), allocatable :: lines(:)

    call split_lines(example, lines)
    call check(error, part1(lines), 6000_int64)
  end subroutine test_part1_example

  subroutine test_part2_example(error)
    type(error_type), allocatable, intent(out) :: error
    type(string_t), allocatable :: lines(:)

    call split_lines(example, lines)
    call check(error, part2(lines), 3000_int64)
  end subroutine test_part2_example

end module test_day00
