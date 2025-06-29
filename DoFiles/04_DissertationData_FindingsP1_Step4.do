***--NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***

cap log close
set more 1
clear all
set mem 200m

*DATE CREATED: Tuesday October 23, 2012
*LAST MODIFIED: 

*PROGRAM FUNCTION: THIS PROGRAM PRODUCES OUTPUTS FROM THE STRUCUTRAL EQUATION MODELS TO BE TESTED

*DATA IN: 02_DissertationData_Step2.dta
*DATA OUT: 02_DissertationData_Step2.dta

**PRECEEDING PROGRAM: 03_DissertationData_Analysis_Step3.do
**CURRENT PROGRAM: 04_DissertationData_FindingsP1_Step4.do
**PROGRAM FOLLOWING: 05_DissertationData_FindingsP2_Step5.do


****NOTE: CHANGE BASED ON WHERE YOU ARE WORKING FROM

**HOME
use "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/03_DissertationData_Step3.dta"
log using "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Programs/04_DissertationData_FindingsP1_Step4", replace

**WORK
*use "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\03_DissertationData_Step3.dta"
*log using "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Programs\04_DissertationData_FindingsP1_Step4", text replace

***--END OF NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***

//generate race_sesl=black*seslow
//generate race_sesm=black*sesmid
//generate race_sesh=black*seshigh

//generate race_gender=black*male

//generate race_urban=black*urban
//generate race_suburban=black*suburban
//generate race_rural=black*rural

//generate race_esl=black*esl

//* recentering method */// from: http://www.ats.ucla.edu/stat/stata/faq/conconb.htm

///generate zh  =  z - ($m + $sd)
///generate xzh = x*zh

///generate zl  =  z - ($m - $sd)
///generate xzl = x*zl

pwcorr score score_q black male esl seshigh sesmid urban suburban grade8 class8 mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 menjoying mwaste mboring mfavesubj mnotfavesubj menjoys munderstand ftalkmath ftalkscience ftalkother ftalkcollege ftalkjob ftalkproblems ssafe sproud sadult swaste sgoodgrades nohomework nopenpaper nobooks classlate, sig obs

regress score black male esl seshigh sesmid urban suburban grade8 class8 mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 menjoying mwaste mboring mfavesubj mnotfavesubj menjoys munderstand ftalkmath ftalkscience ftalkother ftalkcollege ftalkjob ftalkproblems ssafe sproud sadult swaste sgoodgrades nohomework nopenpaper nobooks classlate, robust

regress score_q black male esl seshigh sesmid urban suburban grade8 class8 mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 menjoying mwaste mboring mfavesubj mnotfavesubj menjoys munderstand ftalkmath ftalkscience ftalkother ftalkcollege ftalkjob ftalkproblems ssafe sproud sadult swaste sgoodgrades nohomework nopenpaper nobooks classlate, robust




**--SAVING DATA SET TO ANALYSIS FOLDER--** 

*HOME
save "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/04_DissertationData_Step4", replace

*WORK
*save "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\04_DissertationData_Step4", replace

log close
exit
