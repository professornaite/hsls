***--NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***

cap log close
set more 1
clear all
set mem 200m

*DATE CREATED: Monday October 22, 2012
*LAST MODIFIED: 

*PROGRAM FUNCTION: THIS PROGRAM IS AN ANALYSIS OF ALL SURVEY ITEMS AND SCALES

*DATA IN: 02_DissertationData_Step2.dta
*DATA OUT: 02_DissertationData_Step2.dta

**PRECEEDING PROGRAM: 02_DissertationData_Step2.do
**CURRENT PROGRAM: 03_DissertationData_Step3.do
**PROGRAM FOLLOWING: 04_DissertationData_Step4.do


****NOTE: CHANGE BASED ON WHERE YOU ARE WORKING FROM

**HOME
*use "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/02_DissertationData_Step2.dta"
*log using "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Programs/03_DissertationData_Analysis_Step3", text replace

**WORK
use "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\02_DissertationData_Step2.dta"
log using "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Programs\03_DissertationData_Analysis_Step3", text replace

***--END OF NATHAN'S STANDARD DATA ANALYSIS BANNER FOR DISSERTATION STUDY--***


***********************************SURVEY INSTRUMENT VARIABLES ADDED DURING STEP 2
*PSYCHVARS(mtests, mtextbook, mskills, massignments, mlife, mcollege, mjob, mperson1, mperson2, menjoying, mwaste, mboring, mfavesubj, mnotfavesubj, menjoys, munderstand)
*FRIENDVARS(ftalkmath, ftalkscience, ftalkother, ftalkcollege, ftalkjob, ftalkproblems)
*SCHOOLVARS(ssafe sproud sadult swaste sgoodgrades)
*CLASSVARS(nohomework, nopenpaper, nobooks, classlate)
*PASTVARS(grade8 class8)


********************************PSYCVARS

sum mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 menjoying mwaste mboring mfavesubj mnotfavesubj menjoys munderstand
sum ftalkmath ftalkscience ftalkother ftalkcollege ftalkjob ftalkproblems
sum ssafe sproud sadult swaste sgoodgrades
sum nohomework nopenpaper nobooks classlate

*MATH SELF-EFFICACY
local MSE "mtests mtextbook mskills massignments"

*MATH UTILITY
local MU "mlife mcollege mjob"

*MATH IDENTITY
local MID "mperson1 mperson2 munderstand"

*MATH INTEREST
local MINT "menjoying mwaste mboring mfavesubj mnotfavesubj menjoys"

sum `MSE' `MU' `MID' `MINT'

**four factors were created: Math Self-Efficacy, Math Utility, Math Identity, Math Interest
factor `MSE' `MU' `MID' `MINT'

**initial factor analysis revealed two primary factors (math self efficacy and mathematics identity)
factor `MSE' `MU' `MID' `MINT', ipf factor (2)
rotate, varimax horst blanks(.3)

**FACTOR ANALYSIS AFTER DROPPING ITEMS THAT DO NOT LOAD >.3
**and dropping items that were above >.3 in last analysis and <.4 in this analysis. 

**factor analyzes 11 variables using iterated principal factor analysis
factor mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 munderstand mwaste mboring, ipf

**graphs the eigenvalues by factor number
greigen

**decision was made to retain two common factors
factor  mtests mtextbook mskills massignments mlife mcollege mjob mperson1 mperson2 munderstand mwaste mboring, ipf factor (2)

**drops factor loadings that are not at least three -- not orthogonal outputs
rotate, varimax horst blanks(.3)

**produces factor scores for each of the three factors using Bartlett's algorithm
*predict bartlett /* this is not working for some reason */

**OVERALL TWO FACTORS WERE RETAINED
**factor 1: mathematics self-efficacy -- mtests mtextbook mskills massignments (mperson1 mperson2)
**factor 2: mathematics identity -- mlife mcollege mjob (mperson1 mperson2) munderstand mwaste mboring
*Note on Math identity (from Anderson 2007, math educator): In this way, our identity—who we are—is formed in relationships with others, extending from the past and stretching into the future.


**CREATING NEW VAR LISTS FOR FINAL FACTOR ANALYSIS ON MATH SELF EFFICACY AND MATH IDENTITY

local mse "mtests mtextbook mskills massignments mperson1 mperson2"
local mid "mlife mcollege mjob mperson1 mperson2 munderstand mwaste mboring"

factor `mse' `mid', ipf
factor `mse' `mid', ipf factor (2)






********************************FRIENDVARS


local FRIENDVARS "ftalkmath ftalkscience ftalkother ftalkcollege ftalkjob ftalkproblems"
sum `FRIENDVARS'

factor `FRIENDVARS', ipf















********************************SCHOOLVARS


local SCHOOLVARS "ssafe sproud sadult swaste sgoodgrades"
sum `SCHOOLVARS'

factor `SCHOOLVARS', ipf



















********************************CLASSVARS


local CLASSVARS "nohomework nopenpaper nobooks classlate"
sum `CLASSVARS'

factor `CLASSVARS', ipf
















**--SAVING DATA SET TO ANALYSIS FOLDER--** 

*HOME
*save "/Users/Nathan/Dropbox/Nathan's Dissertation/Data/Analysis/03_DissertationData_Step3", replace

*WORK
save "C:\Users\nalexander\Dropbox\Nathan's Dissertation\Data\Analysis\03_DissertationData_Step3", replace

log close
exit
