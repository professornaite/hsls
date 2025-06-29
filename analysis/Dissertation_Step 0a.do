/*     	/* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */
PROGRAM AUTHOR: Nathan N. Alexander

PROGRAM FUNCTION: Article: Dissertation

DATE PROGRAM CREATED (*DO NOT CHANGE*): 2013 June 16

DATE PROGRAM UPDATED (*TODAY'S DATE*): 2014 April 30

PRECEEDING PROGRAM: None

FOLLOWING PROGRAM: STEP 0b

PROGRAM FUNCTION
(1) PREPARE DATA FILE & CLEAN OBSERVED VARIABLES
(2) RUN BASIC ANALYSES TO MODIFY PROGRAM AS NECESSARY
(3) GENERATE NEW PROGRAM VARS, AS NEEDED (USING STATA 'DROP' AND 'GENERATE' FEATURES)

UPDATES/NOTES
2014 Apr 30- sent to Mark Causipan for collaboration project
2014 Feb 2- udpated code; prep before runnning successive programs
2013 Jan 3- incorporated wave 2 vars
2013 Dec 15- preliminary check of code (wave 2 data available)
2013 Nov 7- updated code to prepare for wave 2 vars
2013 Nov 5- updated code to prepare for wave 2 vars
2013 Nov 4- updated code to prepare for wave 2 vars
2013 Oct 27- updated code to prepare for wave 2 vars

CODING CAPABILITIES
(1) *w1 and *w2 to list all generated wave 1 (w1) and wave 2 (w2) variables.
(2) LOWER CASE NAMES to denote OBSERVED VARIABLES
(3) UPPER CASE NAMES to denote LATENT VARIABLES, if applicable

*/     	/* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */

clear
use "/Users/Nathan/Dropbox/01_Research/0000_Research Resources/Data/Raw/Dissertation_Raw.dta"
log using "/Users/Nathan/Dropbox/01_Research/0000_Research Resources/Data/Analysis/Dissertation_Step 0a", replace


		/* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */
		*********FUNCTION 1: BEGIN DATA CLEANING


/*	CHECKING SAMPLE FOR TOTAL NO. OF BLACK STUDENTS AND CREATING RACE VARIABLE (black)
	STUDENT MUST HAVE IDENTIFIED THEMSELVES AS BLACK IN WAVE 1 AND WAVE 2		*/
drop if x1black==-9
drop if x2black==-9
generate blackw2 =.
replace blackw2 = 1 if (x1black==1 & x2black==1)
replace blackw2 = 0 if ~(x1black==1) | ~(x2black==1) & ~(x1black==-9) & ~(x2black==-9)
drop if blackw2==0 & (x1black==1 | x2black==1)
*GENERATED ANALYTIC SAMPLE OF 3,750 BLACK STUDENTS & 19,103 NON-BLACK STUDENTS


/*	CHECKING SAMPLE FOR TOTAL NO. OF MALE AND FEMALE STUDENTS, CREATING DUMMY GENDER*RACE VARIABLES
	STUDENTS WILL BE TAGGED AS NON BLACK IF BLACK==0; FEMALE=1 MALE=0			*/
drop if x1sex==-9
drop if x2sex==-9
generate femalew2 =.
replace femalew2 = 1 if (x1sex==2 & x2sex==2)
replace femalew2 = 0 if (x1sex==1 & x2sex==1) & ~(x1sex==-9) & ~(x2sex==-9)
drop if (femalew2==1) & (x1sex==1 | x2sex==1)
drop if (femalew2==0) & (x1sex==2 | x2sex==2)
*GENERATED ANALYTIC SAMPLE OF 3,749 BLACK STUDENTS & 19,102 NON-BLACK STUDENTS


/*	GENDER AND RACE DUMMY VARIABLES */
generate blackmalew2 =.
replace blackmalew2 = 1 if (blackw2==1 & female==0)
replace blackmalew2 = 0 if (blackw2==1 & female==1) | (blackw2==0 & (female==1 | female==0))

generate blackfemalew2=.
replace blackfemalew2 = 1 if (blackw2==1 & female==1)
replace blackfemalew2 = 0 if (blackw2==1 & female==0) | (blackw2==0 & (female==1 | female==0))

/*	GENERATING FLAG (var = sample) FOR BLACK YOUTH ENROLLED IN 9TH 11TH GRADE MATH IN PUBLIC SCHOOLS */
tab blackw2 if s1mfall09==1 & s2mspr12==1 & (x2control==1 & x1control==1)
generate sample=.
replace sample = 1 if blackw2==1 & s2mspr12==1 & x2control==1 & x1control==1
replace sample = 0 if ~(blackw2==1 & s1mfall09==1 & s2mspr12==1 & x2control==1 & x1control==1)
*GENERATED ANALYTIC SAMPLE OF 2,106 BLACK PUBLIC SCHOOL STUDENTS ENROLLED IN 11TH GRADE MATH COURSES

/*	GENERATING VARIABLE TO EXAMINE EIGHTH GRADE COURSE ENROLLMENT */
generate course8=.
replace course8 = 1 if s1m8==1 | s1m8==2				/* Math 8 */
replace course8 = 2 if s1m8==3							/* Pre Alg */
replace course8 = 3 if s1m8==4							/* Alg 1 */
replace course8 = 4 if s1m8==5 | s1m8==6 | s1m8==7		/* Adv Math */
tab course8
label variable course8 "8th grade math course"
label define course8 1 "Math 8" 2 "Pre Algebra" 3 "Algebra 1" 4 "Adv Math"
label values course8 course8
tab course8 if sample==1

tabulate course8, gen(course8_)
tab course8_1
tab course8_2
tab course8_3
tab course8_4

*GENERATED ANALYTIC SAMPLE OF 1,843 BLACK PUBLIC SCHOOL STUDENTS ENROLLED IN 11TH GRADE MATH COURSES WHO ALSO HAVE INFORMATION FOR THEIR 8TH GRADE COURSE ENROLLMENT
*Dropped students who were missing and those students enrolled in "other 8th grade math"

/*	GENERATING VARIABLE TO EXAMINE NINTH GRADE COURSE ENROLLMENT */
generate course9=.
replace course9 = 1 if s1revm09==1						/* Remedial Math */
replace course9 = 2 if s1prealgm09==1					/* Pre Alg */
replace course9 = 3 if s1alg1m09==1						/* Alg 1 */
replace course9 = 4 if s1alg2m09==1						/* Alg 2 */
replace course9 = 5 if s1geom09==1 | s1angeom09==1		/* Geometry */
replace course9 = 6 if s1trigm09==1						/* Trigonometry */
replace course9 = 7 if  s1advm09==1						/* Adv Math */
tab course9
label variable course9 "9th grade math course"
label define course9 1 "Remedial Math" 2 "Pre Alg" 3 "Alg 1" 4 "Alg 2" 5 "Geometry" 6 "Trig" 7 "Adv Math"
label values course9 course9
tab course9 if sample==1

tabulate course9, gen(course9_)
tab course9_1
tab course9_2
tab course9_3
tab course9_4
tab course9_5
tab course9_6
tab course9_7


/*	GENERATING VARIABLE TO EXAMINE ELEVENTH GRADE COURSE ENROLLMENT */
generate course11=.
replace course11 = 1 if s2reviewm12==1					/* Remedial Math */
replace course11 = 2 if s2prealgm12==1					/* Pre Alg */
replace course11 = 3 if s2alg1m12==1						/* Alg 1 */
replace course11 = 4 if s2alg2m12==1						/* Alg 2 */
replace course11 = 5 if s2geom12==1 | s2angeom12==1		/* Geometry */
replace course11 = 6 if s2alg3m==1 | s2trigm12==1			/* Trigonometry */
replace course11 = 7 if s2precalc12==1					/* Pre Cal */
replace course11 = 8 if s2apcalc12==1 | s2calc12==1		/* Calculus */
replace course11 = 9 if s2apstat12==1 | s2stat12==1 | s2ibmathstd12==1 | s2ibmathhi12==1	/* Adv Math */
tab course11
label variable course11 "11th grade math course"
label define course11 1 "Remedial Math" 2 "Pre Alg" 3 "Alg 1" 4 "Alg 2" 5 "Geometry" 6 "Trig" 7 "Pre Cal" 8 "Calculus" 9 "Adv Math"
label values course11 course11
tab course11 if sample==1

tabulate course11, gen(course11_)
tab course11_1
tab course11_2
tab course11_3
tab course11_4
tab course11_5
tab course11_6
tab course11_7
tab course11_8
tab course11_9


/*	REVIEWING VARIABLES FOR COURSE ENROLLMENT USING SAMPLE (var = sample) */
tab sample if blackw2==1
tab blackw2 if sample==1 /*these should be identical */

tab course8 if blackw2==1
tab course9 if blackw2==1
tab course11 if blackw2==1

tab course8 if sample==1
tab course9 if sample==1
tab course11 if sample==1 /*these should be identical */

tab sample if ~(course8==.) & ~(course9==.) & ~(course11==.)
*GENERATED A FINAL ANALYTIC SAMPLE OF 1,419 BLACK PUBLIC HIGH SCHOOL STUDENTS WITH ENROLLMENT DATA FOR 8TH, 9TH AND 11TH GRADES

*creating SES variable for regression analyses*
recode x1ses (-8 -7 -6=.), gen(sesx2)

/*	RANDOM REGRESSION */
reg scorew2 i.blackw2 sesx2 

reg scorew2 i.course8 i.course9 i.course11 [w=w2w1stu]
reg scorew2 i.course8 i.course9 i.course11 if sample==1 [w=w2w1stu]
*need to examine standard errors around beginning and end of codings; ranges are too wide.

			/* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */
			*********FUNCTION 2: RUN BASIC ANALYSES TO MODIFY PROGRAM AS NECESSARY



			/* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */ /* */
			*********FUNCTION 3: GENERATE NEW PROGRAM VARS, AS NEEDED (USING STATA 'DROP' AND 'GENERATE' FEATURES)


*********END PROGRAM; save

log close
save "/Users/Nathan/Dropbox/01_Research/0000_Research Resources/Data/Analysis/Dissertation_Step0b.dta", replace




