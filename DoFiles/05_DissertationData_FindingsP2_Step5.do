***--NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***

cap log close
set more 1
clear all
set mem 200m

*DATE CREATED: Wednesday October 24, 2012
*LAST MODIFIED: 

*PROGRAM FUNCTION: THIS PROGRAM PRODUCES OUTPUTS FROM THE HIERARCHIAL REGRESSION MODELS TO BE TESTED

*DATA IN: 02_DissertationData_Step2.dta
*DATA OUT: 02_DissertationData_Step2.dta

**PRECEEDING PROGRAM: 04_DissertationData_FindingsP1_Step4.do
**CURRENT PROGRAM: 05_DissertationData_FindingsP2_Step5.do
**PROGRAM FOLLOWING:


****NOTE: CHANGE BASED ON WHERE YOU ARE WORKING FROM

**HOME
*use "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/02_DissertationData_Step2.dta"
*log using "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Programs/05_DissertationData_FindingsP2_Step5", text replace

**WORK
use "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\02_DissertationData_Step2.dta"
log using "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Programs\05_DissertationData_FindingsP2_Step5", text replace

***--END OF NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***



















**--SAVING DATA SET TO ANALYSIS FOLDER--** 

*HOME
*save "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/02_DissertationData_Step2", replace

*WORK
save "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\02_DissertationData_Step2", replace

log close
exit
