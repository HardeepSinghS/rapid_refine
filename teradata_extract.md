# Teradata Extracts for GCRS Loans

## acct_impar_ases_mo_snap.sql.j2

**Path:** `acct_impar_ases_mo_snap.sql.j2`

**File name:** `acct_impar_ases_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    impar_stage_cd,
    stage3_fst_clasfied_dt,
    stage_rsn,
    busn_segmt_id,
    ln_of_bus_id
FROM my_eprd2_vr_cdm.acct_impar_ases_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## acct_mo_snap.sql.j2

**Path:** `acct_mo_snap.sql.j2`

**File name:** `acct_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    acct_num,
    acct_opng_brnch_id,
    prmry_cust_id,
    prod_id,
    ln_of_bus_id,
    busn_segmt_id,
    fincg_type_cd,
    acct_sts,
    acct_clsd_ind,
    acct_clsd_dt,
    aa_aprvd_dt,
    acct_opnd_dt,
    maturity_dt,
    cur_grs_rt,
    int_type_cd,
    jnt_acct_ind,
    parnt_acct_id,
    acct_sub_type
FROM my_eprd2_vr_cdm.acct_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## brnch_mo_snap.sql.j2

**Path:** `brnch_mo_snap.sql.j2`

**File name:** `brnch_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    brnch_id,
    brnch_cd,
    brnch_name,
    brnch_type,
    zn_id,
    zn_name,
    st_id,
    st_name,
    rgn_id,
    rgn_name,
    busn_ctr_id,
    brnch_abbr_nm,
    brnch_rptg_nm,
    base_brnch_id,
    wlth_mgmt_ctr_id,
    brnch_cd_5d,
    wlth_mgmt_clus,
    base_brnch_grp
FROM my_eprd2_vr_cdm.brnch_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## busn_ctr.sql.j2

**Path:** `busn_ctr.sql.j2`

**File name:** `busn_ctr.sql.j2`

```sql
SELECT
    busn_ctr_id
FROM my_eprd2_vr_cdm.busn_ctr;
```

---

## card_acct_mo_snap.sql.j2

**Path:** `card_acct_mo_snap.sql.j2`

**File name:** `card_acct_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    blk_cd,
    blk_desc,
    blk_dt,
    alt_blk_cd,
    alt_blk_desc,
    alt_blk_dt,
    bhvral_scr,
    bhvral_scr_dt,
    card_expn_dt
FROM my_eprd2_vr_cdm.card_acct_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## ctry_mo_snap.sql.j2

**Path:** `ctry_mo_snap.sql.j2`

**File name:** `ctry_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    ctry_cd,
    ctry_id,
    ctry_name,
    iso_ctry_alp_2_cd,
    iso_ctry_num
FROM my_eprd2_vr_cdm.ctry_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## cust_edu_lvl_mo_snap.sql.j2

**Path:** `cust_edu_lvl_mo_snap.sql.j2`

**File name:** `cust_edu_lvl_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    edu_lvl_cd,
    edu_lvl_desc
FROM my_eprd2_vr_cdm.cust_edu_lvl_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## cust_geo_mo_snap.sql.j2

**Path:** `cust_geo_mo_snap.sql.j2`

**File name:** `cust_geo_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    cust_id,
    address_line_1,
    address_line_2,
    address_line_3,
    address_line_4,
    postcode,
    city_name,
    add_lst_main_dt,
    telephone_number_1,
    telephone_number_2,
    telephone_number_3,
    telephone_number_4,
    name_of_employer,
    emp_lst_main_dt,
    email_address
FROM my_eprd2_vr_cdm.cust_geo_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## cust_ln_pymt_tran.sql.j2

**Path:** `cust_ln_pymt_tran.sql.j2`

**File name:** `cust_ln_pymt_tran.sql.j2`

```sql
SELECT
    acct_id,
    pymt_dt
