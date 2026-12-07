# GCRS Loans SQL (Restructured)

## account_profile.sql.j2

**Path:** `base\account_profile.sql.j2`

**File name:** `account_profile.sql.j2`

```sql
SELECT
    acct_id:                acct.acct_id,
    ln_of_bus_id:           acct.ln_of_bus_id,
    busn_segmt_id:          acct.busn_segmt_id,
    fincg_type_cd:          acct.fincg_type_cd,
    acct_sts:               acct.acct_sts,
    acct_clsd_ind:          acct.acct_clsd_ind,
    acct_clsd_dt:           acct.acct_clsd_dt,
    aa_aprvd_dt:            acct.aa_aprvd_dt,
    acct_opnd_dt:           acct.acct_opnd_dt,
    date_first_released:    IF(prod.prod_level4_desc = 'OD', acct.acct_opnd_dt, loan.fst_rlse_dt)
    date_final_released:    IF(prod.prod_level4_desc = 'OD', acct.acct_opnd_dt, loan.fnl_rlse_dt)
    jnt_acct_ind:           acct.jnt_acct_ind,
    parnt_acct_id:          acct.parnt_acct_id,
    acct_sub_type:          acct.acct_sub_type,
    mth_on_book:            DATE_DIFF('month', acct.acct_opnd_dt, acct.me_dt) + 1,
    mth_on_book_range:
        CASE WHEN mth_on_book IS NULL THEN 'Not Populated'
            WHEN mth_on_book <= 12 THEN 'Up to 12 months'
            WHEN mth_on_book <= 24 THEN 'Above 12 to 24 months'
            WHEN mth_on_book <= 36 THEN 'Above 24 to 36 months'
            WHEN mth_on_book <= 48 THEN 'Above 36 to 48 months'
            WHEN mth_on_book <= 60 THEN 'Above 48 to 60 months'
            WHEN mth_on_book <= 72 THEN 'Above 60 to 72 months'
            ELSE 'Above 72 months'
        END,
    branch_id:                  acct.acct_opng_brnch_id,
    brnch_cd:                   branch.brnch_cd,
    brnch_name:                 branch.brnch_name,
    region:                     branch.rgn_name,
    state:                      branch.st_name,
    branch_zone:                branch.zn_name,
    busn_ctr_id:                branch.busn_ctr_id,
    prod_id:                    acct.prod_id,
    prod_cd:                    prod.prod_cd,
    prod_desc:                  prod.prod_desc,
    prod_level4_desc:           prod.prod_level4_desc,
    prod_level5_desc:           prod.prod_level5_desc,
    prod_level6_desc:           prod.prod_level6_desc,
    prod_level7_desc:           prod.prod_level7_desc,
    prod_cd_level3:             prod.prod_cd_level3,
    prod_cd_level5:             prod.prod_cd_level5,
FROM '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\brnch_mo_snap.parquet' AS branch
        ON acct.acct_opng_brnch_id = branch.brnch_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\prod_mo_snap.parquet' AS prod
        ON acct.prod_id = prod.prod_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\ln_acct_mo_snap.parquet' AS loan
WHERE acct.ln_of_bus_id IN (
        'Mortgage',
        'Credit Cards',
        'Cards',
        'Auto',
        'Auto Finance',
        'SME Lending'
    )
  AND end_date = '9999-12-31'
  AND record_deleted_flag = 0
```

---

## account_registry.sql.j2

**Path:** `base\account_registry.sql.j2`

**File name:** `account_registry.sql.j2`

```sql
SELECT
    me_dt:          acct.me_dt,
    acct_id:        acct.acct_id,
    acct_num:       acct.acct_num,
    cust_id:        acct.prmry_cust_id,
    gcif:           cust.gcif,
FROM '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\cust_mo_snap.parquet' AS cust
        ON acct.prmry_cust_id = cust.cust_id
WHERE acct.ln_of_bus_id IN (
        'Mortgage',
        'Credit Cards',
        'Cards',
        'Auto',
        'Auto Finance',
        'SME Lending'
    )
```

---

## credit_exposure.sql.j2

**Path:** `base\credit_exposure.sql.j2`

**File name:** `credit_exposure.sql.j2`

