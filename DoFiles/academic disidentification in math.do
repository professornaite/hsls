/*

race, sex, and academic disidentificaiton in mathematics

for HSLS: https://nces.ed.gov/pubs2015/2015037rev.pdf

file created: february 27, 2017
file updated: march 20, 2017

analytic notes located in text and at bottom of page 

*/
	clear
	set maxvar 10000
	use "/Users/Nathan/Dropbox/01_Research/0_Data/Raw/hsls_09_student_v3_0.dta"
	log using "/Users/Nathan/Dropbox/01_Research/0_Data/Log Files/academic disidentification in math", replace

// I. CURRENT STUDY - CONSTRUCTIVE REPLICATION (Lykken, 1968) 

// A. program assumptions/functions:

* NOTES: 
* X - composite variables
* S - student variables
* M - math teacher
* W - weights
* T - transcript

// original sample: AA, Hispanic, White; no significant sample for other races
// new sample: AA, White; no "constructive" need for other races

	** keeping only students who identifed as black, white, latinx, asian, native in both waves (W1 & W2)
	codebook X1RACE X2RACE
	
	generate black=1 if X1RACE==3 & X2RACE==3
	generate white=1 if X1RACE==8 & X2RACE==8
	generate latinx=1 if X1RACE==5 & X2RACE==5
	generate asian=1 if X1RACE==2 & X2RACE==2
	generate native=1 if X1RACE==1 & X2RACE==1
	
	replace black=0 if ~(X1RACE==3 & X2RACE==3)
	replace white=0 if ~(X1RACE==8 & X2RACE==8)
	replace latinx=0 if ~(X1RACE==5 & X2RACE==5)	
	replace asian=0 if ~(X1RACE==2 & X2RACE==2)
	replace native=0 if ~(X1RACE==1 & X2RACE==1)
	
		label var black "student is black"
		label define black1 1 "black" 0 "non-black"
		label values black black1
	
		label var white "student is white"
		label define white1 1 "white" 0 "non-white"
		label values white white1
		
		label var latinx "student is latinx"
		label define latinx1 1 "latinx" 0 "non-latinx"
		label values latinx latinx1
		
		label var asian "student is asian"
		label define asian1 1 "asian" 0 "non-asian"
		label value asian asian1
		
		label var native "student is native american"
		label define native1 1 "native" 0 "non-native"
		label value native native1
	
	sum black white asian latinx native
		mean(black)
		mean(white)
		mean(asian)
		mean(latinx)
		mean(native)
	
	codebook X1SEX X2SEX
	generate female=1 if X1SEX==2 & X2SEX==2
	replace female=0 if X1SEX==1 & X2SEX==1
	label var female "student is female" 
	label define female1 1 "female" 0 "male"
	label values female female1
	tab female

// original time: 3 waves (base year 8th, first follow up 10th, second follow up 12th)
// new time: 4 waves (base year- 8th/2008, base year- 9th/2009, first follow up- 11th/2011, update file- transcripts/grade12/2013)

	* date format is YYYYMM
	tab X1SQDATE
	tab X2SQDATE
	tab X3SQDATE
	gen year1 = substr(X1SQDATE,1,4)
	gen year2 = substr(X2SQDATE,1,4)
	gen year3 = substr(X3SQDATE,1,4)
	*destring and clean datevar (yearN)
	destring year1 year2 year3, replace
	tab year1
	recode year1 (-8=.) (2010=2009)
	label var year1 "Year 2009"
	tab year2
	recode year2 (-9 -8=.)
	label var year2 "Year 2012"
	tab year3
	recode year3 (-9 -8=.)
	label var year3 "Year 2013"
	*format datevar (yearN)
	format year1 %ty
	format year2 %ty
	format year3 %ty
	// see: http://dss.princeton.edu/training/TS101.pdf#page=2 for time var stuff

	// only particpants with data at all three time points included
	// new sample: only participants with data at all three time points included

	*dropping students missing year of questionnarie
	drop if year1==. | year2==. | year3==.

	generate year2008 = year1
	generate year2009 = year1
	generate year2012 = year2
	generate year2013 = year3
	
// weights serve to allow a particular case to reprsent other non-sampled
// cases within sampling stratum, creating a representative sample of US students
// new weights: TBD

	sum W1STUDENT W2W1STU W3STUDENT
	// w1 student analytic weight
		// w2 student analytic weight
			// w3 student analytic weight
	
// scale case weights so as to sum to the current sample size (Osborne, p. 730)
// new case weights: TBD

// alpha level of p < .001 for general sig; post hoc contrasts p < .01;
//non significance is the hypothezied outcome; no changes made to alpha levels
// new alpha levels: .05 or higher


// B. variables:

