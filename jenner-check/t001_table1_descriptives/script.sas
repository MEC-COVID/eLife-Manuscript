/*Table 1 descriptive statistics*/
proc freq data=ALL; 
 table MEC_Baseline_CORR_SEX*(MEC_Baseline_eth age_survey_group); 
run;
PROC MEANS DATA=ALL N NMISS MEAN P50 MIN MAX STD;
  CLASS MEC_Baseline_CORR_SEX;
  VAR age_survey MEC_Baseline_yrsschl_c MEC_Baseline_packyrs MEC_Baseline_ethanol 
	  cv19_b_q76 cv19_b_q77 MEC_Baseline_DP_HEI2010_totscore; 
RUN;
PROC freq DATA=ALL;
  table MEC_Baseline_CORR_SEX*(cv19_b_q32 cv19_b_q78 cv19_b_q19 cv19_b_q89 cv19_b_q90);
RUN;
proc means data=ALL n nmiss min p25 p50 p75 max  mean std maxdec=2;
  class MEC_Baseline_CORR_SEX;
  var cv19_b_q5_wt cv19_b_q4_ht cv19_b_bmi MEC_Baseline_newqi_corr2;
run;

