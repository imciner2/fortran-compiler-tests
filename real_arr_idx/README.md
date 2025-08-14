Test how a compiler reacts to real variables used in an array index in various circumstances

direct_idx
==========
This tests given a real number directly into an array index expression

Results
-------

* ifort 2021.13.1: Did not detect real variables, truncated the variables to an integer before access
* ifx 2025.2.0: Did not detect real variables, truncated the variables to an integer before access
* gfortran 14.3.1: Displayed warning for each use of a real variable as an array index
* flang (to be 22): Error generated for each use of a real variable as an array index


function_local
==============
This tests using a closest-scope real variable as an array index expression

Results
-------

* ifort 2021.13.1: Did not detect real variables, truncated the variables to an integer before access
* ifx 2025.2.0: Did not detect real variables, truncated the variables to an integer before access
* gfortran 14.3.1: Displayed warning for each use of a real variable as an array index
* flang (to be 22): Error generated for each use of a real variable as an array index


second_module
=============
This tests using a real variable defined in a different module as an array index expression

Results
-------

* ifort 2021.13.1: Did not detect real variables, truncated the variables to an integer before access
* ifx 2025.2.0: Did not detect real variables, truncated the variables to an integer before access
* gfortran 14.3.1: Displayed warning for each use of a real variable as an array index
* flang (to be 22): Error generated for each use of a real variable as an array index