/* - GPA: four self report items, each student asked to rate grades 1 (mostly D's) 
to 8 (mostly A's); alpha = .76 for 8th; .80 for 10th; .82 for 12th (transcripts)
(standardizing composites z to equalize variance across different waves of data) */
		
	*student GPA in mathematics, science, english, social studies
	codebook X3TGPAMAT X3TGPASCI X3TGPAENG X3TGPASOCST
	
	recode X3TGPAMAT (-9 -8 -7 -1=.), generate (mathgpa2013)
	label var mathgpa2013 "Student math gpa in 2013/w3"

	recode X3TGPASCI (-9 -8 -7 -1=.), generate (scigpa2013)
	label var scigpa2013 "Student science gpa in 2013/w3"
	
	recode X3TGPAENG (-9 -8 -7 -1=.), generate (enggpa2013)
	label var enggpa2013 "Student english gpa in 2013/w3"
	
	recode X3TGPASOCST (-9 -8 -7 -1=.), generate (socgpa2013)
	label var socgpa2013 "Student social studies gpa in 2013/w3"

	*student 8th grade math grade, 9th grade GPA, 11th grade GPA, overall GPA
	codebook S1M8GRADE X3TGPA9TH X3TGPA11TH X3TGPATOT
	recode S1M8GRADE (-9/-1=.), gen(gpa8)
	recode X3TGPA9TH (-9/-1=.), gen(gpa9)
	recode X3TGPA11TH (-9/-1=.), gen(gpa11)
	recode X3TGPATOT (-9/-1=.), gen(gpa12)
	
	*gpa
	codebook X3TGPAMAT X3TGPAACAD X3TGPATOT X3TAGPAWGT
	sum X3TGPAMAT, detail
	sum X3TGPAACAD, detail
	sum X3TGPATOT, detail
	sum X3TAGPAWGT, detail
	recode X3TGPAMAT X3TGPAACAD X3TGPATOT X3TAGPAWGT (-9/-1=.)
	
	gen gpa_math = X3TGPAMAT
	gen gpa_academic = X3TGPAACAD 
	gen gpa_overall = X3TGPATOT 
	gen gpa_weighted = X3TAGPAWGT 

	codebook X3TAGPA09 X3TAGPA10 X3TAGPA11 X3TAGPA12
	sum X3TAGPA09, detail
	sum X3TAGPA10, detail
	sum X3TAGPA11, detail
	sum X3TAGPA12, detail
	recode X3TAGPA09 X3TAGPA10 X3TAGPA11 X3TAGPA12 (-9/-1=.)
	
	gen gpa_9 = X3TAGPA09 
	gen gpa_10 = X3TAGPA10 
	gen gpa_11 = X3TAGPA11 
	gen gpa_12 = X3TAGPA12
	
	*most advanced math course taken in 8th grade
	codebook S1M8
	
	// gpa8 is significant; gpa_math is significant (2nd highest t value); gpa_academic is significant; gpa_weighted is significant (highest t value)
	
	
/* - academic achievement score (irt scores used)
correlations between GPA and achievement score ranged from .32 to .51 */

	*use mulitple achievement scores for different measures
	codebook X1TXMTH X2TXMTH
	sum X1TXMTH, detail
	sum X2TXMTH, detail
	
	codebook X1TXMSCR X2TXMSCR X2X1TXMSCR /* irt estimate */
	sum X1TXMSCR, detail
	sum X2TXMSCR, detail
	sum X2X1TXMSCR, detail
	recode X1TXMSCR X2TXMSCR (-9 -8=.)
	
	gen wave1_score = X1TXMSCR
	gen wave2_score = X2TXMSCR

	// analysis of gpa and math achievement score
	pwcorr gpa_9 gpa_11 wave1_score wave2_score if black==1 & female==1, sig obs
	pwcorr gpa_9 gpa_11 wave1_score wave2_score if black==1 & female==0, sig obs
	pwcorr gpa_9 gpa_11 wave1_score wave2_score if white==1 & female==1, sig obs
	pwcorr gpa_9 gpa_11 wave1_score wave2_score if white==1 & female==0, sig obs


