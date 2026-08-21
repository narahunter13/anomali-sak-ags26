-- Keterangan lengkap daftar anomali dapat dilihat di sini : http://s.bps.go.id/anomali_sakernas_ags26
-- Part 1: Groups A-E

WITH 

-- ==================== GROUP A ====================
anomali_A1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbli_value IS NOT NULL
   AND (mjj_kbli_value = 59111 OR mjj_kbli_value = 59121 OR mjj_kbli_value = 59131 OR mjj_kbli_value = 60311 OR (mjj_kbli_value >= 84111 AND mjj_kbli_value <= 84300) OR mjj_kbli_value = 85101 OR mjj_kbli_value = 85201 OR mjj_kbli_value = 85311 OR mjj_kbli_value = 85315 OR mjj_kbli_value = 85321 OR mjj_kbli_value = 85401 OR mjj_kbli_value = 85403 OR mjj_kbli_value = 85550 OR mjj_kbli_value = 85560 OR mjj_kbli_value = 86101 OR mjj_kbli_value = 86102 OR mjj_kbli_value = 86104 OR mjj_kbli_value = 87101 OR mjj_kbli_value = 87201 OR mjj_kbli_value = 87301 OR mjj_kbli_value = 88101 OR mjj_kbli_value = 88901 OR mjj_kbli_value = 91111 OR mjj_kbli_value = 91121 OR mjj_kbli_value = 91211 OR mjj_kbli_value = 91221)
   AND mjj_emprel_value IS NOT NULL
   AND mju_ins_value IS NOT NULL
   AND (mjj_emprel_value = 2 OR mjj_emprel_value = 3 OR mju_ins_value <> 1)
),

anomali_A2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbli_value IS NOT NULL
   AND (sjj_kbli_value = 59111 OR sjj_kbli_value = 59121 OR sjj_kbli_value = 59131 OR sjj_kbli_value = 60311 OR (sjj_kbli_value >= 84111 AND sjj_kbli_value <= 84300) OR sjj_kbli_value = 85101 OR sjj_kbli_value = 85201 OR sjj_kbli_value = 85311 OR sjj_kbli_value = 85315 OR sjj_kbli_value = 85321 OR sjj_kbli_value = 85401 OR sjj_kbli_value = 85403 OR sjj_kbli_value = 85550 OR sjj_kbli_value = 85560 OR sjj_kbli_value = 86101 OR sjj_kbli_value = 86102 OR sjj_kbli_value = 86104 OR sjj_kbli_value = 87101 OR sjj_kbli_value = 87201 OR sjj_kbli_value = 87301 OR sjj_kbli_value = 88101 OR sjj_kbli_value = 88901 OR sjj_kbli_value = 91111 OR sjj_kbli_value = 91121 OR sjj_kbli_value = 91211 OR sjj_kbli_value = 91221)
   AND sjj_emprel_value IS NOT NULL
   AND (sjj_emprel_value = 2 OR sjj_emprel_value = 3)
),

anomali_A3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbli_value IS NOT NULL
   AND (mpk_kbli_value = 59111 OR mpk_kbli_value = 59121 OR mpk_kbli_value = 59131 OR mpk_kbli_value = 60311 OR (mpk_kbli_value >= 84111 AND mpk_kbli_value <= 84300) OR mpk_kbli_value = 85101 OR mpk_kbli_value = 85201 OR mpk_kbli_value = 85311 OR mpk_kbli_value = 85315 OR mpk_kbli_value = 85321 OR mpk_kbli_value = 85401 OR mpk_kbli_value = 85403 OR mpk_kbli_value = 85550 OR mpk_kbli_value = 85560 OR mpk_kbli_value = 86101 OR mpk_kbli_value = 86102 OR mpk_kbli_value = 86104 OR mpk_kbli_value = 87101 OR mpk_kbli_value = 87201 OR mpk_kbli_value = 87301 OR mpk_kbli_value = 88101 OR mpk_kbli_value = 88901 OR mpk_kbli_value = 91111 OR mpk_kbli_value = 91121 OR mpk_kbli_value = 91211 OR mpk_kbli_value = 91221)
   AND mpk_status_value IS NOT NULL
   AND (mpk_status_value = 1 OR mpk_status_value = 2 OR mpk_status_value = 3 OR mpk_status_value = 7)
),

