SELECT
     A.ME_DT,
     A.LSX_EXT_SYS_ACCT_NUM AS ACCT,
     C.STATE AS STATE ,
     D.ENTRY_NAME AS STATE_DESC,
     E.ENTRY_NAME AS PROP_TYPE,
     CASE
     WHEN E.ENTRY_NAME NOT IN ('Terrace House','Semi-Detached House','Detached House','Flat/Apartment Unit','Condominium Unit') THEN 'Others'
     ELSE E.ENTRY_NAME
     END  AS PROP_DESC,
     F.ENTRY_NAME AS TITLE_TYPE,
     G.ENTRY_NAME AS MUKIM_TYPE,
     H.ENTRY_NAME AS DISTRICT,
     K.ENTRY_NAME AS LAND_USAGE,
     I.ENTRY_NAME AS PROP_USAGE,
     --J.ENTRY_NAME AS DEVELOPER,
     POSTCODE,
     LAND_AREA,
     LAND_AREA_UOM,
     BUILTUP_AREA,
     BUILTUP_AREA_UOM,
     --PROPERTY_ADDRESS,
     ABANDONED_PROJECT,
     PROPERTY_COMPLETED_FLAG,
     PROPERTY_WELL_DEVELOPED_FLAG,
     C.SALE_PURCHASE_VALUE AS SNP ,
     C.CMV
     --SUM(C.SALE_PURCHASE_VALUE) AS SNP ,
     --SUM(C.CMV) AS CMV
FROM  MY_EPRD2_VR_CDM.MBB_CMS_ACCOUNT A