```sql
SELECT
    acct_id:                loans.acct_id,
    fst_rlse_dt:            loans.fst_rlse_dt,
    fnl_rlse_dt:            loans.fnl_rlse_dt,
    ln_tenure:              loans.ln_term,
    inst_amt:               loans.instalment_amt,
    approved_limit:         limits.cr_lmt_appr_globl_amt,
    released_amt:           limits.cr_lmt_utilised_globl_amt, -- utilised_amt
    cr_lmt_drwg_globl_amt:  limits.cr_lmt_drwg_globl_amt,
    maturity_dt:            acct.maturity_dt,
    bnm_balance:            bal.bal_outst_globl_amt::DECIMAL(18, 2),
    ln_term:                ((loans.ln_term.TRIM()::INTEGER)/30)::DECIMAL(18,0),
    tenure_rng:
        CASE
            WHEN ln_term > 108 THEN '>9yr'
            WHEN ln_term > 96  THEN '>8 to <=9yr'
            WHEN ln_term > 84  THEN '>7 to <=8yr'
            WHEN ln_term > 72  THEN '>6 to <=7yr'
            WHEN ln_term > 60  THEN '>5 to <=6yr'
            WHEN ln_term > 48  THEN '>4 to <=5yr'
            WHEN ln_term > 36  THEN '>3 to <=4yr'
            WHEN ln_term > 0   THEN '<=3yr'
            ELSE 'No Info'
        END,
    hps_loan_tenure:        ((loans.ln_term.TRIM()::INTEGER)/30.5)::DECIMAL(18,0),
FROM '{{ file_path }}\{{ run_date }}\ln_acct_mo_snap.parquet' AS loans
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_lmt.parquet'AS limits
        ON loans.acct_id = limits.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet'AS acct
        ON loans.acct_id = acct.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_bal.parquet' AS bal
        ON acct.acct_id = bal.acct_id
```

---

## credit_risk.sql.j2

**Path:** `base\credit_risk.sql.j2`

**File name:** `credit_risk.sql.j2`

```sql
SELECT
    acct_id:                risk.acct_id,
    risk_grade:             risk.rtl_risk_grade,
    ltv_ratio:              risk.ltv_ratio,
    best_el_estimate:       risk.best_el_estmtd_globl_amt,
    pd:                     risk.prbty_of_dflt,
    lgd:                    risk.loss_gvn_dflt,
    ead:                    risk.expsr_at_dflt_globl_amt,
    rwa:                    risk.rwa_aft_rmg_aft_scf_globl_amt,
    rwa_after_risk_mit_amt: risk.rwa_after_risk_mit_amt,
    expected_loss:          risk.exptd_loss_globl_amt,
    undrw_globl_amt:        dtls.undrw_amt,
    drw_globl_amt:          dtls.drw_amt
    risk_grade:             cust.risk_grade_prcn
FROM '{{ file_path }}\{{ run_date }}\mo_acct_risk_mtrc.parquet' AS risk
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_risk_mtrc_dtls.parquet' AS dtls
        ON risk.acct_id = dtls.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\cust_risk_rt_mo_snap.parquet' AS cust
```

---

## customer_profile.sql.j2

**Path:** `base\customer_profile.sql.j2`

**File name:** `customer_profile.sql.j2`

