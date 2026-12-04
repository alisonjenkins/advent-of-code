module test_aoc_io
  use, intrinsic :: iso_fortran_env, only: int64
  use testdrive, only: new_unittest, unittest_type, error_type, check
  use aoc_io, only: string_t, split_lines, to_int64
  implicit none
  private

  public :: collect_aoc_io

  character(*), parameter :: lf = achar(10), cr = achar(13)

contains

  subroutine collect_aoc_io(testsuite)
    type(unittest_type), allocatable, intent(out) :: testsuite(:)

    testsuite = [ &
                new_unittest("split-trailing-newline", test_split_trailing_newline), &
                new_unittest("split-no-trailing-newline", test_split_no_trailing_newline), &
                new_unittest("split-crlf", test_split_crlf), &
                new_unittest("split-keeps-blank-lines", test_split_blank_lines), &
                new_unittest("split-empty", test_split_empty), &
                new_unittest("to-int64", test_to_int64) &
                ]
  end subroutine collect_aoc_io

  subroutine test_split_trailing_newline(error)
    type(error_type), allocatable, intent(out) :: error
    type(string_t), allocatable :: lines(:)

    call split_lines("ab"//lf//"cd"//lf, lines)
    call check(error, size(lines), 2)
    if (allocated(error)) return
    call check(error, lines(1)%s, "ab")
    if (allocated(error)) return
    call check(error, lines(2)%s, "cd")
  end subroutine test_split_trailing_newline

  subroutine test_split_no_trailing_newline(error)
    type(error_type), allocatable, intent(out) :: error
    type(string_t), allocatable :: lines(:)

    call split_lines("ab"//lf//"cd", lines)
    call check(error, size(lines), 2)
    if (allocated(error)) return
    call check(error, lines(2)%s, "cd")
  end subroutine test_split_no_trailing_newline

  subroutine test_split_crlf(error)
    type(error_type), allocatable, intent(out) :: error
    type(string_t), allocatable :: lines(:)

    call split_lines("ab"//cr//lf//"cd"//cr//lf, lines)
    call check(error, size(lines), 2)
    if (allocated(error)) return
    call check(error, lines(1)%s, "ab")
    if (allocated(error)) return
    call check(error, lines(2)%s, "cd")
  end subroutine test_split_crlf

  subroutine test_split_blank_lines(error)
    type(error_type), allocatable, intent(out) :: error
    type(string_t), allocatable :: lines(:)

    call split_lines("ab"//lf//lf//"cd"//lf, lines)
    call check(error, size(lines), 3)
    if (allocated(error)) return
    call check(error, len(lines(2)%s), 0)
  end subroutine test_split_blank_lines

  subroutine test_split_empty(error)
    type(error_type), allocatable, intent(out) :: error
    type(string_t), allocatable :: lines(:)

    call split_lines("", lines)
    call check(error, size(lines), 0)
  end subroutine test_split_empty

  subroutine test_to_int64(error)
    type(error_type), allocatable, intent(out) :: error

    call check(error, to_int64("42"), 42_int64)
    if (allocated(error)) return
    call check(error, to_int64("  -7 "), -7_int64)
    if (allocated(error)) return
    call check(error, to_int64("9000000000"), 9000000000_int64)
  end subroutine test_to_int64

end module test_aoc_io