FROM my_eprd2_vr_cdm.cust_ln_pymt_tran
WHERE pymt_dt = DATE '{{ run_date }}'
;
```

---

## cust_mo_snap.sql.j2

**Path:** `cust_mo_snap.sql.j2`

**File name:** `cust_mo_snap.sql.j2`

```sql
SELECT
    cust_id,
    me_dt,
    cust_type,
    cntpty_type,
    cust_clas,
    cust_nm,
    gcif,
    cust_num,
    cust_rltnshp_strt_dt,
    cust_segmt,
    mkt_segmt,
    sub_mkt_segmt,
    sub_sub_mkt_segmt,
    new_ic_num,
    other_id,
    other_id_type,
    home_brnch_id,
    regd_ctry_cd,
    perm_ctry_cd,
    staff_ind,
    active_ind,
    cust_shrt_nm,
    fin_inst_grp_ind,
    indrl_sectr_cd,
    bnm_asgn_num,
    bkrpt_ind,
    other_id_2,
    other_id_type_2,
    customer_type_code,
    ucif_cust_num,
    mgisc_cd,
    pdpa_marketg_consent
FROM my_eprd2_vr_cdm.cust_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## cust_ocptn_sectr_mo_snap.sql.j2

**Path:** `cust_ocptn_sectr_mo_snap.sql.j2`

**File name:** `cust_ocptn_sectr_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    ocptn_sectr_cd,
    ocptn_sectr_desc
FROM my_eprd2_vr_cdm.cust_ocptn_sectr_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## cust_risk_rt_mo_snap.sql.j2

**Path:** `cust_risk_rt_mo_snap.sql.j2`

**File name:** `cust_risk_rt_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    cust_id,
    risk_grade_prcn
FROM my_eprd2_vr_cdm.cust_risk_rt_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## cust_smep_mo_snap.sql.j2

**Path:** `cust_smep_mo_snap.sql.j2`

**File name:** `cust_smep_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    rebase_ind,
    ucif_cust_id,
    ucif_cust_num,
    gcif_cust_num,
    cust_nm,
    sub_mkt_segmt_cd,
    sub_mkt_segmt,
    smep_tag
FROM my_eprd2_vr_cdm.cust_smep_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## dv_ln_orig.sql.j2

**Path:** `dv_ln_orig.sql.j2`

**File name:** `dv_ln_orig.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    aa_num,
    acct_num,
    dsr_ratio,
    mrgn_of_advn,
    pur_prc,
    score_val,
    score_ratg,
    score_dt,
    crd_appl_type,
    apprvl_dt,
    tot_lmt_crd,
    scrcrd_id
FROM my_eprd2_vr_cdm.dv_ln_orig
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## emp_type_mo_snap.sql.j2

**Path:** `emp_type_mo_snap.sql.j2`

**File name:** `emp_type_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    emp_type_cd,
    emp_type_desc,
    emp_type_lvl0_desc,
    emp_type_lvl1_desc,
    emp_type_lvl2_desc,
    emp_type_lvl3_desc
FROM my_eprd2_vr_cdm.emp_type_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## fincg_type.sql.j2

**Path:** `fincg_type.sql.j2`

**File name:** `fincg_type.sql.j2`

```sql
SELECT
    fincg_type_cd,
    fincg_type_desc
FROM my_eprd2_vr_cdm.fincg_type;
```

---

## grp_cust.sql.j2

**Path:** `grp_cust.sql.j2`

**File name:** `grp_cust.sql.j2`

```sql

SELECT
    grp_cust_id,
    grp_gcif,
    grp_cust_name
FROM my_eprd2_vr_cdm.grp_cust
;
```

---

## hp_acct.sql.j2

**Path:** `hp_acct.sql.j2`

**File name:** `hp_acct.sql.j2`

```sql
WITH
	base AS (
		SELECT DISTINCT
			acct_id,
			veh_type,
			veh_mfr,
			invc_prc,
			mdl_desc,
			ROW_NUMBER() OVER (
				PARTITION BY acct_id
				ORDER BY
					CASE
						WHEN veh_mfr = 'NO DESCRIPTION' THEN 1
						ELSE 0
					END,
					veh_mfr
			) AS row_num
		FROM my_eprd2_vr_cdm.hp_acct
	)
SELECT
	acct_id,
	veh_type,
	veh_mfr,
	invc_prc,
	mdl_desc