```sql
SELECT
    cust_id:                cust.cust_id,
    cust_nm:                cust.cust_nm,
    cust_segmt:             cust.cust_segmt,
    cust_clas:              cust.cust_clas,
    cntpty_type:            cust.cntpty_type,
    sub_mkt_segmt:          cust.sub_mkt_segmt,
    cust_rltnshp_strt_dt:   cust.cust_rltnshp_strt_dt,
    indrl_sectr_cd:         cust.indrl_sectr_cd,
    indrl_sectr_desc:       indrl.indrl_sectr_desc,
    indrl_sectr_lvl1_desc:  indrl.indrl_sectr_lvl1_desc,
    indrl_sectr_lvl2_desc:  indrl.indrl_sectr_lvl2_desc,
    bnm_econmc_sectr:       loans.bnm_econmc_sectr
    orgn_estbld_dt:         inst.orgn_estbld_dt,
    natr_of_busn:           inst.natr_of_busn,
    dt_of_birth:    ind.dt_of_birth,
    age:
        COALESCE(
			DATEDIFF('year', ind.dt_of_birth, ind.me_dt),
			IF(
                inst.orgn_estbld_dt < inst.me_dt,
                DATEDIFF('year', inst.orgn_estbld_dt, inst.me_dt),
                NULL
            )
		),
    age_range:
        CASE WHEN age <= 25 THEN '<25 years'
            WHEN age > 25 AND age <= 30 THEN '25 to <30 years'
            WHEN age >= 30 AND age < 35 THEN '30 to <35 years'
            WHEN age >= 35 AND age < 40 THEN '35 to <40 years'
            WHEN age >= 40 AND age < 45 THEN '40 to <45 years'
            WHEN age >= 45 AND age < 50 THEN '45 to <50 years'
            WHEN age >= 50 AND age < 55 THEN '50 to <55 years'
            WHEN age > 55 THEN '55 years and above'
            ELSE 'Not Populated'
        END,
    race:                   ind.ethinicity,
    gndr:                   ind.gndr,
    ntlty:                  ind.ntlty,
    occupation:             ind.cust_ocptn,
    ocptn_sectr_cd:         ind.ocptn_sectr_cd,
    gcif_income:            ind.cust_mo_incm_rng,
    agg_gcif_income:
        CASE
            WHEN gcif_income IN ('Up to RM999', 'RM1,000 to RM1,999', 'RM2,000 to RM2,999')
                THEN 'Up to RM3K'
            WHEN GCIF_INCOME IN ('RM3,000 to RM3,999', 'RM4,000 to RM4,999')
                THEN 'RM3 - 5K'
            WHEN GCIF_INCOME IN ('RM5,000 to RM5,999', 'RM6,000 to RM6,999', 'RM7,000 to RM7,999')
                THEN 'RM5 - 8K'
            WHEN GCIF_INCOME IN ('RM8,000 to RM8,999', 'RM9,000 to RM9,999')
                THEN 'RM8 - 10K'
            WHEN GCIF_INCOME IN ('RM10,000 to RM10,999','RM11,000 to RM14,999')
                THEN 'RM10 - 15K'
            WHEN GCIF_INCOME IN ('RM15,000 to RM20,000', 'Above RM 20,000')
                THEN '> RM15K'
            ELSE 'No Info'
        END
    income_group:
        CASE
            WHEN gcif_income IN (
                    'Up to RM999',
                    'RM1,000 to RM1,999',
                    'RM2,000 to RM2,999',
                    'RM3,000 to RM3,999',
                    'RM4,000 to RM4,999'
                )
                    THEN 'B40'
            WHEN gcif_income IN (
                    'RM5,000 to RM5,999',
                    'RM6,000 to RM6,999',
                    'RM7,000 to RM7,999',
                    'RM8,000 to RM8,999',
                    'RM9,000 to RM9,999',
                    'RM10,000 to RM10,999'
                )
                    THEN 'M40'
            WHEN gcif_income IN (
                    'RM11,000 to RM14,999',
                    'RM15,000 to RM20,000',
                    'Above RM 20,000'
                )
                    THEN 'T20'
        END,
    edu_lvl_cd:             ind.edu_lvl_cd,
    edu_desc:
        CASE edu_lvl_cd
            WHEN 0 THEN 'Others'
            WHEN 1 THEN 'Below Secondary'
            WHEN 2 THEN 'Secondary'
            WHEN 3 THEN 'Diploma'
            WHEN 4 THEN 'Bachelor'
            WHEN 5 THEN 'Masters'
            WHEN 6 THEN 'Doctorate'
            WHEN 7 THEN 'Professional Qualification'
            ELSE 'No Info'
        END,
    mrtl_sts:               ind.mrtl_sts,
    emp_type_cd:            ind.emp_type_cd,
    emp_type_desc:
        CASE
            WHEN ind.emp_type_cd ='111' THEN 'Employer'
            WHEN ind.emp_type_cd ='112' THEN 'Government Employee'
            WHEN ind.emp_type_cd ='113' THEN 'Private Employee'
            WHEN ind.emp_type_cd ='114' THEN 'Reporting Entity (RE) Employee'
            WHEN ind.emp_type_cd ='115' THEN 'Self-employed/ Own Account Worker'
            WHEN ind.emp_type_cd ='116' THEN 'Unpaid Family Worker'
            WHEN ind.emp_type_cd ='120' THEN 'Unemployed'
            WHEN ind.emp_type_cd ='200' THEN 'Outside Labour Force'
            ELSE 'Others'
        END
    retail_non_rtl: IF(gndr IS NULL, 'Non-Retail', 'Retail')
FROM '{{ file_path }}\{{ run_date }}\cust_mo_snap.parquet' AS cust
    LEFT JOIN '{{ file_path }}\{{ run_date }}\indrl_sectr_mo_snap.parquet' AS indrl
        ON cust.indrl_sectr_cd = indrl.indrl_sectr_cd
    LEFT JOIN '{{ file_path }}\{{ run_date }}\instutnl_cust_mo_snap.parquet' AS inst
        ON cust.cust_id = inst.cust_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\indiv_cust_mo_snap.parquet' AS ind
        ON cust.cust_id = ind.cust_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
        ON cust.cust_id = acct.prmry_cust_id
    LEFT JOIN (
        SELECT DISTINCT acct_id, bnm_econmc_sectr
        FROM '{{ file_path }}\{{ run_date }}\ln_acct_mo_snap.parquet'
    ) AS loans
        ON acct.acct_id = loans.acct_id
```

