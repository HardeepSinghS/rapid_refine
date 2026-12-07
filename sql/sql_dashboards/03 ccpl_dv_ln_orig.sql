SELECT DISTINCT
	acct_mo.ME_DT,
	acct_mo.ACCT_ID,
	cust_mo.CUST_ID,
	cust_mo.GCIF,
	ln_orig.CRD_APPL_TYPE,
	ln_orig.APPRVL_DT,
	acct_mo.PARNT_ACCT_ID,
	acct_mo.JNT_ACCT_IND,
	ln_orig.TOT_LMT_CRD,
	ln_orig.SCORE_VAL,
	ln_orig.SCORE_RATG,
	ln_orig.SCORE_DT,
	ln_orig.SCRCRD_ID,
	ln_orig.DSR_RATIO
from acct_mo_snap acct_mo
	left join cust_mo_snap cust_mo
		on cust_mo.cust_id=acct_mo.prmry_cust_id
		and cust_mo.ME_DT=acct_mo.ME_DT
	left join dv_ln_orig ln_orig
		on acct_mo.acct_id=ln_orig.acct_id
		and acct_mo.me_dt=ln_orig.me_dt
where acct_mo.me_dt = '2026-07-31'
and acct_mo.ln_of_bus_id ='Credit Cards';