-- ==================== GROUP B ====================
anomali_B1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND (mjj_kbji_value = 1111 OR mjj_kbji_value = 1112 OR mjj_kbji_value = 2141 OR mjj_kbji_value = 2142 OR mjj_kbji_value = 2143 OR mjj_kbji_value = 2144 OR mjj_kbji_value = 2145 OR mjj_kbji_value = 2146 OR mjj_kbji_value = 2149 OR mjj_kbji_value = 2151 OR mjj_kbji_value = 2152 OR mjj_kbji_value = 2153 OR mjj_kbji_value = 2161 OR mjj_kbji_value = 2162 OR mjj_kbji_value = 2163 OR mjj_kbji_value = 2211 OR mjj_kbji_value = 2212 OR mjj_kbji_value = 2250 OR mjj_kbji_value = 2261 OR mjj_kbji_value = 2262 OR mjj_kbji_value = 2263 OR mjj_kbji_value = 2264 OR mjj_kbji_value = 2265 OR mjj_kbji_value = 2266 OR mjj_kbji_value = 2267 OR mjj_kbji_value = 2310 OR mjj_kbji_value = 2330 OR mjj_kbji_value = 2411 OR mjj_kbji_value = 2611 OR mjj_kbji_value = 2612 OR mjj_kbji_value = 2619 OR mjj_kbji_value = 2631 OR mjj_kbji_value = 2632 OR mjj_kbji_value = 2634)
   AND dem_edl_value IS NOT NULL
   AND dem_edl_value < 8
),

anomali_B2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND (sjj_kbji_value = 1111 OR sjj_kbji_value = 1112 OR sjj_kbji_value = 2141 OR sjj_kbji_value = 2142 OR sjj_kbji_value = 2143 OR sjj_kbji_value = 2144 OR sjj_kbji_value = 2145 OR sjj_kbji_value = 2146 OR sjj_kbji_value = 2149 OR sjj_kbji_value = 2151 OR sjj_kbji_value = 2152 OR sjj_kbji_value = 2153 OR sjj_kbji_value = 2161 OR sjj_kbji_value = 2162 OR sjj_kbji_value = 2163 OR sjj_kbji_value = 2211 OR sjj_kbji_value = 2212 OR sjj_kbji_value = 2250 OR sjj_kbji_value = 2261 OR sjj_kbji_value = 2262 OR sjj_kbji_value = 2263 OR sjj_kbji_value = 2264 OR sjj_kbji_value = 2265 OR sjj_kbji_value = 2266 OR sjj_kbji_value = 2267 OR sjj_kbji_value = 2310 OR sjj_kbji_value = 2330 OR sjj_kbji_value = 2411 OR sjj_kbji_value = 2611 OR sjj_kbji_value = 2612 OR sjj_kbji_value = 2619 OR sjj_kbji_value = 2631 OR sjj_kbji_value = 2632 OR sjj_kbji_value = 2634)
   AND dem_edl_value IS NOT NULL
   AND dem_edl_value < 8
),