---

## financial_performance.sql.j2

**Path:** `base\financial_performance.sql.j2`

**File name:** `financial_performance.sql.j2`

```sql
SELECT
    acct_id:        fin.acct_id,
    int_incm:       fin.int_incm_globl_amt,
    non_int_exp:    fin.int_exp_globl_amt,
    int_incm:       fin.non_int_incm_globl_amt,
    non_int_exp:    fin.non_int_exp_globl_amt,
FROM '{{ file_path }}\{{ run_date }}\mo_acct_incm_exp.parquet' AS fin
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_ftp_dtl.parquet' AS ftp
        ON fin.acct_id = ftp.acct_id
```

---

## impairment_mfrs9.sql.j2

**Path:** `base\impairment_mfrs9.sql.j2`

**File name:** `impairment_mfrs9.sql.j2`

```sql
SELECT
    acct_id:                impar.acct_id,
    frs_staging:            impar.impar_stage_cd,
    impar_dt:               impar.stage3_fst_clasfied_dt,
    stage_rsn:              impar.stage_rsn,
    frs_ecl_opng:           scty.ecl_opng_globl_amt,
    frs_ecl_clsg:           scty.ecl_clsg_globl_amt,
    frs_ecl_chrgd:          scty.ecl_chrgd_globl_amt_ftm,
    frs_ecl_chrgd_fy:       scty.ecl_chrgd_globl_amt_fy,
    frs_ecl_wrt_bk:         scty.ecl_wrt_bk_globl_amt_ftm,
    frs_ecl_wrt_bk_fy:      scty.ecl_wrt_bk_globl_amt_fy,
    frs_wrt_off:            scty.ecl_wrt_off_globl_amt_ftm,
    frs_wrt_off_fy:         scty.ecl_wrt_off_globl_amt_fy,
    frs_eir:                scty.eir_adj_globl_amt,
    frs_eir_ftm:            scty.eir_adj_globl_amt_ftm,
    frs_eir_fy:             scty.eir_adj_globl_amt_fy,
    frs_eir_opng:           scty.eir_adj_opng_globl_amt,
    frs_ead:                scty.expsr_at_dflt_globl_amt,
    frs_int_uwi_opng:       scty.int_uwi_opng_globl_amt,
    frs_int_uwi_clsg:       scty.int_uwi_clsg_globl_amt,
    frs_int_uwi_chrgd:      scty.int_uwi_chrgd_globl_amt_ftm,
    frs_int_uwi_chrgd_fy:   scty.int_uwi_chrgd_globl_amt_fy,
    frs_int_uwi_wrt_bk:     scty.int_uwi_wrt_bk_globl_amt_ftm,
    frs_int_uwi_wrt_bk_fy:  scty.int_uwi_wrt_bk_globl_amt_fy,
    frs_int_uwi_wrt_off:    scty.int_uwi_wrt_off_globl_amt_ftm,
    frs_int_uwi_wrt_off_fy: scty.int_uwi_wrt_off_globl_amt_fy,
FROM '{{ file_path }}\{{ run_date }}\acct_impar_ases_mo_snap.parquet' AS impar
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_scty_clas_prvsn.parquet' AS scty
        ON impar.acct_id = scty.acct_id
```

---

## loan_pricing_terms.sql.j2

**Path:** `base\loan_pricing_terms.sql.j2`

**File name:** `loan_pricing_terms.sql.j2`

