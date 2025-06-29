/*

CREATED: 		September 24, 2016

MODIFIED: 		September 25, 2016

PROGRAM FUNCTION:
1. This program is designed to identify black male mathematics teachers in the restricted-use version of HSLS.
2. This program is designed to provide descriptive analyses on a nationally representative sample of black male mathematics teachers in the U.S.
3. This program is designed to conduct preliminary elementary multi-level analyses.

ARCHIVE:

Work Laptop
use "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Raw/hsls_2009_small_file.dta"
log using "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Programs/01_DissertationData_Step1", text replace

Personal Laptop
use "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Raw\hsls_2009_small_file_01.dta"
log using "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Programs\01_DissertationData_Step1", text replace

*/


*PART I****DUMMY VARIABLES

*	Race x Sex

	*Creating dummy variable for Black Male Math Teachers (bmmt)
	generate bmmt=1 if x1tmrace==3 & m1sex==1
	replace bmmt=0 if ~(x1tmrace==3 & m1sex==1)
	sum bmmt, detail

	*Creating dummy variable for Black Female Math Teachers (bfmt)
	generate bfmt=1 if x1tmrace==2 & m1sex==2
	replace bfmt=1 if ~(x1tmrace==2 & m1sex==2)
	sum bfmt, detail

	*Creating dummy variable for White Female Math Teachrs (wfmt)
	generate wfmt=1 if x1tmrace==8 & m1sex==2
	replace wfmt=0 if ~(x1tmrace==8 & m1sex==2)
	sum wfmt, detail

	*Creating dummy variable for White Male Math Teachers (wmmt)
	generate wmmt=1 if x1tmrace==8 & m1sex==1
	replace wmmt=0 if ~(x1tmrace==8 & m1sex==1)
	sum wmmt, detail

	*Creating dummy variable for Latino Female Math Teachers (lfmt)
	generate lfmt=1 if (x1tmrace==4 or x1tmrace==5) & m1sex==2
	replace lfmt=0 if ~((x1tmrace==4 or x1tmrace==5) & m1sex==2)
	sum lfmt, detail

	*Creating dummy variable for Latino Male Math Teachers (lfmt)
	generate lmmt=1 if (x1tmrace==4 or x1tmrace==5) & m1sex==1
	replace lmmt=0 if ~((x1tmrace==4 or x1tmrace==5) & m1sex==1)
	sum lmmt, detail
	
	*Creating dummy variable for Asian Female Math Teachers (afmt)
	generate afmt=1 if (x1tmrace==4 or x1tmrace==5) & m1sex==2
	replace afmt=0 if ~((x1tmrace==4 or x1tmrace==5) & m1sex==2)
	sum afmt, detail

	*Creating dummy variable for Asian Male Math Teachers (ammt)
	generate ammt=1 if (x1tmrace==4 or x1tmrace==5) & m1sex==1
	replace ammt=0 if ~((x1tmrace==4 or x1tmrace==5) & m1sex==1)
	sum ammt, detail
	
*	Teacher Credential (0 = no, 1 = yes)
*	Certification Pathway (0 = non traditional, 1 = traditional)

	

*PART II*****DESCRIPTOR VARIABLES

*	Years Teaching
* 	Years Teaching Mathematics
*	Certification Type (x1tmcert)


*PART III*****FACTOR VARIABLES





*PART IV*****COMPOSITIVE FACTORS

* 	Math Teachers' Self-efficacy
* 	Perception of Math Teachers' Expectations
* 	Perceptions of Principal Support
* 	Perceptions of Collective Responsibility


*PART V*****DESCRIPTIVE ANALYSES




*PART VI*****INFERENTIAL STATISTISX



