!> Day @N@.
module day@DAY@
  use, intrinsic :: iso_fortran_env, only: int64
  use aoc_io, only: string_t
  implicit none
  private

  public :: part1, part2

contains

  function part1(lines) result(answer)
    type(string_t), intent(in) :: lines(:)
    integer(int64) :: answer

    answer = -1_int64 ! TODO
  end function part1

  function part2(lines) result(answer)
    type(string_t), intent(in) :: lines(:)
    integer(int64) :: answer

    answer = -1_int64 ! TODO
  end function part2

end module day@DAY@