FROM base
WHERE row_num = 1
;
```

---

## indiv_cust_mo_snap.sql.j2

**Path:** `indiv_cust_mo_snap.sql.j2`

**File name:** `indiv_cust_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    cust_id,
    dt_of_birth,
    gndr,
    ntlty,
    mrtl_sts,
    ethinicity,
    edu_lvl_cd,
    emplyr_nm,
    emp_type_cd,
    ocptn_sectr_cd,
    cust_ocptn_cd,
    cust_ocptn,
    cust_mo_incm_rng,
    estmtd_mo_net_incm,
    estmtd_mo_grs_incm
FROM my_eprd2_vr_cdm.indiv_cust_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## indrl_sectr_mo_snap.sql.j2

**Path:** `indrl_sectr_mo_snap.sql.j2`

**File name:** `indrl_sectr_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    indrl_sectr_cd,
    indrl_sectr_desc,
    indrl_sectr_lvl0_cd,
    indrl_sectr_lvl0_desc,
    indrl_sectr_lvl1_cd,
    indrl_sectr_lvl1_desc,
    indrl_sectr_lvl2_cd,
    indrl_sectr_lvl2_desc,
    indrl_sectr_lvl3_cd,
    indrl_sectr_lvl3_desc,
    indrl_sectr_lvl4_cd,
    indrl_sectr_lvl4_desc,
    indrl_sectr_lvl5_cd,
    indrl_sectr_lvl5_desc,
    indrl_sectr_lvl6_cd,
    indrl_sectr_lvl6_desc
FROM my_eprd2_vr_cdm.indrl_sectr_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## instutnl_cust_mo_snap.sql.j2

**Path:** `instutnl_cust_mo_snap.sql.j2`

**File name:** `instutnl_cust_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    cust_id,
    grp_cust_id,
    natr_of_busn,
    orgn_estbld_dt,
    rel_mgr_id,
    trd_cust_grp_cd,
    trd_cust_sts,
    yr_of_in_opr
FROM my_eprd2_vr_cdm.instutnl_cust_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## ln_acct_mo_snap.sql.j2

**Path:** `ln_acct_mo_snap.sql.j2`

**File name:** `ln_acct_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    bnm_econmc_sectr,
    fst_rlse_dt,
    fnl_rlse_dt,
    ln_term,
    instalment_amt,
    npl_dt,
    npl_ind,
    dpd,
    mth_in_arers,
    mth_in_arers_inst,
    total_amount_due_inst,
    mth_in_arers_int,
    total_amount_due_int,
    fst_pmt_due_dt,
    pmt_due_dt,
    total_amount_due,
    spl_mention_acct_ind,
    akpk_ind,
    rschdd_ind,
    restructured_ind,
    remv_rstrcd_ind,
    remv_rstrcd_dt,
    remv_rschd_ind,
    remv_rschd_dt,
    regularised_dt_from_npl,
    fst_dbtful_dt,
    pmt_freq,
    pmt_freq_per,
    int_base_rt,
    int_sprd,
    repymt_opt,
    cag_ind
FROM my_eprd2_vr_cdm.ln_acct_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## ln_appl_mo_snap.sql.j2

**Path:** `ln_appl_mo_snap.sql.j2`

**File name:** `ln_appl_mo_snap.sql.j2`

```sql
SELECT
    appl_id,
    me_dt,
    aa_num,
    acct_id,
    acct_num,
    apprl_dt,
    facility_id,
    facility_num,
    ccpt_tag,
    business_channel,
    natr_of_appl,
    appl_sts,
    cury_cd,
    cr_lmt_appr_amt,
    acpt_dt,
    ent_cd,
    ccpt_sub_clas_cd,
    energy_src_cd,
    prod_type_cd,
    cust_id
FROM my_eprd2_vr_cdm.ln_appl_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mbb_cms_aa.sql.j2

**Path:** `mbb_cms_aa.sql.j2`

**File name:** `mbb_cms_aa.sql.j2`

```sql
SELECT
    me_dt,
    cms_lsp_lmt_profile_id,
    llp_le_id,
    llp_bca_ref_num,
    cms_bca_status,
    cms_orig_country,
    source_id
FROM my_eprd2_vr_cdm.mbb_cms_aa
WHERE me_dt = DATE '{{ run_date }}'
```

