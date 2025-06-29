
// Elementary School Students' Academic Communities and Social Networks in Mathematics


// FILE UPDATED: 07 12 2016
// Last updated: January 31 2017

clear
// log close

use "/Users/Nathan/Dropbox/01_Research/0_Data/DoFiles/Elementary School Academic Communities Data.dta"
log using "/Users/Nathan/Dropbox/01_Research/0_Data/Analysis/Academic Communities in Math.smcl", text replace

describe
sort class_n

log off

/* VARIABLE SETUP */

tab sex
label var sex "student sex"
generate female=1 if sex==1
replace female=0 if sex==2
label var female "student is female/male"
label define female1 1 "female" 0 "male"
label values female female1
tab female

tab q1
label var q1 "likes math"
generate likesmath=3 if q1==1
replace likesmath=2 if q1==2
replace likesmath=1 if q1==3
label var likesmath "do you like math?"
label define likesmath1 1 "no" 2 "not sure" 3 "yes"
label values likesmath likesmath1
tab likesmath

tab q2
label var q2 "good at math"
generate goodmath=3 if q2==1
replace goodmath=2 if q2==2
replace goodmath=1 if q2==3
label var goodmath "are you good at math?"
label define goodmath1 1 "no" 2 "not sure" 3 "yes"
label values goodmath goodmath1
tab goodmath

tab q3
label var q3 "good grades/marks in math"
generate goodgrades=3 if q3==1
replace goodgrades=2 if q3==2
replace goodgrades=1 if q3==3
label var goodgrades "do you have good marks/grades in math?"
label define goodgrades1 1 "no" 2 "not sure" 3 "yes"
label values goodgrades goodgrades1
tab goodgrades

tab q4
label var q4 "friends good at math"
generate friendsgood=3 if q4==1
replace friendsgood=2 if q4==2
replace friendsgood=1 if q4==3
label var friendsgood "do you think your friends are good at math?"
label define friendsgood1 1 "no" 2 "not sure" 3 "yes"
label values friendsgood friendsgood1
tab friendsgood

tab q5 
label var q5 "being good at math is good"
generate goodatmath=3 if q5==1
replace goodatmath=2 if q5==2
replace goodatmath=1 if q5==3
label var goodatmath "is being good at math a good thing in your class?"
label define goodatmath1 1 "no" 2 "not sure" 3 "yes"
label values goodatmath goodatmath1
tab goodatmath

tab q6
label var q6 "teacher good at math"
generate teachergood=3 if q6==1
replace teachergood=2 if q6==2
replace teachergood=1 if q6==3
label var teachergood "do you think your teacher is good at math?"
label define teachergood1 1 "no" 2 "not sure" 3 "yes"
label values teachergood teachergood1
tab teachergood

tab q7
label var q7 "enjoys math time" 
// please note this variable is different than q1, likes math
generate enjoysmathtime=3 if q7==1
replace enjoysmathtime=2 if q7==2
replace enjoysmathtime=1 if q7==3
label var enjoysmathtime "do you enjoy math time when you are in class?"
label define enjoysmathtime1 1 "no" 2 "not sure" 3 "yes"
label values enjoysmathtime enjoysmathtime1
tab enjoysmathtime

tab q8
label var q8 "likes math outside of/not in school"
generate mathoutside=3 if q8==1
replace mathoutside=2 if q8==2
replace mathoutside=1 if q8==3
label var mathoutside "do you like doing math when you are not in school?"
label define mathoutside1 1 "no" 2 "not sure" 3 "yes"
label values mathoutside mathoutside1
tab mathoutside

tab q9
label var q9 "someone other than teacher helps with math"
generate otherhelp=3 if q9==1
replace otherhelp=2 if q9==2
replace otherhelp=1 if q9==3
label var otherhelp "does someone other than your teacher help with your math?"
label define otherhelp1 1 "no" 2 "not sure" 3 "yes"
label values otherhelp otherhelp1
tab otherhelp

tab q10
// please note, this is not a math specific question; may be error
label var q10 "study/do homework with friends"
generate friendshmwk=3 if q10==1
replace friendshmwk=2 if q10==2
replace friendshmwk=1 if q10==3
label var friendshmwk "do you do homework or study with any of your friends or classmates"
label define friendshmwk1 1 "no" 2 "not sure" 3 "yes"
label values friendshmwk friendshmwk1
tab friendshmwk

