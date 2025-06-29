/*

PROGRAM AUTHOR: Nathan N. Alexander

PROGRAM RESEARCH FUNCTION: Article: Dissertation

DATE PROGRAM CREATED (*DO NOT CHANGE*): 2013 October 27
DATE PROGRAM UPDATED (*TODAY'S DATE*): 2014 April 30

PRECEEDING PROGRAM: 0a
NEXT PROGRAM: STEP 1

PROGRAM FUNCTION
(1) IDENTIFY FACTOR VARIABLES
(2) CREATE FACTOR VARIABLES
(3) RUN SAMPLE POSTESTIMATION COMMANDS AND CONFIRM ACCURACY OF FACTORS

UPDATES/NOTES
-2014 Apr 30- sent to Mark Causipan for collaboration project
-2014 Feb 2- udpated code; prep before runnning successive programs
-2013 Jan 3- incorporated wave 2 vars
-2013 Dec 16- preliminary check of code (wave 2 data available)
-2013 Nov 7- updated code to prepare for wave 2 vars
-2013 Nov 6- updated code to prepare for wave 2 vars
-2013 Nov 5- updated code to prepare for wave 2 vars

CODING CAPABILITIES
____________________________

1) *w1 and *w2 to list all generated wave 1 (w1) and wave 2 (w2) variables.
2) LOWER CASE NAMES to denote OBSERVED VARIABLES
3) UPPER CASE NAMES to denote LATENT VARIABLES, if applicable

*/

clear
use "/Users/Nathan/Dropbox/01_Research/0000_Research Resources/Data/Analysis/Dissertation_Step0b.dta"
log using "/Users/Nathan/Dropbox/01_Research/0000_Research Resources/Data/Analysis/Dissertation_Step 0b", replace

*************FUNCTION 1: IDENTIFY FACTOR VARIABLES

/* IDENTIFYING AND CLEANING ALL FACTOR VARIABLES TO PERFORM PRE-FACTOR ANALYSES */ 

*Complex Survey Data
*svyset psu [pw = w2w1stu]

*MATH IDENTITY

*math identity - self views
tab s1mperson1 s2mperson1
codebook s1mperson1
codebook s2mperson1
recode s1mperson1 (-9 -8 -7=.), gen(mathid11)
recode s2mperson1 (-9 -8 -7=.), gen(mathid21)
label variable mathid11 "I am a math person w1"
label variable mathid21 "I am a math person w2"


*math identity - others' views
tab s1mperson2 s2mperson2
codebook s1mperson2
codebook s2mperson2
recode s1mperson2 (-9 -8 -7=.), gen(mathid12)
recode s2mperson2 (-9 -8 -7=.), gen(mathid22)
label variable mathid12 "Others see me as math person w1"
label variable mathid22 "Others see me as math person w2"

*math identity - engagemnent
tab s1menjoying s2menjoying
codebook s1menjoying
codebook s2menjoying
recode s1menjoying (-9 -8 -7=.), gen(mathid13)
recode s2menjoying (-9 -8 -7=.), gen(mathid23)
label variable mathid13 "I enjoy math class w1"
label variable mathid23 "I enjoy math class w2"

*math identity - use of math
tab s1mwaste s2mwaste
codebook s1mwaste
codebook s2mwaste
recode s1mwaste (-9 -8 -7=.) (1=4) (2=3) (3=2) (4=1), gen(mathid14)
recode s2mwaste (-9 -8 -7=.) (1=4) (2=3) (3=2) (4=1), gen(mathid24)
label variable mathid14 "I think math is a waste w1"
label variable mathid24 "I think math is a waste w2"

*math identity - motivational component
tab s1mboring s2mboring
codebook s1mboring s2mboring
recode s1mboring (-9 -8 -7=.) (1=4) (2=3) (3=2) (4=1), gen(mathid15)
recode s1mboring (-9 -8 -7=.) (1=4) (2=3) (3=2) (4=1), gen(mathid25)
label variable mathid15 "I think math is boring w1"
label variable mathid25 "I think math is boring w2"

pwcorr mathid*
pwcorr mathid* if sample==1, sig obs
sum mathid*
factor mathid1*
factor mathid2*



*Public Vs. Private School
recode x2control (-9 -8 -7 -6=.) (1=1) (2=0), gen(public)




