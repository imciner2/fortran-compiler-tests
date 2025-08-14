#/bin/bash

echo "Original:"
cat slash_end.f90

module load ifort
echo "ifort:"
ifort --version
ifort -fpp -E slash_end.f90

module load compiler
echo "ifx:"
ifx --version
ifx -fpp -E slash_end.f90

echo "gfortran:"
gfortran --version
gfortran -cpp -E slash_end.f90

if [[ -v FLANG ]]; then
    echo "flang (new):"
    $FLANG --version
    $FLANG -cpp -E slash_end.f90
fi