tab q11
label var q11 "understands math work"
generate mathwork=3 if q11==1
replace mathwork=2 if q11==2
replace mathwork=1 if q11==3
label var mathwork "do you usually understand the math work that you do in class?"
label define mathwork1 1 "no" 2 "not sure" 3 "yes"
label values mathwork mathwork1
tab mathwork

tab q12
label var q12 "friends think (i am) good at math"
generate friendsthink=3 if q12==1
replace friendsthink=2 if q12==2
replace friendsthink=1 if q12==3
label var friendsthink "do your friends think you are good at math?"
label define friendsthink1 1 "no" 2 "not sure" 3 "yes"
label values friendsthink friendsthink1
tab friendsthink

tab q13
label var q13 "helps friends/classmates with math"
generate helpothers=3 if q13==1
replace helpothers=2 if q13==2
replace helpothers=1 if q13==3
label var helpothers "do you ever help your friends or classmates with their math homework"
label define helpothers1 1 "no" 2 "not sure" 3 "yes"
label values helpothers helpothers1
tab helpothers

tab q14
label var q14 "math will help later in life"
generate mathlife=3 if q14==1
replace mathlife=2 if q14==2
replace mathlife=1 if q14==3
label var mathlife "do you think that learning math will help you later in life?"
label define mathlife1 1 "no" 2 "not sure" 3 "yes"
label values mathlife mathlife1
tab mathlife

tab q15
label var q15 "better at math"
generate bettermath=3 if q15==1
replace bettermath=2 if q15==2
replace bettermath=1 if q15==3
label var bettermath "do you want to become better at math?"
label define bettermath1 1 "no" 2 "not sure" 3 "yes"
label values bettermath bettermath1
tab bettermath

tab q16
label var q16 "does math homework"
generate doeshmwk=3 if q16==1
replace doeshmwk=2 if q16==2
replace doeshmwk=1 if q16==3
label var doeshmwk "do you do your math homework?"
label define doeshmwk1 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values doeshmwk doeshmwk1
tab doeshmwk

tab q17
label var q17 "gets in trouble during math"
generate troublemath=3 if q17==1
replace troublemath=2 if q17==2
replace troublemath=1 if q17==3
label var troublemath "do you ever get in trouble during math time in class?"
label define troublemath1 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values troublemath troublemath1
tab troublemath

tab q18
label var q18 "pays attention during math"
generate attnmath=3 if q18==1
replace attnmath=2 if q18==2
replace attnmath=1 if q18==3
label var attnmath "do you pay attention during math time?"
label define attnmath1 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values attnmath attnmath1
tab attnmath

tab q19
label var q19 "friends pay attention"
generate friendsattn=3 if q19==1
replace friendsattn=2 if q19==2
replace friendsattn=1 if q19==3
label var friendsattn "do your friends pay attention during math time?"
label define friendsattn 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values friendsattn friendsattn1
tab friendsattn

tab q20
label var q20 "feel can learn math"
generate learnmath=3 if q20==1
replace learnmath=2 if q20==2
replace learnmath=1 if q20==3
label var learnmath "do you feel you can learn math during math time?"
label define learnmath 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values learnmath learnmath1
tab learnmath

tab q21
label var q21 "ask for help when don't understand- math"
generate askhelpmath=3 if q21==1
replace askhelpmath=2 if q21==2
replace askhelpmath=1 if q21==3
label var askhelpmath "do you ask for help when you don't understand something in math?"
label define askhelpmath 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values askhelpmath askhelpmath1
tab askhelpmath

tab q22
label var q22 "ask for help when don't understand- reading"
generate askhelpread=3 if q22==1
replace askhelpread=2 if q22==2
replace askhelpread=1 if q22==3
label var askhelpread "do you ask for help when you don't understand something in reading?"
label define askhelpread 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values askhelpread askhelpread1
tab askhelpread

tab q23
label var q23 "friends talk about math in school"
generate friendstalkin=3 if q23==1
replace friendstalkin=2 if q23==2
replace friendstalkin=1 if q23==3
label var friendstalkin "do you and friends talk about math in school?"
label define friendstalkin 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values friendstalkin friendstalkin1
tab friendstalkin

tab q24
label var q24 "friends talk about math NOT in school"
generate friendstalkout=3 if q24==1
replace friendstalkout=2 if q24==2
replace friendstalkout=1 if q24==3
label var friendstalkout "do you and friends talk about math when you are NOT in school?"
label define friendstalkout 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values friendstalkout friendstalkout1
tab friendstalkout