```sql
SELECT
    acct_id:            acct.acct_id,
    cur_gross_rate:     acct.cur_grs_rt,
    adjustable_type_cd: acct.int_type_cd,
    jnt_acct_ind:       acct.jnt_acct_ind,
    inst_amt:           loans.instalment_amt,
    pmt_freq:           loans.pmt_freq,
    pmt_freq_mult:      loans.pmt_freq_per,
    pmt_due_dt:         loans.pmt_due_dt,
    first_pmt_duedt:    loans.fst_pmt_due_dt,
    base_rate:          loans.int_base_rt,
    margin_gross:       loans.int_sprd,
    repymt_opt:         loans.repymt_opt,
FROM '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\ln_acct_mo_snap.parquet' AS loans
        ON acct.acct_id = loans.acct_id
```

---

## origination_underwriting.sql.j2

**Path:** `base\origination_underwriting.sql.j2`

**File name:** `origination_underwriting.sql.j2`

```sql
SELECT
    acct_id:        acct.acct_id,
    aa_aprvd_dt:    acct.aa_aprvd_dt,
    aa_number:      los.aa_num,
    apprvl_dt:      los.apprvl_dt,
    dsr_ratio:      los.dsr_ratio,
    dsr_rng:
        CASE
            WHEN los.dsr_ratio > 100 THEN '>100%'
            WHEN los.dsr_ratio > 95  THEN '>95 to <=100%'
            WHEN los.dsr_ratio > 90  THEN '>90 to <=95%'
            WHEN los.dsr_ratio > 85  THEN '>85 to <=90%'
            WHEN los.dsr_ratio > 80  THEN '>80 to <=85%'
            WHEN los.dsr_ratio > 75  THEN '>75 to <=80%'
            WHEN los.dsr_ratio > 70  THEN '>70 to <=75%'
            WHEN los.dsr_ratio > 65  THEN '>65 to <=70%'
            WHEN los.dsr_ratio > 60  THEN '>60 to <=65%'
            WHEN los.dsr_ratio > 55  THEN '>55 to <=60%'
            WHEN los.dsr_ratio > 50  THEN '>50 to <=55%'
            WHEN los.dsr_ratio > 45  THEN '>45 to <=50%'
            WHEN los.dsr_ratio > 40  THEN '>40 to <=45%'
            WHEN los.dsr_ratio > 0   THEN '<=40%'
            ELSE 'Not Populated'
        END
    mrgn_of_advn:   los.mrgn_of_advn,
    cash_price:     los.pur_prc,
    crd_appl_type:  los.crd_appl_type,
    tot_lmt_crd:    los.tot_lmt_crd,
    score_val:      los.score_val,
    score_ratg:     los.score_ratg,
    score_dt:       los.score_dt,
    scrcrd_id:      los.scrcrd_id,
FROM '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\dv_ln_orig.parquet' AS los
        ON acct.acct_id = los.acct_id
```

---

## repayment_behaviour.sql.j2

**Path:** `base\repayment_behaviour.sql.j2`

**File name:** `repayment_behaviour.sql.j2`

```sql
SELECT
    acct_id:            acct.acct_id,
    npl_dt:             acct.npl_dt,
    npl_ind:            acct.npl_ind,
    mia:                acct.mth_in_arers,
    mia_inst:           acct.mth_in_arers_inst,
    amt_due_inst:       acct.total_amount_due_inst,
    mia_int:            acct.mth_in_arers_int,
    amt_due_int:        acct.total_amount_due_int,
    total_amount_due:   acct.total_amount_due,
    sma_ind:            acct.spl_mention_acct_ind,
    akpk_ind:           acct.akpk_ind,
    rschdd_ind:         acct.rschdd_ind,
    restructured_ind:   acct.restructured_ind,
    remv_rstrcd_ind:    acct.remv_rstrcd_ind,
    remv_rstrcd_dt:     acct.remv_rstrcd_dt,
    remv_rschd_ind:     acct.remv_rschd_ind,
    remv_rschd_dt:      acct.remv_rschd_dt,
    fst_dbtful_dt:      acct.fst_dbtful_dt,
    cag_ind:            acct.cag_ind,
    wrt_off_ind:        wrt.wrt_off_ind,
FROM '{{ file_path }}\{{ run_date }}\ln_acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\wrt_off_dtl.parquet' AS wrt
        ON acct.acct_id = wrt.acct_id
```

---

## cards_behaviour.sql.j2

**Path:** `products\cards_behaviour.sql.j2`

**File name:** `cards_behaviour.sql.j2`

