
log using "/Users/Nathan/Desktop/The Calculus of Black Brilliance Data.smcl"
use "/Users/Nathan/Dropbox/01_Research/0_Data/Raw/HSLS W1 W2 DATA FILE.dta"

/*
http://www.ats.ucla.edu/stat/stata/modules/descript.htm
sort var1
by var1: summarize var2
codebook
tab
tabulate var1, summarize(var2)
recode , gen()
label var " "
replace
tab
summarize
univar
univar , vlabel
univar , boxplot
univar , by(var)
univar , by(var) onehdr
univar , by(var) onehdr boxplot onescal
*/

codebook x1tmqstat
drop if x1tmqstat==9 /*student has no fall 2009 math class*/


tab x2univ1

codebook x2univ1

tab x2univ2a

tab x2univ2b

codebook x1sex
tab x1sex
recode x1sex (-9=.), gen(male)
recode male (1=0) (2=1), gen(female)
tab male
tab female
tab male female
tab female, row column

codebook x1race
tab x1race
tab x1race, row column

generate indig=1 if x1race==1
replace indig=0 if ~(x1race==1)
label var indig "Amer. Indian/Alaska Native, non-Hisp"
tab indig, row column

generate black=1 if x1race==3
replace black=0 if ~(x1race==3)
label var black "Black"
tab black, row column

generate hawai=1 if x1race==7
replace hawai=0 if ~(x1race==7)
label var hawai "Native Hawaiian/Pacific Islander, non-Hispanic"


codebook s2lang1st


tab s2alg1when

tab s2alg1grade

tab s2apmath

tab s2ibmath

tab s2mspr12

codebook s1myrs
tab s1myrs

generate yrsmath=1 if s1myrs==1
replace yrsmath=2 if s1myrs==2
replace yrsmath=3 if s1myrs==3
replace yrsmath=4 if s1myrs==4
tab yrsmath
sum yrsmath
label var yrsmath "Number of years math 9th grader plans to talk"
summarize yrsmath

codebook s2mstoptrying s2mattention s2mtchtreat s2mtchintrst s2mtcheasy s2mtchthink s2mtchgiveup s2mattention s2menjoying s2mperson1 s2mperson2 s2mperson1 s2mperson2 s2mborn s2mlearn s2mthcomp
codebook m1sex m2sex m1hideglevel m1hidegsched m1himajv m1altcert m1certtype

codebook m1certk5 m1cert68 m1cert912 m1mthyrs912 m1schyrs m1giveup m1care m1expect m1workhard m1compute m1test m1explain m1business

codebook m1profdev m1admsupport m1ratio m1planning m1autonomy m1famsupport m1family m1discipline

codebook m1stuachieve m1parent m1retain m1redirect m1getthru m1homefx


tab s2trdislike

codebook s2trexpel

tab s2grd1011
tab s2grd1112

gen fastrack=1 if (s2grd1112==4 & s2grd1011==3)
replace fastrack=0 if ~(s2grd1112==4 & s2grd1011==3)
label var fastrack "Student is graduating one or more years early"
tab fastrack fastrack
summarize fastrack

tab x1black fastrack, row column




tab x1black s2trexpel, row column

codebook s1talentsrch s1upwardbnd s1gearup s1avid s1mesa




codebook s1favsubj
tab s1favsubj

codebook s1leastsubj
tab s1leastsubj

codebook s1momtalkm


codebook s1dadtalkm


codebook s1frndtalkm


codebook s1tchtalkm


codebook s1mthcomp


generate femalesbetter=2 if s1mthcomp==1
replace femalesbetter=1 if s1mthcomp==2
replace femalesbetter=0 if s1mthcomp==3
replace femalesbetter=-1 if s1mthcomp==4
replace femalesbetter=-2 if s1mthcomp==5
label var femalesbetter 2 "females much better" 1 "females somewhat better" 0 "females/males same" -1 "males somewhat better" -2 "males much better"


codebook s1hrmhomewk

codebook x1schoolbel


codebook x1schooleng


codebook x1stuedexpct


codebook x1stuedexpct


generate lessthanhs=1 if x1stuedexpct==1
replace lessthanhs=0 if ~(x1stuedexpct==1)
label var lessthanhs "X1 Thinks will complete less than HS"
codebook lessthanhs
tab lessthanhs
tab lessthanhs female
tab lessthanhs female, row column
anova lessthanhs female

codebook x2dropstat
codebook x2everdrop

codebook x2meffort /*Math effort*/
codebook x2seffort /*Science effort*/
codebook x2mthid /*Math identity*/
codebook x2mthuti /*Math utility*/
codebook x2mtheff /*Math self-efficacy*/

codebook x2locale
codebook x2region
codebook x2control
