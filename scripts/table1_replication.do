/* 	Author: Asma Bilal Naqeeb
	Purpose: ECON 330 PROJECT REPLICATING TABLE 1 
	Date Started: 11/30/25
*/

clear all
version 17

ssc install outreg2, replace

cd "C:\Users\LENOVO\Desktop\LUMS\LUMS SEM 5 COURSES RESOURCES\Econo 330\Project\Data8"

use "../Data8/summary_volunteer", clear

desc

br

//CODING FOR MODEL 1 (REGRESSING VOLUNTTER TO WFH WITH CHILDREN)

regress volunteer children

outreg2 using "../Data8/Regression_table1.doc", title("TABLE I WFH VOLUNTEERS") drop(_cons) replace 

//CODING FOR MODEL 2 (REGRESSING VOLUNTEER TO WFH WITH MARRIED)

regress volunteer married

outreg2 using "../Data8/Regression_table1.doc", drop(_cons) append 

ds

//CODING FOR MODEL 3 (ADDING COMMUTE AND BEDROOM)

probit volunteer children married commute bedroom, vce(robust)
margins, dydx(*) atmeans post

outreg2 using "../Data8/Regression_table1.doc", append

//CODING FOR MODEL 4 (ADDING EDUCATION AND TENURE)

probit volunteer children married commute bedroom high_educ tenure, vce(robust)
margins, dydx(*) atmeans post 

outreg2 using "../Data8/Regression_table1.doc", append 

//CODING FOR MODEL 5 (ADDING GROSSWAGE)
probit volunteer children married commute bedroom high_edu tenure grosswage, vce(robust)
margins, dydx(*) atmeans post

outreg2 using "../Data8/Regression_table1.doc", append 

//CODING FOR MODEL 6 (ONLY GROSSWAGE)
regress volunteer grosswage

outreg2 using "../Data8/Regression_table1.doc", drop(_cons) append

//CODING FOR MODEL 7 (ADDING AGE AND MALE)
probit volunteer children married commute bedroom high_edu tenure grosswage age men, vce(robust)
margins, dydx(*) atmeans post

outreg2 using "../Data8/Regression_table1.doc", append 

//CODING SAMPLE MEANS 
mean volunteer children married commute bedroom high_edu tenure grosswage age men

outreg2 using "../Data8/Regression_table1.doc", drop(_cons) append 
