```sql
SELECT
    acct_id:        acct_id,
    blk_cd:         blk_cd,
    blk_desc:       blk_desc,
    blk_dt:         blk_dt,
    alt_blk_cd:     alt_blk_cd,
    alt_blk_desc:   alt_blk_desc,
    alt_blk_dt:     alt_blk_dt,
    bhvral_scr:     bhvral_scr,
    bhvral_scr_dt:  bhvral_scr_dt,
    card_expn_dt:   card_expn_dt,
FROM '{{ file_path }}\{{ run_date }}\card_acct_mo_snap.parquet'
```

---

## hire_purchase.sql.j2

**Path:** `products\hire_purchase.sql.j2`

**File name:** `hire_purchase.sql.j2`

```sql
SELECT
    acct_id:        hp.acct_id,
    veh_mfr:        hp.veh_mfr,
    veh_type:       hp.veh_type,
    invc_prc:       hp.invc_prc,
    mdl_desc:       hp.mdl_desc,
    mrgn_of_advn:   (lim.cr_lmt_appr_globl_amt / hp.invc_prc) * 100.0
    moa_rgn:
        CASE
            WHEN mrgn_of_advn > 90 THEN '>90%'
            WHEN mrgn_of_advn > 80 THEN '>80 to <=90%'
            WHEN mrgn_of_advn > 70 THEN '>70 to <=80%'
            WHEN mrgn_of_advn > 60 THEN '>60 to <=70%'
            WHEN mrgn_of_advn > 50 THEN '>50 to <=60%'
            WHEN mrgn_of_advn > 0  THEN '<=50%'
            ELSE 'No Info'
        END
FROM '{{ file_path }}\{{ run_date }}\hp_acct.parquet' AS hp
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_lmt.parquet' AS lim
        ON hp.acct_id = lim.acct_id
```

---

## properties.sql.j2

**Path:** `products\properties.sql.j2`

**File name:** `properties.sql.j2`

```sql
SELECT
    me_dt:                          acct.me_dt,
    acct_num:                       acct.lsx_ext_sys_acct_num,
    state:                          prop.state,
    state_desc:                     states.entry_name,
    prop_type:                      prop_type.entry_name,
    prop_desc:
        CASE
            WHEN prop_type.entry_name NOT IN (
                'Terrace House',
                'Semi-Detached House',
                'Detached House',
                'Flat/Apartment Unit',
                'Condominium Unit'
            )
                THEN 'Others'
            ELSE prop_type.entry_name
        END,
    title_type:                     title.entry_name,
    mukim_type:                     mukim.entry_name,
    district:                       district.entry_name,
    land_usage:                     land_use.entry_name,
    prop_usage:                     prop_use.entry_name,
    postcode:                       prop.postcode,
    land_area:                      prop.land_area,
    land_area_uom:                  prop.land_area_uom,
    builtup_area:                   prop.builtup_area,
    builtup_area_uom:               prop.builtup_area_uom,
    abandoned_project:              prop.abandoned_project,
    property_completed_flag:        prop.property_completed_flag,
    property_well_developed_flag:   prop.property_well_developed_flag,
    snp:                            prop.sale_purchase_value,
    cmv:                            prop.sale_purchase_value
FROM '{{ file_path }}\{{ run_date }}\mbb_cms_account.parquet' AS acct
    INNER JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_limit_sec_map.parquet' AS lim
        ON acct.cms_lsp_appr_lmts_id = lim.cms_lsp_appr_lmts_id
    INNER JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_sec_property.parquet' AS prop
        ON  lim.cms_collateral_id = prop.cms_collateral_id
        AND prop.source_id = '111'
        AND prop.status = 'ACTIVE'
    INNER JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_standard_code.parquet' AS states
        ON  states.entry_code = prop.state
        AND states.country = 'MY'
        AND states.category_name = 'State'
    INNER JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_standard_code.parquet' AS prop_type
        ON  prop_type.entry_code = prop.property_type
        AND prop_type.country = 'MY'
        AND prop_type.category_name = 'Property Type'
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_standard_code.parquet' AS title
        ON  title.entry_code = prop.title_type
        AND title.category_name = 'Title Type'
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_standard_code.parquet' AS mukim
        ON  mukim.entry_code = prop.mukim
        AND mukim.category_name = 'Mukim'
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_standard_code.parquet' AS district
        ON  district.entry_code = prop.district
        AND district.category_name = 'District'
        AND district.country = prop.security_location
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_standard_code.parquet' AS prop_use
        ON  prop_use.entry_code = prop.property_usage
        AND prop_use.category_name = 'Property Usage'
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mbb_cms_standard_code.parquet' AS land_use
        ON  land_use.entry_code = prop.category_of_land_use
        AND land_use.category_name = 'Category of Land Use'
ORDER BY acct_num
;
```

