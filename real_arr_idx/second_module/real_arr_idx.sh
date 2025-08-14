#/bin/bash

module load ifort
echo "ifort:"
ifort --version
ifort -o real_arr_idx.ifort.out mod_arr_idx.f90 real_arr_idx.f90 && ./real_arr_idx.ifort.out

module load compiler
printf "\n\n"
echo "ifx:"
ifx --version
ifx -o real_arr_idx.ifx.out mod_arr_idx.f90 real_arr_idx.f90 && ./real_arr_idx.ifx.out

printf "\n\n"
echo "gfortran:"
gfortran --version
gfortran -o real_arr_idx.gfortran.out mod_arr_idx.f90 real_arr_idx.f90 && ./real_arr_idx.gfortran.out

if [[ -v FLANG ]]; then
    printf "\n\n"
    echo "flang (new):"
    $FLANG --version
    $FLANG -o real_arr_idx.flang.out mod_arr_idx.f90 real_arr_idx.f90 && ./real_arr_idx.flang.out
fi
