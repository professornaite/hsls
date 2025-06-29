/* ACADEMIC COMMUNITIES IN MATHEMATICS */

use "/Users/Nathan/Dropbox/01_Research/2012_08_09_Urban Elementary Students' Academic Communities_Urban Education/AERA 2013.dta"



/* Updated file with necessray changes (labels et al); the analyses start below */

/* creating factors */

**TEST METHOD 1; CREATE THREE RETAINED FACTORS FROM ALL ITEMS

factor q1-q30, ipf factor(3)				/* a total of three factors was created using a priori analyses */
rotate, varimax horst blanks(.4)			

local factor1 "q1 q2 q8 q16 q18 q20 q21 q22 q28 q29 q30"
sum `factor1'

local factor2 "q2 q3 q4 q11 q17 q23 q24 q29 q30"
sum `factor2'

local factor3 "q9 q10 q13 q14 q21 q22 q26 q27"
sum `factor3'


**TEST METHOD 1; CREATE THREE RETAINED FACTORS FROM FIRST 15 ITEMS


factor q1-q15, ipf factor(2)
rotate, varimax horst blanks(.3)

local factor4 "q1 q2 q3 q4 q11"
sum `factor4'

local factor5 "q2 q6 q8 q12 q15"
sum `factor5'



**TEST METHOD 1; CREATE THREE RETAINED FACTORS LAST 15 ITEMS

factor q16-q30, ipf factor(2)
rotate, varimax horst blanks(.3)

local factor6 "q16 q17 q18 q21 q22 q27 q28 q30"
sum `factor6'

local factor7 "q17 q19 q20 q21 q23 q24 q25 q26 q27 q29"
sum `factor7'