tab q25
label var q25 "talk about math with family"
generate familytalk=3 if q25==1
replace familytalk=2 if q25==2
replace familytalk=1 if q25==3
label var familytalk "do you talk about math with your family?"
label define familytalk 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values familytalk familytalk1
tab familytalk

tab q26
label var q26 "someone cares about math grades"
generate caresmath=3 if q26==1
replace caresmath=2 if q26==2
replace caresmath=1 if q26==3
label var caresmath "do you feel that someone cares about your grades in math?"
label define caresmath 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values caresmath caresmath1
tab caresmath

tab q27
label var q27 "someone can help with math homework"
generate helpmath=3 if q27==1
replace helpmath=2 if q27==2
replace helpmath=1 if q27==3
label var helpmath "is there usually someone who can help with math homework?"
label define helpmath 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values helpmath helpmath1
tab helpmath

tab q28
label var q28 "likes to participate in math activities"
generate mathactivity=3 if q28==1
replace mathactivity=2 if q28==2
replace mathactivity=1 if q28==3
label var mathactivity "do you like to participate in math activities?"
label define mathactivity 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values mathactivity mathactivity1
tab mathactivity

tab q29
label var q29 "likes to talk about math with friends"
generate mathtalkfrnds=3 if q29==1
replace mathtalkfrnds=2 if q29==2
replace mathtalkfrnds=1 if q29==3
label var mathtalkfrnds "do you like to talk about math with friends?"
label define mathtalkfrnds 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values mathtalkfrnds mathtalkfrnds1
tab mathtalkfrnds

tab q30
label var q30 "works hard to get good marks/grades in math"
generate workshard=3 if q30==1
replace workshard=2 if q30==2
replace workshard=1 if q30==3
label var workshard "do you work hard to get good marks/grades in math?"
label define workshard1 1 "no, never" 2 "yes, sometimes" 3 "yes, all/most of the time"
label values workshard workshard1
tab workshard

log on

/* DESCRIPTIVE ANALYSES */

describe
drop if missing(q1-q30) /* dataset saved after variables dropped) */

tab female
sum female, detail

// Variable lists (set one= 1st 15, set two= 2nd 15)

local setone "likesmath goodmath goodgrades friendsgood goodatmath teachergood enjoysmathtime mathoutside otherhelp friendshmwk mathwork friendsthink helpothers mathlife bettermath"
local settwo "doeshmwk troublemath attnmath friendsattn learnmath askhelpmath askhelpread friendstalkin friendstalkout familytalk caresmath helpmath mathactivity mathtalkfrnds workshard"
summarize `setone'
summarize `settwo'

// T-tests for each variable (set one)
/* "//" signifies significance */

ttest likesmath, by(female)
ttest goodmath, by(female)
ttest goodgrades, by(female)
ttest friendsgood, by(female)
ttest goodatmath, by(female)
ttest teachergood, by(female)
ttest enjoysmathtime, by(female)
ttest mathoutside, by(female)
ttest otherhelp, by(female)
ttest friendshmwk, by(female)
ttest mathwork, by(female)
ttest friendsthink, by(female)
ttest helpothers, by(female)
ttest mathlife, by(female)
ttest bettermath, by(female)

// T-tests for each variable (set two)
/* "//" signifies significance */

ttest doeshmwk, by(female)
ttest troublemath, by(female)
ttest attnmath, by(female)
ttest friendsattn, by(female)
ttest learnmath, by(female)
ttest askhelpmath, by(female)
ttest askhelpread, by(female)
ttest friendstalkin, by(female)
ttest friendstalkout, by(female)
ttest familytalk, by(female)
ttest caresmath, by(female)
ttest helpmath, by(female)
ttest mathactivity, by(female)
ttest mathtalkfrnds, by(female)
ttest workshard, by(female)


// Correlation test for all variables

polychoric `setone'
display r(sum_w)

polychoric `settwo'
display r(sum_w)


// http://www.ats.ucla.edu/stat/stata/faq/efa_categorical.htm


