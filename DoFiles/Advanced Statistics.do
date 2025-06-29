/* 1) Purpose of the do file
2) Data used for the do file
3) Code for the do file
4) Saving mechanism (log, data, do file) */

use "/Users/Nathan/Dropbox/01_Research/0_Data/Raw/hsls_09_student_v3_0.dta"
tab X1SEX
codebook X1SEX
drop if X1SEX==-9
// create a new variable called female, dichotomous (0/1)
// female ==1, male ==0
generate female=X1SEX
replace female=0 if X1SEX==1
replace female=1 if X1SEX==2

// we are interested in seeing if teacher sex and student sex impact gpa

tab M1SEX /* teacher sex */
generate teachersex=M1SEX
drop if M1SEX==-8

replace teachersex=0 if M1SEX==1
replace teachersex=1 if M1SEX==2
label var teachersex "teacher's sex"
drop if X3TGPATOT<0