---

## auto.sql.j2

**Path:** `vintage\auto.sql.j2`

**File name:** `auto.sql.j2`

```sql
SELECT
    me_dt:          acct.me_dt
    acct_id:        acct.acct_id,
    booking:        STRFTIME(acct.acct_opnd_dt, '%Y-%m'),
    yr:             STRFTIME(acct.acct_opnd_dt, '%Y'),
    mob:            DATEDIFF('month', acct.acct_opnd_dt, acct.me_dt) + 1,
    gil:
        IF(
            impar.impar_stage_cd = 'STAGE3',
            bal.bal_outst_globl_amt - sec.int_uwi_opng_globl_amt + sec.eir_adj_globl_amt,
            - sec.int_uwi_opng_globl_amt
        ) / NULLIF(bal.bal_outst_globl_amt - sec.int_uwi_opng_globl_amt + sec.eir_adj_globl_amt, 0),
    applim_rng:
        CASE
            WHEN limits.cr_lmt_appr_globl_amt >= 1_000_000 THEN '>=1mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 500_000   THEN '>=500k-1mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 300_000   THEN '>=300k-500k'
            WHEN limits.cr_lmt_appr_globl_amt >= 200_000   THEN '>=200k-300k'
            WHEN limits.cr_lmt_appr_globl_amt >= 100_000   THEN '>=100k-200k'
            WHEN limits.cr_lmt_appr_globl_amt >= 50_000    THEN '>=50k-100k'
            WHEN limits.cr_lmt_appr_globl_amt >= 30_000    THEN '>=30k-50k'
            WHEN limits.cr_lmt_appr_globl_amt >= 10_000    THEN '>=10k-30k'
            WHEN limits.cr_lmt_appr_globl_amt > 0          THEN '<10k'
            ELSE 'No Info'
        END
FROM '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_bal.parquet' AS bal
        ON acct.acct_id = bal.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_scty_clas_prvsn.parquet' AS sec
        ON acct.acct_id = sec.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\acct_impar_ases_mo_snap.parquet' AS impar
        ON acct.acct_id = sec.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_lmt.parquet'AS limits
        ON loans.acct_id = limits.acct_id
WHERE acct.acct_opnd_dt > DATE '2019-12-31'
  AND acct.ln_of_bus_id IN ('Auto', 'Auto Finance')
  AND DATEDIFF('month', acct.acct_opnd_dt, acct.me_dt) > 0
  AND bal.bal_outst_globl_amt > 0
  AND acct.acct_opnd_dt IS NOT NULL
```

---

## cards.sql.j2

**Path:** `vintage\cards.sql.j2`

**File name:** `cards.sql.j2`

```sql
SELECT
    me_dt:          acct.me_dt,
    acct_id:        acct.acct_id,
    booking:        STRFTIME(acct.acct_opnd_dt, '%Y-%m'),
    yr:             STRFTIME(acct.acct_opnd_dt, '%Y'),
    mob:            DATEDIFF('month', acct.acct_opnd_dt, acct.me_dt),
    gil:
        IF(
            impar.impar_stage_cd = 'STAGE3',
            bal.bal_outst_globl_amt - sec.int_uwi_opng_globl_amt + sec.eir_adj_globl_amt,
            - sec.int_uwi_opng_globl_amt
        ) / NULLIF(bal.bal_outst_globl_amt - sec.int_uwi_opng_globl_amt + sec.eir_adj_globl_amt, 0),
FROM '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_bal.parquet' AS bal
        ON acct.acct_id = bal.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_scty_clas_prvsn.parquet' AS sec
        ON acct.acct_id = sec.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\acct_impar_ases_mo_snap.parquet' AS impar
        ON acct.acct_id = sec.acct_id
WHERE acct.acct_opnd_dt > DATE '2017-12-31'
  AND acct.ln_of_bus_id IN ('Credit Cards', 'Cards')
  AND acct.acct_sts IN ('ACTIVE', 'INACTIVE ACCOUNT', 'TRANSFERRED ACCOUNT')
  AND bal.bal_outst_globl_amt > 0
  AND DATEDIFF('month', acct.acct_opnd_dt, acct.me_dt) > 0
```

---

## mortgage.sql.j2

**Path:** `vintage\mortgage.sql.j2`