pwcorr `setone', sig obs
	// significant--	likesmath x (goodmath, enjoysmathtime, mathoutside)
	//					goodmath x (goodgrades, friendsgood, mathoutside, mathwork, friendsthink)
	//					goodgrades x (friendsgood, enjoysmathtime, mathwork)
	//					friendsgood x (none)
	//					goodatmath x (mathlife)
	//					teachergood x (friendshmwk, bettermath)
	//					enjoysmathtime x (none)
	//					mathoutside x (friendsthink)
	//					otherhelp x (friendsthink)
	//					friendshmwk x (helpothers, mathlife, bettermath)
	//					mathwork x (none)
	//					friendsthink x (bettermath)
	//					helpothers x (mathlife)
	//					mathlife x (none)
	//					bettermath x (none)
	
pwcorr `settwo', sig obs
	// significant--	doeshmwk x (attnmath, learnmath, askhelpmath, helpmath, mathactivity, )
	//					troublemath x (askhelpread, friendstalkin, mathactivity)
	//					attnmath x (familytalk, helpmath, mathactivity, workshard)
	//					friendsattn x (friendstalkin, familytalk, caresmath, helpmath)
	//					learnmath x (friendstalkin, helpmath, mathactivity)
	//					askhelpmath x (askhelpread, friendstalkin, helpmath, mathactivity, mathtalkfriends, workshard)
	//					askhelpread x (none)
	//					friendstalkin x (friendstalkout, mathtalkfriends)
	//					friendstalkout x (mathtalkfriends)
	//					familytalk x (helpmath, mathtalkfriends)
	//					caresmath x (helpmath)
	//					helpmath x (none)
	//					mathactivity x (none)
	//					mathtalkfriends x (none)
	//					workshard x (none)




/* FACTOR VARIALBES AND ANALYSES */

polychoric `setone'

polychoric `settwo'

// Conducting EFA in a CFA framework, using maximum likelihood estimation

factor `setone', ipf factor(3)
rotate, varimax horst
rotate, varimax horst blanks(.35)
estat common

// First latent variable (L1) is math person (i.e., student see's themselves as a math person)
sem (L1 -> likesmath, ) (L1 -> goodmath, ) (L1 -> goodgrades, ) (L1 -> mathwork, ), method(mlmv) latent(L1 ) nocapslatent
local mathperson "likesmath goodmath goodgrades mathwork"
summarize `mathperson'
factor `mathperson'

// Second laten variable (L2) is 
sem (L2 -> goodmath, ) (L2 -> teachergood, ) (L2 -> mathoutside, ) (L2 -> friendsthink, ) (L2 -> bettermath), method(mlmv) latent(L2) nocapslatent
local varname "var1 var2 var3 var4 var5"
summarize `varname'
factor `varname'

factor `settwo', ipf factor(4)
rotate, varimax horst
rotate, varimax horst blanks(.35)
estat common



factor q1-q15, ipf factor(3)
//three factors retained; f1 = .46, f2 = .27, f3 = .27
rotate, varimax horst
rotate, varimax horst blanks(.4) 
estat common



//first set of questions (q1-q15)
factor likesmath goodmath goodgrades friendsgood goodatmath teachergood enjoysmathtime mathoutside otherhelp friendshmwk mathwork friendsthink helpothers mathlife bettermath, ipf factor(4)
rotate, oblique quartimin normalize
rotate, varimax horst
rotate, varimax horst blanks(.4)

//second set of questions (q16-q30)
factor doeshmwk troublemath attnmath friendsattn learnmath askhelpmath askhelpread friendstalkin friendstalkout familytalk caresmath helpmath mathactivity mathtalkfrnds workshard, ipf factor(4)
rotate, oblique quartimin normalize







factor q17-q30, ipf factor(4)
//four factors retained; f1 = .43, f2 = .26, f3 = .17, f4 = .13
rotate, varimax horst
rotate, varimax horst blanks(.4) 
estat common



factor q1-q30, ipf factor(8)
//two factors retained; f1 = .25, f2 = .20, f3 = .14
rotate, varimax horst
rotate, varimax horst blanks(.4) 
estat common







//	predict f1

factor

predict f2

pwcorr f1 f2, sig obs

regress f1 f2

//	graphical regression factor

quietly regress f1 f2 
predict hat
predict s, stdf
gen low = hat - 1.96*s
gen hi  = hat + 1.96*s
#delimit ;

twoway
rarea low hi weight, sort bcolor(gs14) ||
scatter  f1 f2
;
#delimit cr

log close
save "/Users/Nathan/Dropbox/01_Research/Academic Communiites/Elementary School Student Data.dta", replace