*MATH SELF-EFFICACY

*math self-efficacy - excellent job on math tests
tab s1mtests s2mtests
codebook s1mtests s2mtests
recode s1mtests (-9 -8 -7=.), gen(mathse11)
recode s2mtests (-9 -8 -7=.), gen(mathse21)
label variable mathse11 "I can do excellent on math tests w1"
label variable mathse21 "I can do excellent on math tests w2"

*math self-efficacy - understanding textbook
tab s1mtextbook s2mtextbook
codebook s1mtextbook s2mtextbook
recode s1mtextbook (-9 -8 -7=.), gen(mathse12)
recode s2mtextbook (-9 -8 -7=.), gen(mathse22)
label variable mathse12 "I can understand textbook w1"
label variable mathse22 "I can understand textbook w2"

*math self-efficacy - master skills in math course
tab s1mskills s2mskills
codebook s1mskills s2mskills
recode s1mskills (-9 -8 -7=.), gen(mathse13)
recode s2mskills (-9 -8 -7=.), gen(mathse23)
label variable mathse13 "I can master math skills w1"
label variable mathse23 "I can master math skills w2"

*math self-efficacy - do excellent job on math assignments
tab s1massexcl s2massexcl
codebook s1massexcl s2massexcl
recode s1massexcl (-9 -8 -7=.), gen(mathse14)
recode s2massexcl (-9 -8 -7=.), gen(mathse24)
label variable mathse14 "I can do excellent on math assignments w1"
label variable mathse24 "I can do excellent on math assignments w2"

recode mathid* (1=4) (2=3) (3=2) (4=1)
recode mathse* (1=4) (2=3) (3=2) (4=1)


pwcorr mathse*
pwcorr mathse* if sample==1, sig obs
sum mathse*
factor mathse1*
factor mathse2*

alpha mathid11 mathid12
factor mathid11 mathid12
scree
predict T1Mathid

alpha mathse11 mathse12 mathse13 mathse14
factor mathse11 mathse12 mathse13 mathse14
scree
predict T1Mathse

alpha mathid21 mathid22
factor mathid21 mathid22
scree
predict T2Mathid

alpha mathse21 mathse22 mathse23 mathse24
factor mathse21 mathse22 mathse23 mathse24
scree
predict T2Mathse

/* factor mathse21 mathse22 if blackw2==1
scree
rotate, factor(2) blank (.4)
loadingplot
predict T2mathse T2mathid */



*PEER VARIABLES

tab s1frndtalkm
codebook s1frndtalkm
recode s1frndtalkm (-9 -8=.) (1=1) (2=0), gen(peer01)
label var peer01 "9th grader talk to friends about math courses"

tab s1frndtalks
codebook s1frndtalks
recode s1frndtalks (-9 -8=.) (1=1) (2=0), gen(peer02)
label var peer02 "9th grader talk to friends about science courses"

tab s1frndtlkoth
codebook s1frndtlkoth
recode s1frndtlkoth (-9 -8=.) (1=1) (2=0), gen(peer03)
label var peer03 "9th grader talk to friends about other courses to take"

tab s1frndtlkclg
codebook s1frndtlkclg
recode s1frndtlkclg (-9 -8=.) (1=1) (2=0), gen(peer04)
label var peer04 "9th grader talk to friends about college"

tab s1frndtlkjob
codebook s1frndtlkjob
recode s1frndtlkjob (-9 -8=.) (1=1) (0=0), gen(peer05)
label var peer05 "9th grader talk to friends about career/job"

tab s1frndtlkprb
codebook s1frndtlkprb
recode s1frndtlkprb (-9 -8=.) (1=1) (0=0), gen(peer06)
label var peer06 "9th grader talk to friends about problems"

tab s1frndgrades
codebook s1frndgrades
recode s1frndgrades (-9 -8=.) (1=1) (2=0), gen(peer11)
label var peer11 "Closest friends get good grades"

tab s1frndschool
codebook s1frndschool
recode s1frndschool (-9 -8=.) (1=1) (2=0), gen(peer12)
label var peer12 "Closest friends interested in school"

tab s1frndclass
codebook s1frndclass
recode s1frndclass (-9 -8=.) (1=1) (2=0), gen(peer13)
label var peer13 "Closest friends attend class regularly"

