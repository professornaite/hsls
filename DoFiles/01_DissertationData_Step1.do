***--NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***

cap log close
set more 1
clear all
set mem 280m

*DATE CREATED: Thursday October 17, 2012
*LAST MODIFIED: Friday November 15, 2013

*PROGRAM FUNCTION: THIS PROGRAM SETS UP DEMOGRAPHIC STUDENT DATA SET THAT WILL BE USED FOR ANALYSIS

*DATA IN: hsls_2009_small_file.dta
*DATA OUT: 01_DissertationData_Step1.dta

**PRECEEDING PROGRAM: none
**CURRENT PROGRAM: 01_DissertationData_Step1.do
**PROGRAM FOLLOWING: 02_DissertationData_Step2.do

****NOTE: CHANGE BASED ON WHERE YOU ARE WORKING FROM

**HOME
*use "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Raw/hsls_2009_small_file.dta"
*log using "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Programs/01_DissertationData_Step1", text replace

**WORK
use "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Raw\hsls_2009_small_file_01.dta"
log using "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Programs\01_DissertationData_Step1", text replace

***--END OF NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***




////
**listing the contents of variables to be used

drop if X1RACE==1 | X1RACE==2 | X1RACE==6 | X1RACE==7 | X1RACE==8 | X1RACE==. | X1SES==. | X1TXMQUINT==. | X1DUALLANG==. | X1TXMTSCOR==. | X1SEX==. | X1BLACK==. | X1HISPANIC==.

tab X1RACE
summarize X1RACE
codebook X1RACE

tab X1SEX
summarize X1SEX
codebook X1SEX

summarize X1SES
codebook X1SES

tab X1DUALLANG
summarize X1DUALLANG
codebook X1DUALLANG

summarize X1TXMTSCOR
codebook X1TXMTSCOR

tab X1TXMQUINT
summarize X1TXMQUINT
codebook X1TXMQUINT

**recoding student demographic data to create new variables
***creating dummy variables: black, latino, male, female, seslow, sesmid, seshigh, esl

generate black = X1BLACK
recode black (-9=.)
label variable black "black=1 latino=0" 

generate latino = X1HISPANIC

generate male = X1SEX
recode male (1=1) (2=0)

generate female = X1SEX
recode female (2=1) (1=0)

**recoding the SES variable to create three dummy variables (low, mid, high)
***Mean = .0540942 / SD = .7803042 / Min = -1.9302 / Max = 2.8807

gen seslow = X1SES>-2 & X1SES<-0.333333
tab seslow

gen sesmid = X1SES>-.333332 & X1SES<1.333333
tab sesmid

gen seshigh = X1SES>1.333334 & X1SES<3
tab seshigh

**recoding the first language variable (dummy) e = english s = spanish in group labels
generate esl = X1DUALLANG
recode esl (-9=.) (1=0) (2=1) (3=0)

**standardized theta score
generate score = X1TXMTSCOR

**quintile scores (1 = lowest, 5 = highest)
generate score_q = X1TXMQUINT


**running some basic crosstabs for table generation (note: these values will change)

tabulate black male
tabulate black female

tabulate latino male
tabulate latino female

tabulate black esl
tabulate latino esl

tabulate male seslow
tabulate male sesmid
tabulate male seshigh

tabulate female seslow
tabulate female sesmid
tabulate female seshigh

tabulate black seslow
tabulate black sesmid
tabulate black seshigh

tabulate latino seslow
tabulate latino sesmid
tabulate latino seshigh

tabulate esl seslow
tabulate esl sesmid
tabulate esl seshigh



/////
**generating variables for the various groups

*****A COMPLETE LISTING OF GROUPS

*black (done)
*latino (done)

*black male
*black female
*latino male
*latino female

*black male efl
*black male esl
*black female efl
*black female esl

*latino male efl
*latino male esl
*latino female efl
*latino female esl

*black male efl seslow
*black male efl sesmid
*black male efl seshigh

*black male esl seslow
*black male esl sesmid
*black male esl seshigh

*black female efl seslow
*black female efl sesmid
*black female efl seshigh

*black female esl seslow
*black female esl sesmid
*black female esl seshigh

*latino male efl seslow
*latino male efl sesmid
*latino male efl seshigh

*latino male esl seslow
*latino male esl sesmid
*latino male esl seshigh

*latina female efl seslow
*latina female efl sesmid
*latina female efl seshigh

*latina female esl seslow
*latina female esl sesmid
*latina female esl seshigh





/////
*****CREATING THE GROUPS

*black (CREATED)
*latino (CREATED)

*black male
gen bm = black==1 & male==1

*black female
gen bf = black==1 & female==1

*latino male
gen lm = latino==1 & male==1

*latino female
gen lf = latino==1 & female==1

*black male seslow
gen bmlow = black==1 & male==1 & seslow==1

*black male sesmid
gen bmmid = black==1 & male==1 & sesmid==1

*black male seshigh
gen bmhigh = black==1 & male==1 & seshigh==1

*black female seslow
gen bflow = black==1 & female==1 & seslow==1

*black female sesmid
gen bfmid = black==1 & female==1 & sesmid==1

*black female seshigh
gen bfhigh = black==1 & female==1 & seshigh==1