---

## mbb_cms_account.sql.j2

**Path:** `mbb_cms_account.sql.j2`

**File name:** `mbb_cms_account.sql.j2`

```sql
SELECT
    me_dt,
    lsx_ext_sys_acct_num,
    cms_lsp_appr_lmts_id
FROM my_eprd2_vr_cdm.mbb_cms_account
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mbb_cms_facility.sql.j2

**Path:** `mbb_cms_facility.sql.j2`

**File name:** `mbb_cms_facility.sql.j2`

```sql
SELECT
    me_dt,
    cms_lsp_appr_lmts_id,
    cms_limit_profile_id,
    lmt_id,
    source_id,
    lmt_prd_type_value,
    cms_limit_status,
    lmt_fac_type_value
FROM my_eprd2_vr_cdm.mbb_cms_facility
WHERE me_dt = DATE '{{ run_date }}'
```

---

## mbb_cms_limit_sec_map.sql.j2

**Path:** `mbb_cms_limit_sec_map.sql.j2`

**File name:** `mbb_cms_limit_sec_map.sql.j2`

```sql
SELECT
    me_dt,
    cms_lsp_appr_lmts_id,
    cms_collateral_id,
    status
FROM my_eprd2_vr_cdm.mbb_cms_limit_sec_map
WHERE me_dt = DATE '{{ run_date }}'
```

---

## mbb_cms_sec_marketable_sec.sql.j2

**Path:** `mbb_cms_sec_marketable_sec.sql.j2`

**File name:** `mbb_cms_sec_marketable_sec.sql.j2`

```sql
SELECT
    me_dt,
    cms_collateral_id,
    subtype_name,
    source_id,
    security_location,
    source_security_type,
    status,
    type_name
FROM my_eprd2_vr_cdm.mbb_cms_sec_marketable_sec
WHERE me_dt = DATE '{{ run_date }}'
```

---

## mbb_cms_sec_portfolio_item.sql.j2

**Path:** `mbb_cms_sec_portfolio_item.sql.j2`

**File name:** `mbb_cms_sec_portfolio_item.sql.j2`

```sql
SELECT
    me_dt,
    cms_collateral_id,
    item_id,
    no_of_units,
    unit_price_currency,
    unit_price,
    stock_exchange,
    ric,
    stock_code,
    isin_code,
    lead_manager,
    source_id,
    status,
    share_status,
    issuer_name
FROM my_eprd2_vr_cdm.mbb_cms_sec_portfolio_item
WHERE me_dt = DATE '{{ run_date }}'
```

---

## mbb_cms_sec_property.sql.j2

**Path:** `mbb_cms_sec_property.sql.j2`

**File name:** `mbb_cms_sec_property.sql.j2`

```sql
SELECT
    me_dt,
    cms_collateral_id,
    property_type,
    property_usage,
    state,
    title_type,
    mukim,
    district,
    category_of_land_use,
    security_location,
    sale_purchase_value,
    postcode,
    land_area,
    land_area_uom,
    builtup_area,
    builtup_area_uom,
    abandoned_project,
    property_completed_flag,
    property_well_developed_flag,
    cmv,
    source_id,
    status
FROM my_eprd2_vr_cdm.mbb_cms_sec_property
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mbb_cms_standard_code.sql.j2

**Path:** `mbb_cms_standard_code.sql.j2`

**File name:** `mbb_cms_standard_code.sql.j2`

```sql
SELECT
    me_dt,
    entry_code,
    entry_name,
    country,
    category_name
FROM my_eprd2_vr_cdm.mbb_cms_standard_code
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mercht.sql.j2

**Path:** `mercht.sql.j2`

**File name:** `mercht.sql.j2`

```sql
SELECT
    mercht_id,
    mercht_name,
    mercht_num,
    mercht_st_id,
    mercht_type
FROM my_eprd2_vr_cdm.mercht
;
```

---

## mo_acct_bal.sql.j2

**Path:** `mo_acct_bal.sql.j2`

**File name:** `mo_acct_bal.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    bal_outst_globl_amt
FROM my_eprd2_vr_cdm.mo_acct_bal
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mo_acct_ftp_dtl.sql.j2