anomali_B3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND (mpk_kbji_value = 1111 OR mpk_kbji_value = 1112 OR mpk_kbji_value = 2141 OR mpk_kbji_value = 2142 OR mpk_kbji_value = 2143 OR mpk_kbji_value = 2144 OR mpk_kbji_value = 2145 OR mpk_kbji_value = 2146 OR mpk_kbji_value = 2149 OR mpk_kbji_value = 2151 OR mpk_kbji_value = 2152 OR mpk_kbji_value = 2153 OR mpk_kbji_value = 2161 OR mpk_kbji_value = 2162 OR mpk_kbji_value = 2163 OR mpk_kbji_value = 2211 OR mpk_kbji_value = 2212 OR mpk_kbji_value = 2250 OR mpk_kbji_value = 2261 OR mpk_kbji_value = 2262 OR mpk_kbji_value = 2263 OR mpk_kbji_value = 2264 OR mpk_kbji_value = 2265 OR mpk_kbji_value = 2266 OR mpk_kbji_value = 2267 OR mpk_kbji_value = 2310 OR mpk_kbji_value = 2330 OR mpk_kbji_value = 2411 OR mpk_kbji_value = 2611 OR mpk_kbji_value = 2612 OR mpk_kbji_value = 2619 OR mpk_kbji_value = 2631 OR mpk_kbji_value = 2632 OR mpk_kbji_value = 2634)
   AND dem_edl_value IS NOT NULL
   AND dem_edl_value < 8
),

-- ==================== GROUP C ====================
anomali_C1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND dem_edl_value IS NOT NULL
   AND (dem_edl_value >= 4 AND dem_edl_value <= 12)
   AND (dem_edf_kd_value IS NULL OR dem_edf_kd_value = '')
),

anomali_C2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND dem_p1th_value IS NOT NULL
   AND dem_p1th_value = 1
   AND (dem_kdpl_x_value IS NULL OR dem_kdpl_x_value = '')
),

anomali_C3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_emprel_value IS NOT NULL
   AND (mjj_kbli_value IS NULL OR mjj_kbli_value = '')
),

anomali_C4 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_emprel_value IS NOT NULL
   AND (mjj_kbji_value IS NULL OR mjj_kbji_value = '')
),

anomali_C5 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjb_text_value IS NOT NULL
   AND sjb_text_value = 1
   AND (sjj_kbli_value IS NULL OR sjj_kbli_value = '')
),

anomali_C6 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjb_text_value IS NOT NULL
   AND sjb_text_value = 1
   AND (sjj_kbji_value IS NULL OR sjj_kbji_value = '')
),

anomali_C7 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_henti_value IS NOT NULL
   AND mpk_henti_value = 1
   AND (mpk_kbli_value IS NULL OR mpk_kbli_value = '')
),

anomali_C8 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_henti_value IS NOT NULL
   AND mpk_henti_value = 1
   AND (mpk_kbji_value IS NULL OR mpk_kbji_value = '')
),

anomali_C9 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 15
   AND pkln_wkt_y IS NOT NULL
   AND pkln_wkt_m_value IS NOT NULL
   AND ((pkln_wkt_y = 2021 AND pkln_wkt_m_value >= 8) OR (pkln_wkt_y = 2025 AND pkln_wkt_m_value <= 8) OR (pkln_wkt_y > 2021 AND pkln_wkt_y < 2025))
   AND (pkln_kbli_value IS NULL OR pkln_kbli_value = '')
),

anomali_C10 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 15
   AND pkln_wkt_y IS NOT NULL
   AND pkln_wkt_m_value IS NOT NULL
   AND ((pkln_wkt_y = 2021 AND pkln_wkt_m_value >= 8) OR (pkln_wkt_y = 2025 AND pkln_wkt_m_value <= 8) OR (pkln_wkt_y > 2021 AND pkln_wkt_y < 2025))
   AND (pkln_kbji_value IS NULL OR pkln_kbji_value = '')
),