*latino male seslow
gen lmlow = latino==1 & male==1 & seslow==1

*latino male sesmid
gen lmmid = latino==1 & male==1 & sesmid==1

*latino male seshigh
gen lmhigh = latino==1 & male==1 & seshigh==1

*latina female seslow
gen lflow = latino==1 & female==1 & seslow==1

*latina female sesmid
gen lfmid = latino==1 & female==1 & sesmid==1

*latina female seshigh
gen lfhigh = latino==1 & female==1 & seshigh==1

*black male efl
gen bme = black==1 & male==1 & esl==0

*black male esl
gen bms = black==1 & male==1 & esl==1

*black female efl
gen bfe = black==1 & female==1 & esl==0

*black female esl
gen bfs = black==1 & female==1 & esl==1

*latino male efl
gen lme = latino==1 & male==1 & esl==0

*latino male esl
gen lms = latino==1 & male==1 & esl==1

*latino female efl
gen lfe = latino==1 & female==1 & esl==0

*latino female esl
gen lfs = latino==1 & female==1 & esl==1

*black male efl seslow
gen bmelow = black==1 & male==1 & esl==0 & seslow==1

*black male efl sesmid
gen bmemid = black==1 & male==1 & esl==0 & sesmid==1

*black male efl seshigh
gen bmehigh = black==1 & male==1 & esl==0 & seshigh==1

*black male esl seslow
gen bmslow = black==1 & male==1 & esl==1 & seslow==1

*black male esl sesmid
gen bmsmid = black==1 & male==1 & esl==1 & sesmid==1

*black male esl seshigh
gen bmshigh = black==1 & male==1 & esl==1 & seshigh==1

*black female efl seslow
gen bfelow = black==1 & female==1 & esl==0 & seslow==1

*black female efl sesmid
gen bfemid = black==1 & female==1 & esl==0 & sesmid==1

*black female efl seshigh
gen bfehigh = black==1 & female==1 & esl==0 & seshigh==1

*black female esl seslow
gen bfslow = black==1 & female==1 & esl==1 & seslow==1

*black female esl sesmid
gen bfsmid = black==1 & female==1 & esl==1 & sesmid==1

*black female esl seshigh
gen bfshigh = black==1 & female==1 & esl==1 & seshigh==1

*latino male efl seslow
gen lmelow = latino==1 & male==1 & esl==0 & seslow==1

*latino male efl sesmid
gen lmemid = latino==1 & male==1 & esl==0 & sesmid==1

*latino male efl seshigh
gen lmehigh = latino==1 & male==1 & esl==0 & seshigh==1

*latino male esl seslow
gen lmslow = latino==1 & male==1 & esl==1 & seslow==1

*latino male esl sesmid
gen lmsmid = latino==1 & male==1 & esl==1 & sesmid==1

*latino male esl seshigh
gen lmshigh = latino==1 & male==1 & esl==1 & seshigh==1

*latina female efl seslow
gen lfelow = latino==1 & female==1 & esl==0 & seslow==1

*latina female efl sesmid
gen lfemid = latino==1 & female==1 & esl==0 & sesmid==1

*latina female efl seshigh
gen lfehigh = latino==1 & female==1 & esl==0 & seshigh==1

*latina female esl seslow
gen lfslow = latino==1 & female==1 & esl==1 & seslow==1

*latina female esl sesmid
gen lfsmid = latino==1 & female==1 & esl==1 & sesmid==1

*latina female esl seshigh
gen lfshigh = latino==1 & female==1 & esl==1 & seshigh==1



/////
*******CHECKING THE CONTENTS & IF ANY OVERLAPS EXIST

tabulate black latino

tabulate male female

tabulate bmlow bmmid

tabulate bmmid bmhigh

tabulate bmhigh bmlow

tabulate lmlow lmmid

tabulate lmmid lmhigh

tabulate lmhigh lmlow

tabulate bflow bfmid

tabulate bfmid bfhigh

tabulate bfhigh bflow

tabulate lflow lfmid

tabulate lfmid lfhigh

tabulate lfhigh lflow

local varlist "score score_q black latino male female esl bmlow bmmid bmhigh bflow bfmid bfhigh lmlow lmmid lmhigh lflow lfmid lfhigh"

summarize `varlist'

local varlist2 "bm bme bms bmelow bmemid bmehigh bmslow bmsmid bmshigh lm lme lms lmelow lmemid lmehigh lmslow lmsmid lmshigh bf bfe bfs bfelow bfemid bfehigh bfslow bfsmid bfshigh lf lfe lfs lfelow lfemid lfehigh lfslow lfsmid lfshigh"

summarize `varlist2'


/// generating URBANICITY INFORMATION

sum X1LOCALE
codebook X1LOCALE

generate rural = X1LOCALE==4
generate suburban = X1LOCALE==3 | X1LOCALE==2
generate urban = X1LOCALE==1

local urbanicity "rural suburban urban"
summarize `urbanicity'





////////
**--SAVING DATA SET TO ANALYSIS FOLDER--** 

*HOME
*save "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/01_DissertationData_Step1", replace

*WORK
save "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\01_DissertationData_Step1", replace

log close
exit