**Path:** `mo_acct_ftp_dtl.sql.j2`

**File name:** `mo_acct_ftp_dtl.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    fund_cr_amt,
    fund_chrg_amt,
    net_int_incm_amt
FROM my_eprd2_vr_cdm.mo_acct_ftp_dtl
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mo_acct_incm_exp.sql.j2

**Path:** `mo_acct_incm_exp.sql.j2`

**File name:** `mo_acct_incm_exp.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    int_incm_globl_amt,
    int_exp_globl_amt,
    non_int_incm_globl_amt,
    non_int_exp_globl_amt
FROM my_eprd2_vr_cdm.mo_acct_incm_exp
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mo_acct_lmt.sql.j2

**Path:** `mo_acct_lmt.sql.j2`

**File name:** `mo_acct_lmt.sql.j2`

```sql
SELECT
    cal_dt,
    acct_id,
    cr_lmt_appr_globl_amt,
    cr_lmt_utilised_globl_amt,
    cr_lmt_drwg_globl_amt
FROM my_eprd2_vr_cdm.mo_acct_lmt
WHERE cal_dt = DATE '{{ run_date }}'
;
```

---

## mo_acct_risk_mtrc.sql.j2

**Path:** `mo_acct_risk_mtrc.sql.j2`

**File name:** `mo_acct_risk_mtrc.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    ln_of_bus_id,
    rtl_risk_grade,
    prbty_of_dflt,
    loss_gvn_dflt,
    expsr_at_dflt_globl_amt,
    rwa_aft_rmg_aft_scf_globl_amt,
    rwa_after_risk_mit_amt,
    exptd_loss_globl_amt,
    ltv_ratio,
    best_el_estmtd_globl_amt
FROM my_eprd2_vr_cdm.mo_acct_risk_mtrc
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mo_acct_scty_clas_prvsn.sql.j2

**Path:** `mo_acct_scty_clas_prvsn.sql.j2`

**File name:** `mo_acct_scty_clas_prvsn.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    ecl_opng_globl_amt,
    ecl_clsg_globl_amt,
    ecl_chrgd_globl_amt_ftm,
    ecl_chrgd_globl_amt_fy,
    ecl_wrt_bk_globl_amt_ftm,
    ecl_wrt_bk_globl_amt_fy,
    ecl_wrt_off_globl_amt_ftm,
    ecl_wrt_off_globl_amt_fy,
    eir_adj_globl_amt,
    eir_adj_globl_amt_ftm,
    eir_adj_globl_amt_fy,
    eir_adj_opng_globl_amt,
    expsr_at_dflt_globl_amt,
    int_uwi_opng_globl_amt,
    int_uwi_clsg_globl_amt,
    int_uwi_chrgd_globl_amt_ftm,
    int_uwi_chrgd_globl_amt_fy,
    int_uwi_wrt_bk_globl_amt_ftm,
    int_uwi_wrt_bk_globl_amt_fy,
    int_uwi_wrt_off_globl_amt_ftm,
    int_uwi_wrt_off_globl_amt_fy
FROM my_eprd2_vr_cdm.mo_acct_scty_clas_prvsn
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## mo_risk_mtrc_dtls.sql.j2

**Path:** `mo_risk_mtrc_dtls.sql.j2`

**File name:** `mo_risk_mtrc_dtls.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    SUM(undrw_globl_amt)    AS undrw_globl_amt,
    SUM(drw_globl_amt)      AS drw_globl_amt
FROM my_eprd2_vr_cdm.mo_risk_mtrc_dtls
WHERE me_dt = DATE '{{ run_date }}'
GROUP BY me_dt, acct_id
;
```

---

## prod_mo_snap.sql.j2

**Path:** `prod_mo_snap.sql.j2`

**File name:** `prod_mo_snap.sql.j2`