-- ==================== GROUP D ====================
anomali_D1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbli_value IS NOT NULL
   AND (mjj_kbli_value >= 84111 AND mjj_kbli_value <= 84300)
   AND mjjemprel1_value IS NOT NULL
   AND mjj_emprel_value IS NOT NULL
   AND mig_ctz_value IS NOT NULL
   AND mjj_rem_ta_value IS NOT NULL
   AND mjj_p_uph_value IS NOT NULL
   AND (mjjemprel1_value = 2 OR mjj_emprel_value = 2 OR mjj_emprel_value = 3 OR mjj_emprel_value = 5 OR mig_ctz_n_value = 2 OR mjj_rem_ta_value = 2 OR mjj_p_uph_value <> 1)
),

anomali_D2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbli_value IS NOT NULL
   AND (sjj_kbli_value >= 84111 AND sjj_kbli_value <= 84300)
   AND sjjemprel1_value IS NOT NULL
   AND sjj_emprel_value IS NOT NULL
   AND mig_ctz_value IS NOT NULL
   AND sjd_rem_ta_value IS NOT NULL
   AND (sjjemprel1_value = 2 OR sjj_emprel_value = 2 OR sjj_emprel_value = 3 OR sjj_emprel_value = 5 OR mig_ctz_value = 2 OR sjd_rem_ta_value = 2)
),

anomali_D3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbli_value IS NOT NULL
   AND (mpk_kbli_value >= 84111 AND mpk_kbli_value <= 84300)
   AND mpk_status_value IS NOT NULL
   AND mig_ctz_value IS NOT NULL
   AND (mpk_status_value = 1 OR mpk_status_value = 2 OR mpk_status_value = 3 OR mpk_status_value = 5 OR mpk_status_value = 6 OR mpk_status_value = 7 OR mpk_status_value = 9 OR mig_ctz_value = 2)
),

-- ==================== GROUP E ====================
anomali_E1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_emprel_value IS NOT NULL
   AND mjj_emprel_value = 5
   AND mjj_kbji_value IS NOT NULL
   AND (mjj_kbji_value >= 0111 AND mjj_kbji_value <= 4419)
),

anomali_E2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_emprel_value IS NOT NULL
   AND sjj_emprel_value = 5
   AND sjj_kbji_value IS NOT NULL
   AND (sjj_kbji_value >= 0111 AND sjj_kbji_value <= 4419)
),

anomali_E3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_status_value IS NOT NULL
   AND mpk_status_value = 9
   AND mpk_kbji_value IS NOT NULL
   AND (mpk_kbji_value >= 0111 AND mpk_kbji_value <= 4419)
)

SELECT DISTINCT
  root.nks,
  root.no_dsrt,
  root.namakrt,
  CASE WHEN a_A1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS A1,
  CASE WHEN a_A2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS A2,
  CASE WHEN a_A3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS A3,
  CASE WHEN a_B1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS B1,
  CASE WHEN a_B2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS B2,
  CASE WHEN a_B3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS B3,
  CASE WHEN a_C1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C1,
  CASE WHEN a_C2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C2,
  CASE WHEN a_C3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C3,
  CASE WHEN a_C4.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C4,
  CASE WHEN a_C5.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C5,
  CASE WHEN a_C6.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C6,
  CASE WHEN a_C7.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C7,
  CASE WHEN a_C8.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C8,
  CASE WHEN a_C9.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C9,
  CASE WHEN a_C10.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS C10,
  CASE WHEN a_D1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS D1,
  CASE WHEN a_D2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS D2,
  CASE WHEN a_D3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS D3,
  CASE WHEN a_E1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS E1,
  CASE WHEN a_E2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS E2,
  CASE WHEN a_E3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS E3

FROM tok_3fd42e0e.art_roster art
LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id