tab s1frndclg
codebook s1frndclg
recode s1frndclg (-9 -8=.) (1=1) (2=0), gen(peer14)
label var peer14 "Closest friends plan to go to college"


corr peer*
factor peer*, pcf
rotate
scree
rotate, factor(3) blank (.4)
loadingplot

alpha peer01 peer02 peer03
factor peer01 peer02 peer03, pcf
predict T1Peer

factor peer0*
predict T1Peer_

factor peer1*
Predict T1Peer_1

sem (L1 -> peer01) (L1 -> peer02) (L1 -> peer1*) [pweight=w2w1stu], latent(L1) nocapslatent




*PERCEIVED CLASSROOM ENVIRONMENT/TEACHER

recode s1mtch* (-9 -8 -7=.)
recode s1mtch* (1=4) (2=3) (3=2) (4=1)
recode s1mtchtreat (1=4) (2=3) (3=2) (4=1)
recode s1mtchmfdiff (1=4) (2=3) (3=2) (4=1)


gen tch01 = s1mtchvalues
label var tch01 "Teacher values/listens to studnets ideas"

gen tch02 = s1mtchrespct
label var tch02 "Teacher treats students with respect"

gen tch03 = s1mtchfair
label var tch03 "Teacher treats every student fairly"

gen tch04 = s1mtchconf
label var tch04 "Teacher thinks all students can be succesful"

gen tch05 = s1mtchmistke
label var tch05 "Teacher thinks mistakes okay if students learn"

gen tch06 = s1mtchtreat
label var tch06 "Teacher treats some students better than others"

gen tch07 = s1mtchintrst
label var tch07 "Teacher makes math interesting"

gen tch08 = s1mtchmfdiff 
label var tch08 "Teacher treats males and females diff"

gen tch09 = s1mtcheasy
label var tch09 "Teacher makes math easy to understand"


**The factor analysis results showed that the first four factors loaded together.

alpha tch01 tch02 tch03 tch04
factor tch01 tch02 tch03 tch04, pcf
predict T1Mathenv



*ACADEMIC COMMUNITY

recode s1momtalkm s1dadtalkm s1frndtalkm s1tchtalkm s1cnsltalkm (-9 -8 -7=.)
sum s1momtalkm s1dadtalkm s1frndtalkm s1tchtalkm s1cnsltalkm

gen ac01 = s1momtalkm
label var ac01 "Talk mom about math"

gen ac02 = s1dadtalkm
label var ac02 "Talk dad about math"

gen ac03 = s1frndtalkm
label var ac03 "Talk friends about math"

gen ac04 = s1tchtalkm
label var ac04 "Talk teacher about math"

gen ac05 = s1cnsltalkm
label var ac05 "Talk counselor about math"

alpha ac*
factor ac*, pcf
predict T1Ac

gen T2score = scorew2
gen T0ses = sesx2
gen T0female = femalew2

drop sample
gen sample = 1 if blackw2==1
replace sample = 0 if blackw2==0

misstable summarize

drop if T0course==. | T0ses==. | T0female==. | T1Mathid==. | T1Mathse==. | T1Peer==. | T1Peer_==. | T1Ac==. | T2Mathid==. | T2Mathse==. | T2score==. | T1Mathenv==.

reg T2score i.T0course T0ses T0female T1Mathid T1Mathse T1Peer_ T1Mathenv T1Ac [w=w2w1stu] if sample==1, beta

reg T2Mathid i.T0course T0ses T0female T1Mathid T1Mathse T1Peer_ T1Mathenv T1Ac [w=w2w1stu] if sample==1, beta

reg T2Mathse i.T0course T0ses T0female T1Mathid T1Mathse T1Peer_ T1Mathenv T1Ac [w=w2w1stu] if sample==1, beta


corr peer*
factor peer0*, ipf factor(1)
predict peer0

corr peer*
factor peer1*, ipf factor(1)
predict peer1

corr tch*
factor tch*, ipf factor(1)
predict teacher

corr ac*
factor ac01 ac02, ipf factor(1)
predict family






log close
save "/Users/Nathan/Dropbox/01_Research/0000_Research Resources/Data/Analysis/Dissertation_Step1.dta", replace