/*	
- global self-esteem (7 items, rosenbert self-view inventory, 1965)
"i take a positive attitude toward myself"
"i feel that I am a person of worth, at least on equal basis with others"
"i am able to do things as well as most people"
"on the whole, I am satisfied with myself"
"at times I feel I am no good at all"
"i feel that i do not have much to be proud of"
"i certainly feel useless at times"
scaled from 1 (strongly disagree) to 4 (strongly agree)
high number = high self esteem; internal reliability ranged .78 to .82 (t1-t3)*/

	sum X1MTHEFF X2MTHEFF
	recode X1MTHEFF X2MTHEFF (-9/-1=.)
	gen wave1_eff = X1MTHEFF
	gen wave2_eff = X2MTHEFF
	
	sum S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL S2MTESTS S2MTEXTBOOK S2MSKILLS S2MASSEXCL
	recode S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL S2MTESTS S2MTEXTBOOK S2MSKILLS S2MASSEXCL (-9/-1=.)
	
	factor S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL
		factor S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL [w=W1STUDENT]
	factor S2MTESTS S2MTEXTBOOK S2MSKILLS S2MASSEXCL
		factor S2MTESTS S2MTEXTBOOK S2MSKILLS S2MASSEXCL [w=W2W1STU]
	
	sum X1MTHID X2MTHID
	recode X1MTHID X2MTHID (-9/-1=.)
	gen wave1_mid = X1MTHID
	gen wave2_mid = X2MTHID
	
	sum S1MPERSON1 S2MPERSON1 S1MPERSON2 S2MPERSON2
	recode S1MPERSON1 S2MPERSON1 S1MPERSON2 S2MPERSON2 (-9/-1=.)
	
	factor S1MPERSON1 S1MPERSON2 [w=W1STUDENT]
		factor S1MPERSON1 S1MPERSON2
	factor S2MPERSON1 S2MPERSON2 [w=W2W1STU]
		factor S2MPERSON1 S2MPERSON2
	
	factor S1MPERSON1 S1MPERSON2 S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL
		factor S1MPERSON1 S1MPERSON2 S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL [w=W1STUDENT]
	factor S2MPERSON1 S2MPERSON2 S2MTESTS S2MTEXTBOOK S2MSKILLS S2MASSEXCL
		factor S2MPERSON1 S2MPERSON2 S2MTESTS S2MTEXTBOOK S2MSKILLS S2MASSEXCL [w=W2W1STU]

		
		pwcorr wave1* wave2* gpa* if black==1 & female==1, sig obs
		pwcorr wave1* wave2* gpa* if black==1 & female==0, sig obs
		pwcorr wave1* wave2* gpa* if white==1 & female==1, sig obs
		pwcorr wave1* wave2* gpa* if white==1 & female==0, sig obs
	

	
/*
// 	IMPORTANT: re-shape data with new variables (see http://geocenter.github.io/StataTraining/part2/)
	reshape long year@ [vars@], i(STU_ID) j(year)
	
C. analyses:

- steele's (1992) hypothesis of academic disidentification
although AA's perform more poorly than white,
their self esteem is not lower than whites (attitude-achievement paradox)
- how did hispanic students' academic performance and self-esteem compared

- univariate repeated measures analyses of covariance (ANCOVAs) were performed
on grades, achievements, scores, and self-essteem
with time as a within-subjects factor, 
and race and sex as between subject factors,
covarying base-year SES in all analyses

- all analyses followed by post hoc within subjects t tests 
to examine changes across tiem for significance


log close
save "/Users/Nathan/Dropbox/01_Research/0_Data/Raw/HSLS_wave3_newvars.dta", replace
*/


/* 
A. program assumptions/functions:

1) constructive replication (Lykken, 1968; test the targeted construct) 
of academic disidentification paper (Osborne, 1997)

2) original sample: AA, Hispanic, White; no significant sample for other races

3) original time: 3 waves (base year 8th, first follow up 10th, second follow up 12th)

4) weights serve to allow a particular case to reprsent other non-sampled
cases within sampling stratum, creating a representative sample of US students

5) scale case weights so as to sum to the current sample size (Osborne, p. 730)

6) alpha level of p < .001 for general sig; post hoc contrasts p < .01;
non significance is the hypothezied outcome; no changes made to alpha levels

7) only particpants with data at all three time points included

B. variables:

- GPA: four self report items, each student asked to rate grades 1 (mostly D's) 
to 8 (mostly A's); alpha = .76 for 8th; .80 for 10th; .82 for 12th (transcripts)
(standardizing composites z to equalize variance across different waves of data)

- academic achievement score (irt scores used)
correlations between GPA and achievement score ranged from .32 to .51

- global self-esteem (7 items, rosenbert self-view inventory, 1965)
"i take a positive attitude toward myself"
"i feel that I am a person of worth, at least on equal basis with others"
"i am able to do things as well as most people"
"on the whole, I am satisfied with myself"
"at times I feel I am no good at all"
"i feel that i do not have much to be proud of"
"i certainly feel useless at times"
scaled from 1 (strongly disagree) to 4 (strongly agree)
high number = high self esteem; internal reliability ranged .78 to .82 (t1-t3)

C. analyses:

- steele's (1992) hypothesis of academic disidentification
although AA's perform more poorly than white,
their self esteem is not lower than whites (attitude-achievement paradox)
- how did hispanic students' academic performance and self-esteem compared

- univariate repeated measures analyses of covariance (ANCOVAs) were performed
on grades, achievements, scores, and self-essteem
with time as a within-subjects factor, 
and race and sex as between subject factors,
covarying base-year SES in all analyses9

- all analyses followed by post hoc within subjects t tests 
to examine changes across tiem for significance

*/
