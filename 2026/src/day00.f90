!> A worked example so `fpm test` is green out of the box. Delete it (and
!> app/day00.f90, test/test_day00.f90, examples/day00.txt and its entries in
!> test/main.f90) once you have a real day to work on: `just new 1`.
!>
!> Puzzle: each line is a number. Part 1: their sum. Part 2: the largest.
module day00
  use, intrinsic :: iso_fortran_env, only: int64
  use aoc_io, only: string_t, to_int64
  implicit none
  private

  public :: part1, part2

contains

  function part1(lines) result(answer)
    type(string_t), intent(in) :: lines(:)
    integer(int64) :: answer
    integer :: i

    answer = 0
    do i = 1, size(lines)
      answer = answer + to_int64(lines(i)%s)
    end do
  end function part1

  function part2(lines) result(answer)
    type(string_t), intent(in) :: lines(:)
    integer(int64) :: answer
    integer :: i

    answer = to_int64(lines(1)%s)
    do i = 2, size(lines)
      answer = max(answer, to_int64(lines(i)%s))
    end do
  end function part2

end module day00
