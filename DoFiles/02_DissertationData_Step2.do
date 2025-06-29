***--NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***

cap log close
set more 1
clear all
set mem 200m

*DATE CREATED: Friday October 18, 2012
*LAST MODIFIED: 

*PROGRAM FUNCTION: THIS PROGRAM SETS UP THE DISSERTATION VARIABLES FROM SURVEY ITEMS FOR ANALYSIS

*DATA IN: 01_DissertationData_Step1.dta
*DATA OUT: 02_DissertationData_Step2.dta

**PRECEEDING PROGRAM: 01_DissertationData_Step1.do
**CURRENT PROGRAM: 02_DissertationData_Step2.do
**PROGRAM FOLLOWING: 03_DissertationData_Step3.do

****NOTE: CHANGE BASED ON WHERE YOU ARE WORKING FROM

**HOME
*use "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/01_DissertationData_Step1.dta"
*log using "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Programs/02_DissertationData_Step2", text replace

**WORK
use "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\01_DissertationData_Step1.dta"
log using "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Programs\02_DissertationData_Step2", text replace

***--END OF NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***







////
********************************GENERATING PSYCH VARIABLES --- SEE LINE BELOW FOR SPECIFIC ONES
*GENERATING MATHEMATICS SELF EFFICACY (MSE), MATHEMATICS IDENTITY (MI), MATHEMATICS UTILITY (MU), and MATHEMATICS INTEREST (MINT) VARIABLES

local PSYCHVARS0 "S1MTESTS S1MTEXTBOOK S1MSKILLS S1MASSEXCL S1MUSELIFE S1MUSECLG S1MUSEJOB S1MPERSON1 S1MPERSON2 S1MENJOYING S1MWASTE S1MBORING S1FAVSUBJ S1LEASTSUBJ S1MENJOYS"
sum `PSYCHVARS0'
codebook `PSYCHVARS0'

drop if S1MTESTS==. | S1MTEXTBOOK==. | S1MSKILLS==. | S1MASSEXCL==. | S1MUSELIFE==. | S1MUSECLG==. | S1MUSEJOB==. | S1MPERSON1==. | S1MPERSON2==. | S1MENJOYING==. | S1MWASTE==. | S1MBORING==. | S1FAVSUBJ==. | S1LEASTSUBJ==. | S1MENJOYS==.

*MATH SELF-EFFICACY
generate mtests = S1MTESTS
generate mtextbook = S1MTEXTBOOK
generate mskills = S1MSKILLS
generate massignments = S1MASSEXCL

recode mtests (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)
recode mtextbook (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)
recode mskills (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)
recode massignments (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)

*MATH UTILITY
generate mlife = S1MUSELIFE 
generate mcollege = S1MUSECLG
generate mjob = S1MUSEJOB

recode mlife (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)
recode mcollege (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)
recode mjob (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)

*MATH IDENTITY
generate mperson1 = S1MPERSON1
generate mperson2 = S1MPERSON2

recode mperson1 (-9=.) (1=4) (2=3) (3=2) (4=1)
recode mperson2 (-9=.) (1=4) (2=3) (3=2) (4=1)

*MATH INTEREST
generate menjoying = S1MENJOYING
generate mwaste = S1MWASTE
generate mboring = S1MBORING
generate mfavesubj = S1FAVSUBJ
generate mnotfavesubj = S1LEASTSUBJ
generate menjoys = S1MENJOYS

recode menjoying (-9=.) (-7=.) (1=4) (2=3) (3=2) (4=1)
recode mwaste (-9=.) (-7=.) (4=1) (3=2) (2=3) (1=4)
recode mboring (-9=.) (-7=.) (4=1) (3=2) (2=3) (1=4)
recode mfavesubj (6=1) (1 2 3 4 5 7 8 9 10 11 12 13 = 0) (-9=.) (-7=.)
recode mnotfavesubj (6=0) (1 2 3 4 5 7 8 9 10 11 12 13 = 1) (-9=.) (-7=.)
recode menjoys (-9=.) (-7=.)

**OTHER
generate munderstand = S1MUNDERST

recode munderstand (-9=.)

