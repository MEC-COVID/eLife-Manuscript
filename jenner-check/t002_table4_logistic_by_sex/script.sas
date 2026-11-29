/*Table 4 Odds Ratio* for Change in Lifestyle or Daily Activities 
 Since Onset of COVID-19 Pandemic by Demographics and Comorbidities*/ 
*****Only MALES;
proc logistic data=allM descending;
class MEC_Baseline_eth (ref="W") 
	  cv19_b_q15 (ref="N") cv19_b_q16 (ref="N") cv19_b_q17 (ref="N") cv19_b_q18 (ref="N") cv19_b_q21 (ref="N") cv19_b_q22 (ref="N")/ param=ref;  
model cv19_b_q32 = MEC_Baseline_eth cv19_b_q15-cv19_b_q18 cv19_b_q21 cv19_b_q22 age_survey MEC_Baseline_yrsschl_c;
run;
*****Only FEMALES;
proc logistic data=allF descending;
class MEC_Baseline_eth (ref="W") 
	  cv19_b_q15 (ref="N") cv19_b_q16 (ref="N") cv19_b_q17 (ref="N") cv19_b_q18 (ref="N") cv19_b_q21 (ref="N") cv19_b_q22 (ref="N")/ param=ref;  
model cv19_b_q32 = MEC_Baseline_eth cv19_b_q15-cv19_b_q18 cv19_b_q21 cv19_b_q22 age_survey MEC_Baseline_yrsschl_c;
run;