**File name:** `mortgage.sql.j2`

```sql
SELECT
    me_dt:          acct.me_dt,
    acct_id:        acct.acct_id,
    booking:        STRFTIME(acct.acct_opnd_dt, '%Y-%m'),
    yr:             STRFTIME(acct.acct_opnd_dt, '%Y'),
    mob:            DATEDIFF('month', acct.acct_opnd_dt, acct.me_dt),
    gil:
        IF(
            impar.impar_stage_cd = 'STAGE3',
            bal.bal_outst_globl_amt - sec.int_uwi_opng_globl_amt + sec.eir_adj_globl_amt,
            - sec.int_uwi_opng_globl_amt
        ) / NULLIF(bal.bal_outst_globl_amt - sec.int_uwi_opng_globl_amt + sec.eir_adj_globl_amt, 0),
    applim_rng:
        CASE
            WHEN limits.cr_lmt_appr_globl_amt >= 5_000_000 THEN '>=5mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 4_000_000 THEN '>=4mil-5mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 3_000_000 THEN '>=3mil-4mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 2_000_000 THEN '>=2mil-3mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 1_000_000 THEN '>=1mil-2mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 500_000   THEN '>=500k-1mil'
            WHEN limits.cr_lmt_appr_globl_amt >= 400_000   THEN '>=400k-500k'
            WHEN limits.cr_lmt_appr_globl_amt >= 300_000   THEN '>=300k-400k'
            WHEN limits.cr_lmt_appr_globl_amt >= 200_000   THEN '>=200k-300k'
            WHEN limits.cr_lmt_appr_globl_amt >= 100_000   THEN '>=100k-200k'
            WHEN limits.cr_lmt_appr_globl_amt > 0          THEN '<100k'
            ELSE 'No Info'
        END
    amrt_term:
        IF(loans.ln_term.TRIM()::INTEGER > 60, loans.ln_term.TRIM()::INTEGER / 12, NULL),
    tenure_rng:
        CASE
            WHEN amrt_term > 40 THEN '>40'
            WHEN amrt_term > 35  THEN '>35 to <=40'
            WHEN amrt_term > 30  THEN '>30 to <=35'
            WHEN amrt_term > 25  THEN '>25 to <=30'
            WHEN amrt_term > 20  THEN '>20 to <=25'
            WHEN amrt_term > 15  THEN '>15 to <=20'
            WHEN amrt_term > 10  THEN '>10 to <=15'
            WHEN amrt_term > 5  THEN '>5 to <=10'
            WHEN amrt_term > 0   THEN '<=5'
            ELSE 'No Info'
        END,
    released_flag:  IF(loans.fnl_rlse_dt IS NULL, 'PARTIAL RELEASE', 'FULLY RELEASE')
    ltv_per:    risk.ltv_ratio * 100,
    ltv_rng:
        CASE
            WHEN ltv_per > 90 THEN '>90%'
            WHEN ltv_per > 80 THEN '>80 to <=90%'
            WHEN ltv_per > 70 THEN '>70 to <=80%'
            WHEN ltv_per > 60 THEN '>60 to <=70%'
            WHEN ltv_per > 50 THEN '>50 to <=60%'
            WHEN ltv_per > 0 THEN '<=50%'
            WHEN released_flag = 'PARTIAL RELEASE' THEN 'Progressive'
            ELSE 'No Info'
        END
FROM '{{ file_path }}\{{ run_date }}\acct_mo_snap.parquet' AS acct
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_bal.parquet' AS bal
        ON acct.acct_id = bal.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_scty_clas_prvsn.parquet' AS sec
        ON acct.acct_id = sec.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\acct_impar_ases_mo_snap.parquet' AS impar
        ON acct.acct_id = sec.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\ln_acct_mo_snap.parquet' AS loans
        on acct.acct_id = loans.acct_id
    LEFT JOIN '{{ file_path }}\{{ run_date }}\mo_acct_risk_mtrc.parquet' AS risk
        on acct.acct_id = loans.acct_id
WHERE acct.acct_opnd_dt > DATE '2017-12-31'
  AND acct.ln_of_bus_id IN ('Credit Cards', 'Cards')
  AND acct.acct_sts IN ('ACTIVE', 'INACTIVE ACCOUNT', 'TRANSFERRED ACCOUNT')
  AND bal.bal_outst_globl_amt > 0
  AND DATEDIFF('month', acct.acct_opnd_dt, acct.me_dt) > 0
```

---

