program real_arr_idx
    implicit none

    integer i, j
    integer, parameter :: N=5
    real idx
    real arr(N,N)

    forall (i=1:N, j=1:N) arr(i, j) = 100*i+j

    print *, arr

    print *, arr( 1.5, 1 )
    print *, arr( 2.7, 4.9)

end program
