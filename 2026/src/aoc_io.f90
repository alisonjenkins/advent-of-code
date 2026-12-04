!> Input helpers shared by every day.
module aoc_io
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none
  private

  public :: string_t, read_lines, split_lines, to_int64

  !> A variable-length string, so that lines can live in an array.
  type :: string_t
    character(:), allocatable :: s
  end type string_t

contains

  !> Read a text file into an array of lines.
  subroutine read_lines(path, lines)
    character(*), intent(in) :: path
    type(string_t), allocatable, intent(out) :: lines(:)

    character(:), allocatable :: content
    integer :: unit, ios
    integer(int64) :: n

    open (newunit=unit, file=path, access="stream", form="unformatted", &
          status="old", action="read", iostat=ios)
    if (ios /= 0) error stop "aoc_io: cannot open "//path

    inquire (unit=unit, size=n)
    allocate (character(len=n) :: content)
    if (n > 0) read (unit) content
    close (unit)

    call split_lines(content, lines)
  end subroutine read_lines

  !> Split text into lines. Handles LF and CRLF, and a missing or present
  !> trailing newline (neither produces an extra empty line).
  subroutine split_lines(text, lines)
    character(*), intent(in) :: text
    type(string_t), allocatable, intent(out) :: lines(:)

    character(*), parameter :: lf = achar(10), cr = achar(13)
    integer :: n, i, start, k, last

    n = len(text)
    k = 0
    start = 1
    do i = 1, n
      if (text(i:i) == lf) then
        k = k + 1
        start = i + 1
      end if
    end do
    if (start <= n) k = k + 1  ! final line with no newline

    allocate (lines(k))

    k = 0
    start = 1
    do i = 1, n
      if (text(i:i) == lf) then
        k = k + 1
        last = i - 1
        if (last >= start) then
          if (text(last:last) == cr) last = last - 1
        end if
        lines(k)%s = text(start:last)
        start = i + 1
      end if
    end do
    if (start <= n) then
      k = k + 1
      last = n
      if (text(last:last) == cr) last = last - 1
      lines(k)%s = text(start:last)
    end if
  end subroutine split_lines

  !> Parse a (possibly padded) integer, stopping the program on bad input.
  function to_int64(text) result(value)
    character(*), intent(in) :: text
    integer(int64) :: value
    integer :: ios

    read (text, *, iostat=ios) value
    if (ios /= 0) error stop "aoc_io: not an integer: '"//text//"'"
  end function to_int64

end module aoc_io