```sql
SELECT
    me_dt,
    prod_id,
    hiery_type,
    prod_cd,
    prod_desc,
    prod_level8_desc,
    prod_cd_level8,
    prod_level7_desc,
    prod_cd_level7,
    prod_level6_desc,
    prod_cd_level6,
    prod_level5_desc,
    prod_cd_level5,
    prod_level4_desc,
    prod_cd_level4,
    prod_level3_desc,
    prod_cd_level3,
    prod_level2_desc,
    prod_cd_level2,
    prod_level1_desc,
    prod_cd_level1,
    prod_level0_desc,
    prod_cd_level0,
    end_date,
    record_deleted_flag
FROM my_eprd2_vr_cdm.prod_mo_snap
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

## rgn.sql.j2

**Path:** `rgn.sql.j2`

**File name:** `rgn.sql.j2`

```sql
SELECT
    rgn_id,
    rgn_name,
    ctry_id
FROM my_eprd2_vr_cdm.rgn
;
```

---

## test.sql.j2

**Path:** `test.sql.j2`

**File name:** `test.sql.j2`

```sql
SELECT DISTINCT
    aa.me_dt,
    aa.cms_lsp_lmt_profile_id,
    aa.llp_le_id,
    aa.llp_bca_ref_num,
    aa.cms_bca_status,
    aa.cms_orig_country,
    aa.source_id,
    fac.me_dt,
    fac.cms_lsp_appr_lmts_id,
    fac.cms_limit_profile_id,
    fac.lmt_id,
    fac.source_id,
    fac.lmt_prd_type_value,
    fac.cms_limit_status,
    fac.lmt_fac_type_value,
    lim.me_dt,
    lim.cms_lsp_appr_lmts_id,
    lim.cms_collateral_id,
    lim.status,
    mkt.me_dt,
    mkt.cms_collateral_id,
    mkt.subtype_name,
    mkt.source_id,
    mkt.security_location,
    mkt.source_security_type,
    mkt.status,
    mkt.type_name,
    ptf.me_dt,
    ptf.cms_collateral_id,
    ptf.item_id,
    ptf.no_of_units,
    ptf.unit_price_currency,
    ptf.unit_price,
    ptf.stock_exchange,
    ptf.ric,
    ptf.stock_code,
    ptf.isin_code,
    ptf.lead_manager,
    ptf.source_id,
    ptf.status,
    ptf.share_status,
    ptf.issuer_name
FROM
    mbb_cms_aa AS aa
        JOIN mbb_cms_facility AS fac
            ON aa.cms_lsp_lmt_profile_id = fac.cms_limit_profile_id
        JOIN mbb_cms_limit_sec_map AS lim
            ON fac.cms_lsp_appr_lmts_id = lim.cms_lsp_appr_lmts_id
        JOIN mbb_cms_sec_marketable_sec AS mkt
            ON lim.cms_collateral_id = mkt.cms_collateral_id
        JOIN mbb_cms_sec_portfolio_item AS ptf
            ON mkt.cms_collateral_id = ptf.cms_collateral_id
WHERE lim.status IN ('I', 'U')
  AND mkt.status = 'ACTIVE'
  AND mkt.type_name = 'Marketable Securities'
  AND mkt.subtype_name IN (
        'Main Index - Local',
        'Main Index - Foreign',
        'Other Listed - Local',
        'Other Listed - Foreign'
    )
  AND aa.me_dt = '2026-07-31'
  AND fac.me_dt = '2026-07-31'
  AND lim.me_dt = '2026-07-31'
  AND mkt.me_dt = '2026-07-31'
  AND ptf.me_dt = '2026-07-31'
  AND fac.cms_limit_status = 'ACTIVE'
  AND aa.cms_bca_status IN (
        'APPROVED',
        'DISBURSED',
        'RENEWAL'
    )
```

---

## tran_type.sql.j2

**Path:** `tran_type.sql.j2`

**File name:** `tran_type.sql.j2`

```sql
SELECT
    tran_type_cd,
    tran_type_desc
FROM my_eprd2_vr_cdm.tran_type
;
```

---

## wrt_off_dtl.sql.j2

**Path:** `wrt_off_dtl.sql.j2`

**File name:** `wrt_off_dtl.sql.j2`

```sql
SELECT
    me_dt,
    acct_id,
    wrt_off_ind
FROM my_eprd2_vr_cdm.wrt_off_dtl
WHERE me_dt = DATE '{{ run_date }}'
;
```

---

