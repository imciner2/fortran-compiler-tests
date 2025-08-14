program real_arr_idx
    use mod_arr_idx

    implicit none

    integer i, j
    integer, parameter :: N=5
    real arr(N,N)

    forall (i=1:N, j=1:N) arr(i, j) = 100*i+j

    print *, arr
    print *, arr( idx1, idx2 )
    print *, arr( idx3, idx4 )

end program
