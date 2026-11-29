options obs=100; /* cap input rows for the captured run */

/* mock participants so the script's own PROC steps have the columns they read */
data ALL;
  length MEC_Baseline_eth $1 cv19_b_q15 cv19_b_q16 cv19_b_q17 cv19_b_q18 cv19_b_q21 cv19_b_q22 $1 Education $22 newvarNO 8;
  do i = 1 to 100;
    MEC_Baseline_CORR_SEX = 1 + mod(i, 2);
    MEC_Baseline_eth = substr('BHLJWO', 1 + mod(i*i + int(i/3), 6), 1);
    age_survey = 65 + mod(i*i*3 + i, 25);
    age_survey_group = 1 + (age_survey > 72) + (age_survey > 80);
    MEC_Baseline_yrsschl_c = 8 + mod(i*i + 5*i, 11);
    MEC_Baseline_packyrs = mod(i*13, 40);
    MEC_Baseline_ethanol = mod(i*3, 25);
    MEC_Baseline_DP_HEI2010_totscore = 50 + mod(i*17, 40);
    cv19_b_q76 = mod(i, 5); cv19_b_q77 = mod(i*3, 7);
    cv19_b_q5_wt = 120 + mod(i*9, 90); cv19_b_q4_ht = 58 + mod(i*5, 14);
    cv19_b_bmi = 18 + mod(i*7, 15); MEC_Baseline_newqi_corr2 = 20 + mod(i*3, 13);
    cv19_b_q15 = ifc(mod(i*i+int(i/2),5)=0,'Y','N'); cv19_b_q16 = ifc(mod(i*7,3)=0,'Y','N');
    cv19_b_q17 = ifc(mod(i*i*3+i,7)<2,'Y','N');  cv19_b_q18 = ifc(mod(i*i+int(i/3),4)=0,'Y','N');
    cv19_b_q21 = ifc(mod(i*i+int(i/2)+int(i/7),5)=0,'Y','N'); cv19_b_q22 = ifc(mod(i*i+7*i,9)<2,'Y','N');
    cv19_b_q32 = (mod(i*i*7+i*3+int(i/4)+int(i/9),5) < 2);
    cv19_b_q95 = (mod(i*i*3+2*i+int(i/5),8) < 3);
    cv19_b_q78 = mod(i,3); cv19_b_q19 = mod(i,2); cv19_b_q89 = mod(i,4); cv19_b_q90 = mod(i,3);
    cv19_b_q10 = cv19_b_q15; cv19_b_q11 = cv19_b_q16; cv19_b_q13 = cv19_b_q17; cv19_b_q14 = cv19_b_q18;
    cv19_b_q25 = cv19_b_q15; cv19_b_q26 = cv19_b_q16; cv19_b_q27 = cv19_b_q17; cv19_b_q28 = cv19_b_q18;
    cv19_b_q29 = cv19_b_q21; cv19_b_q30 = cv19_b_q22; cv19_b_q31 = cv19_b_q15;
    if mod(i,6)=0 then Education='At Least Some College'; else if mod(i,6)=1 then Education='<= 8yrs';
    else if mod(i,6)=2 then Education='9-12 yrs'; else Education='Vocational';
    newvarNO = (cv19_b_q15='N' and cv19_b_q16='N' and cv19_b_q17='N' and cv19_b_q18='N');
    output;
  end;
  drop i;
run;
data allM allF;
  set ALL;
  if MEC_Baseline_CORR_SEX = 1 then output allM; else output allF;
run;
