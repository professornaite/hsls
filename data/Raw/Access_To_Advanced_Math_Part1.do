


/* OPEN DATA, SET MAX VARIABLES, AND LOG DATA
	
	Data in: 	(1) HSLS 2009 wave 3 student file		
	Data out: 	(1) Access to advanced mathematics.dta 
				(2) HSLS 2009 wave 3 student file */

	set maxvar 7000
use "/Users/Nathan/Dropbox/01_Research/0_Big Data/Raw/hsls_09_student_v3_0.dta", clear
log using "Access_To_Advanced_Math_Part1"


/* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* /

The research questions for this study are as follows:

RQ1.	How do the odds of enrolling in advanced mathematics differ depending 
on students’ academic background and mathematics identity factors?

RQ2.	Are students in schools with higher unmet need and fewer diversifying 
factors (e.g., socioeconomic status) less likely to enroll in advanced 
mathematics than students in schools with lower unmet need and more diversity?

RQ3.	3.	How do students’ perceptions of their schooling experiences 
influence students’ enrollment in advanced mathematics?
*/

*********FUNCTION 1: DATA CLEANING

codebook X3UNIV1 /* Sample member status in BY, F1, U13, and HS transcript rounds */
tab X3UNIV1

*students identifying as black/non-black in both waves/wave 1 and wave 2
tab X1RACE
tab X2RACE
codebook X1RACE
codebook X2RACE
tab X1BLACK X2BLACK
count if X1BLACK==1 & X2BLACK==1
drop if X1RACE==-9
drop if X2RACE==-9
drop if X1BLACK==-9
drop if X2BLACK==-9
generate black=1 if (X1BLACK==1 & X2BLACK==1)
replace black=0 if ~(X1BLACK==1 & X2BLACK==1)
tab black
tab X1BLACK X2BLACK
tab black X2BLACK
label var black "student is black/non-black"
label define black1 1 "black=1" 0 "not black=0"
label values black black1
tab black


*students identifying as male/female in both waves/wave 1 and wave 2
tab X1SEX X2SEX
codebook X1SEX
codebook X2SEX
count if X1SEX==1 & X2SEX==1
count if X1SEX==2 & X2SEX==2
drop if X1SEX==-9
drop if X2SEX==-9
generate female=1 if (X1SEX==2 & X2SEX==2)
replace female=0 if ~(X1SEX==2 & X2SEX==2)
label var female "student is female/male"
label define female1 1 "female=1" 0 "male=0"
label values female female1
tab female



*mathematics identification (wave 1)
S1PERSON1 S1PERSON2 - identity
S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL - self efficacy
S1MUSELIFE S1MUSECLG S1MUSEJOB - utility

*Mathematics identification (wave 2)
S2PERSON1 S2PERSON2 - identity
S2MTESTS S2MTEXTBOOK S2MSKILLS S2MASSEXCL - self efficacy
S2MUSELIFE S2MUSECLG S2MUSEJOB - utility






open (base year math course enrollee analytic weight) - level 1
W1MATHTCH

open (school weight) - level 2
W1SCHOOL





save access_to_advanced_math.dta, replace