INNER JOIN (
     SELECT
          CMS_COLLATERAL_ID
          ,CMS_LSP_APPR_LMTS_ID
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_LIMIT_SEC_MAP
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28') B
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731') B
ON A. CMS_LSP_APPR_LMTS_ID = B.CMS_LSP_APPR_LMTS_ID

INNER  JOIN (
     SELECT
          CMS_COLLATERAL_ID
          ,PROPERTY_TYPE
          ,PROPERTY_USAGE
          ,STATE
          ,TITLE_TYPE
          ,MUKIM
          ,DISTRICT
          ,CATEGORY_OF_LAND_USE
--          ,DEVELOPER_NAME
          ,SECURITY_LOCATION
          ,SALE_PURCHASE_VALUE
          ,POSTCODE
          ,LAND_AREA
          ,LAND_AREA_UOM
          ,BUILTUP_AREA
          ,BUILTUP_AREA_UOM
--          ,PROPERTY_ADDRESS
          ,ABANDONED_PROJECT
          ,PROPERTY_COMPLETED_FLAG
          ,PROPERTY_WELL_DEVELOPED_FLAG
          ,CMV
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_SEC_PROPERTY
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     AND SOURCE_ID ='111'
     AND STATUS ='ACTIVE' ) C
ON B. CMS_COLLATERAL_ID = C. CMS_COLLATERAL_ID

INNER JOIN (
     SELECT
          ENTRY_CODE
          ,ENTRY_NAME
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     AND COUNTRY='MY'
     AND CATEGORY_NAME ='State') D
ON D.ENTRY_CODE = C.STATE

INNER JOIN (
     SELECT
          ENTRY_CODE
          ,ENTRY_NAME
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     AND COUNTRY='MY'
     AND CATEGORY_NAME ='Property Type') E
ON E.ENTRY_CODE = C.PROPERTY_TYPE

LEFT JOIN (
     SELECT
          entry_code
          ,entry_name
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     and category_name = 'Title Type') F
ON F.ENTRY_CODE = C.TITLE_TYPE

LEFT JOIN (
     SELECT
          entry_code
          ,entry_name
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     and category_name = 'Mukim') G
ON G.ENTRY_CODE = C.MUKIM

LEFT JOIN (
     SELECT
          entry_code
          ,entry_name
          ,COUNTRY
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     and category_name = 'District') H
ON H.ENTRY_CODE = C.DISTRICT
and H.COUNTRY=C.SECURITY_LOCATION

LEFT JOIN (
     SELECT
          entry_code
          ,entry_name
     FROM MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     and category_name = 'Property Usage') I
ON I.ENTRY_CODE = C.PROPERTY_USAGE

-- LEFT JOIN (
-- SELECT entry_code, entry_name
-- FROM  MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
-- WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
-- and category_name = 'Developer Name') J
-- ON F.ENTRY_CODE = C.DEVELOPER_NAME

LEFT JOIN (
     SELECT
          entry_code
          ,entry_name
     FROM  MY_EPRD2_VR_CDM.MBB_CMS_STANDARD_CODE
--     WHERE Start_Date between '2025-02-01' and '2025-02-28'
--     AND End_Date between '2025-02-01' and '2025-02-28'
     WHERE cast(ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
     and category_name = 'Category of Land Use') K

ON K.ENTRY_CODE = C.CATEGORY_OF_LAND_USE
--WHERE Start_Date between '2025-02-01' and '2025-02-28'
--AND End_Date between '2025-02-01' and '2025-02-28'
WHERE cast(A.ME_DT as date format 'yyyymmdd') (char(8)) = '20260731'
--and STATUS_MAP='ACTIVE'
order by acct asc;





SELECT
    A.me_dt,
    A.lsx_ext_sys_acct_num          AS acct,
    C.state                         AS state,
    D.entry_name                    AS state_desc,
    E.entry_name                    AS prop_type,
    CASE
        WHEN E.entry_name NOT IN (
            'Terrace House',
            'Semi-Detached House',
            'Detached House',
            'Flat/Apartment Unit',
            'Condominium Unit'
        )
            THEN 'Others'
        ELSE E.entry_name
    END                             AS prop_desc,
    F.entry_name                    AS title_type,
    G.entry_name                    AS mukim_type,
    H.entry_name                    AS district,
    K.entry_name                    AS land_usage,
    I.entry_name                    AS prop_usage,
    postcode,
    land_area,
    land_area_uom,
    builtup_area,
    builtup_area_uom,
    abandoned_project,
    property_completed_flag,
    property_well_developed_flag,
    C.sale_purchase_value           AS snp,
    C.cmv
FROM my_eprd2_vr_cdm.mbb_cms_account AS A
    INNER JOIN (
        SELECT cms_collateral_id, cms_lsp_appr_lmts_id
        FROM my_eprd2_vr_cdm.mbb_cms_limit_sec_map
    ) AS B
        ON A.cms_lsp_appr_lmts_id = B.cms_lsp_appr_lmts_id
    INNER JOIN (
        SELECT
            cms_collateral_id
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
            cmv
        FROM my_eprd2_vr_cdm.mbb_cms_sec_property
        WHERE source_id = '111'
        AND status = 'ACTIVE'
    ) AS C
        ON B.cms_collateral_id = C.cms_collateral_id
    INNER JOIN (
        SELECT entry_code, entry_name
        FROM my_eprd2_vr_cdm.mbb_cms_standard_code
        WHERE CAST(me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
          AND country = 'MY'
          AND category_name = 'State'
    ) AS D
        ON D.entry_code = C.state
    INNER JOIN (
        SELECT entry_code, entry_name
        FROM my_eprd2_vr_cdm.mbb_cms_standard_code
        WHERE CAST(me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
          AND country = 'MY'
          AND category_name ='Property Type'
    ) AS E
        ON E.entry_code = C.property_type
    LEFT JOIN (
        SELECT entry_code, entry_name
        FROM my_eprd2_vr_cdm.mbb_cms_standard_code
        WHERE CAST(me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
          AND category_name = 'Title Type'
    ) AS F
        ON F.entry_code = C.title_type
    LEFT JOIN (
        SELECT entry_code, entry_name
        FROM my_eprd2_vr_cdm.mbb_cms_standard_code
        WHERE CAST(me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
          AND category_name = 'Mukim'
    ) AS G
        ON G.entry_code = C.mukim
    LEFT JOIN (
        SELECT entry_code, entry_name, country
        FROM my_eprd2_vr_cdm.mbb_cms_standard_code
        WHERE CAST(me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
          AND category_name = 'District'
    ) AS H
        ON  H.entry_code = C.district
        AND H.country=C.security_location
    LEFT JOIN (
        SELECT entry_code, entry_name
        FROM my_eprd2_vr_cdm.mbb_cms_standard_code
        WHERE CAST(me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
        AND category_name = 'Property Usage'
    ) AS I
        ON I.entry_code = C.property_usage
    LEFT JOIN (
        SELECT entry_code, entry_name
        FROM  my_eprd2_vr_cdm.mbb_cms_standard_code
        WHERE CAST(me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
          AND category_name = 'Category of Land Use'
    ) AS K
        ON K.entry_code = C.category_of_land_use
WHERE CAST(a.me_dt AS DATE FORMAT 'yyyymmdd') (CHAR(8)) = '20260630'
ORDER BY acct ASC
;
