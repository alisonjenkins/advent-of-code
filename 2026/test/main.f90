!> Test driver. `just new N` adds the lines marked @suites-use / @suites-list.
program tester
  use, intrinsic :: iso_fortran_env, only: error_unit
  use testdrive, only: run_testsuite, new_testsuite, testsuite_type
  use test_aoc_io, only: collect_aoc_io
  use test_day00, only: collect_day00
  ! @suites-use
  implicit none

  integer :: stat, is
  type(testsuite_type), allocatable :: testsuites(:)
  character(*), parameter :: fmt = '("#", *(1x, a))'

  stat = 0
  allocate (testsuites(0))
  testsuites = [testsuites, new_testsuite("aoc_io", collect_aoc_io)]
  testsuites = [testsuites, new_testsuite("day00", collect_day00)]
  ! @suites-list

  do is = 1, size(testsuites)
    write (error_unit, fmt) "Testing:", testsuites(is)%name
    call run_testsuite(testsuites(is)%collect, error_unit, stat)
  end do

  if (stat > 0) then
    write (error_unit, '(i0, 1x, a)') stat, "test(s) failed!"
    error stop 1
  end if
end program tester