*local PSYCHVARS "mtests, mtextbook, mskills, massignments, mlife, mcollege, mjob, mperson1, mperson2, menjoying, mwaste, mboring, mfavesubj, mnotfavesubj, menjoys"
local PSYCHVARS "mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 menjoying mwaste mboring mfavesubj mnotfavesubj menjoys munderstand"
sum `PSYCHVARS'










/////
***************************************GENERATING FRIEND SPECIFIC VARIABLES

local FRIENDVARS0 "S1FRNDTALKM S1FRNDTALKS S1FRNDTLKOTH S1FRNDTLKCLG S1FRNDTLKJOB S1FRNDTLKPRB"
sum `FRIENDVARS0'
codebook `FRIENDVARS0'
drop if S1FRNDTALKM==. | S1FRNDTALKS==. | S1FRNDTLKOTH==. | S1FRNDTLKCLG==. | S1FRNDTLKJOB==. | S1FRNDTLKPRB==.
recode `FRIENDVARS0' (-9=.)

generate ftalkmath = S1FRNDTALKM
generate ftalkscience = S1FRNDTALKS
generate ftalkother = S1FRNDTLKOTH
generate ftalkcollege = S1FRNDTLKCLG
generate ftalkjob = S1FRNDTLKJOB
generate ftalkproblems = S1FRNDTLKPRB

local FRIENDVARS "ftalkmath ftalkscience ftalkother ftalkcollege ftalkjob ftalkproblems"
sum `FRIENDVARS'














/////
**************************************GENERATING SCHOOL and CLASS VARIABLES(I.E. SCHOOL BELONGING & SCHOOL ENGAGEMENT)

local SCHOOLVARS "S1SAFE S1PROUD S1TALKPROB S1SCHWASTE S1GOODGRADES"
sum `SCHOOLVARS'
codebook `SCHOOLVARS'
recode `SCHOOLVARS' (-9=.) (4=1) (3=2) (2=3) (1=4)
drop if S1SAFE==. | S1PROUD==. | S1TALKPROB==. | S1SCHWASTE==. | S1GOODGRADES==.
recode S1SCHWASTE (1=4) (2=3) (3=2) (4=1)

generate ssafe = S1SAFE
generate sproud = S1PROUD
generate sadult = S1TALKPROB
generate swaste = S1SCHWASTE
generate sgoodgrades = S1GOODGRADES





local CLASSVARS "S1NOHWDN S1NOPAPER S1NOBOOKS S1LATE"
sum `CLASSVARS'
codebook `CLASSVARS'
recode `CLASSVARS' (-9=.) // leaving these variables coded 1 - never, 2 - rarely, 3 - sometimes, 4 - often

drop if S1NOHWDN==. | S1NOPAPER==. | S1NOBOOKS==. | S1LATE==. 

generate nohomework = S1NOHWDN //how often do you go to class without homework
generate nopenpaper = S1NOPAPER //how often do you go to class without pen or paper
generate nobooks = S1NOBOOKS //how often do you go to class wihtout books
generate classlate = S1LATE //how often do you go to class late














/////
*******************************************GENERATING PAST PERFORMANCE VARIABLES (INDICATORS)


local PASTVARS "S1M8 S1M8GRADE"

recode S1M8 (-9=.) (-7=.) (9=.) (1 2 3 = 1) (4=2) (5 6 7 = 3)
recode S1M8GRADE (-9=.) (-7=.) (6=.)(5=1) (4=2) (3=3) (2=4) (1=5)

generate grade8 = S1M8
generate class8 = S1M8GRADE








/////
***********************************************DROPPING OBSERVATIONS WITH ANY MISSING VALUES IN ANY VARIABLE TO BE USED IN STEP 3 ANALYSIS
drop if missing(mtests, mtextbook, mskills, massignments, mlife, mcollege, mjob, mperson1, mperson2, menjoying, mwaste, mboring, mfavesubj, mnotfavesubj, menjoys, munderstand)
drop if missing(ftalkmath, ftalkscience, ftalkother, ftalkcollege, ftalkjob, ftalkproblems)
drop if missing(ssafe, sproud, sadult, swaste, sgoodgrades)
drop if missing(nohomework, nopenpaper, nobooks, classlate)
drop if missing(grade8, class8)

sum mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 munderstand menjoying mwaste mboring mfavesubj mnotfavesubj menjoys ftalkmath ftalkscience ftalkother ftalkcollege ftalkjob ftalkproblems ssafe sproud sadult swaste sgoodgrades nohomework nopenpaper nobooks classlate






/////
**--SAVING DATA SET TO ANALYSIS FOLDER--** 

*HOME
*save "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/02_DissertationData_Step2", replace

*WORK
save "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\02_DissertationData_Step2", replace

log close
exit
