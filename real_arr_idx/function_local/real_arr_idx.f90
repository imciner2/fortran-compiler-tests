program real_arr_idx
    implicit none

    integer i, j
    integer, parameter :: N=5
    real idx1, idx2
    real arr(N,N)

    forall (i=1:N, j=1:N) arr(i, j) = 100*i+j

    print *, arr

    idx1 = 1.5
    idx2 = 3.0
    print *, arr( idx1, idx2 )

    idx1 = 2.5
    idx2 = 4.7
    print *, arr( idx1, idx2 )

end program