LEFT JOIN anomali_A1  a_A1  ON a_A1.assignment_id  = root.assignment_id AND a_A1.nks  = root.nks AND a_A1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_A2  a_A2  ON a_A2.assignment_id  = root.assignment_id AND a_A2.nks  = root.nks AND a_A2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_A3  a_A3  ON a_A3.assignment_id  = root.assignment_id AND a_A3.nks  = root.nks AND a_A3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_B1  a_B1  ON a_B1.assignment_id  = root.assignment_id AND a_B1.nks  = root.nks AND a_B1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_B2  a_B2  ON a_B2.assignment_id  = root.assignment_id AND a_B2.nks  = root.nks AND a_B2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_B3  a_B3  ON a_B3.assignment_id  = root.assignment_id AND a_B3.nks  = root.nks AND a_B3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C1  a_C1  ON a_C1.assignment_id  = root.assignment_id AND a_C1.nks  = root.nks AND a_C1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C2  a_C2  ON a_C2.assignment_id  = root.assignment_id AND a_C2.nks  = root.nks AND a_C2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C3  a_C3  ON a_C3.assignment_id  = root.assignment_id AND a_C3.nks  = root.nks AND a_C3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C4  a_C4  ON a_C4.assignment_id  = root.assignment_id AND a_C4.nks  = root.nks AND a_C4.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C5  a_C5  ON a_C5.assignment_id  = root.assignment_id AND a_C5.nks  = root.nks AND a_C5.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C6  a_C6  ON a_C6.assignment_id  = root.assignment_id AND a_C6.nks  = root.nks AND a_C6.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C7  a_C7  ON a_C7.assignment_id  = root.assignment_id AND a_C7.nks  = root.nks AND a_C7.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C8  a_C8  ON a_C8.assignment_id  = root.assignment_id AND a_C8.nks  = root.nks AND a_C8.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C9  a_C9  ON a_C9.assignment_id  = root.assignment_id AND a_C9.nks  = root.nks AND a_C9.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_C10 a_C10 ON a_C10.assignment_id = root.assignment_id AND a_C10.nks = root.nks AND a_C10.no_dsrt = root.no_dsrt
LEFT JOIN anomali_D1  a_D1  ON a_D1.assignment_id  = root.assignment_id AND a_D1.nks  = root.nks AND a_D1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_D2  a_D2  ON a_D2.assignment_id  = root.assignment_id AND a_D2.nks  = root.nks AND a_D2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_D3  a_D3  ON a_D3.assignment_id  = root.assignment_id AND a_D3.nks  = root.nks AND a_D3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_E1  a_E1  ON a_E1.assignment_id  = root.assignment_id AND a_E1.nks  = root.nks AND a_E1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_E2  a_E2  ON a_E2.assignment_id  = root.assignment_id AND a_E2.nks  = root.nks AND a_E2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_E3  a_E3  ON a_E3.assignment_id  = root.assignment_id AND a_E3.nks  = root.nks AND a_E3.no_dsrt  = root.no_dsrt

WHERE base.is_active = 1
  AND base.assignment_status_alias <> 'DRAFT'
  AND base.assignment_status_alias <> 'OPEN'
  AND (
    a_A1.assignment_id IS NOT NULL OR a_A2.assignment_id IS NOT NULL OR a_A3.assignment_id IS NOT NULL OR
    a_B1.assignment_id IS NOT NULL OR a_B2.assignment_id IS NOT NULL OR a_B3.assignment_id IS NOT NULL OR
    a_C1.assignment_id IS NOT NULL OR a_C2.assignment_id IS NOT NULL OR a_C3.assignment_id IS NOT NULL OR
    a_C4.assignment_id IS NOT NULL OR a_C5.assignment_id IS NOT NULL OR a_C6.assignment_id IS NOT NULL OR
    a_C7.assignment_id IS NOT NULL OR a_C8.assignment_id IS NOT NULL OR a_C9.assignment_id IS NOT NULL OR
    a_C10.assignment_id IS NOT NULL OR
    a_D1.assignment_id IS NOT NULL OR a_D2.assignment_id IS NOT NULL OR a_D3.assignment_id IS NOT NULL OR
    a_E1.assignment_id IS NOT NULL OR a_E2.assignment_id IS NOT NULL OR a_E3.assignment_id IS NOT NULL
  );
