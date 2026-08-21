-- Keterangan lengkap daftar anomali dapat dilihat di sini : http://s.bps.go.id/anomali_sakernas_ags26
-- Part 3: Groups L-Q

WITH 

-- ==================== GROUP L ====================
anomali_L1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND (mjj_kbji_value >= 0311 AND mjj_kbji_value <= 0315)
   AND (dem_edl_value < 3 OR dem_age < 16)
),

anomali_L2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND (sjj_kbji_value >= 0311 AND sjj_kbji_value <= 0315)
   AND (dem_edl_value < 3 OR dem_age < 16)
),

anomali_L3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND (mpk_kbji_value >= 0311 AND mpk_kbji_value <= 0315)
   AND (dem_edl_value < 3 OR dem_age < 16)
),

-- ==================== GROUP M ====================
anomali_M1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND mjj_kbli_value IS NOT NULL
   AND (mjj_kbji_value = 1311 OR mjj_kbji_value = 1312 OR mjj_kbji_value = 3142 OR mjj_kbji_value = 3143 OR (mjj_kbji_value >= 6111 AND mjj_kbji_value <= 6340) OR (mjj_kbji_value >= 9211 AND mjj_kbji_value <= 9216))
   AND (mjj_kbli_value < 01111 OR mjj_kbli_value > 03300)
),

anomali_M2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND sjj_kbli_value IS NOT NULL
   AND (sjj_kbji_value = 1311 OR sjj_kbji_value = 1312 OR sjj_kbji_value = 3142 OR sjj_kbji_value = 3143 OR (sjj_kbji_value >= 6111 AND sjj_kbji_value <= 6340) OR (sjj_kbji_value >= 9211 AND sjj_kbji_value <= 9216))
   AND (sjj_kbli_value < 01111 OR sjj_kbli_value > 03300)
),

anomali_M3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND mpk_kbli_value IS NOT NULL
   AND (mpk_kbji_value = 1311 OR mpk_kbji_value = 1312 OR mpk_kbji_value = 3142 OR mpk_kbji_value = 3143 OR (mpk_kbji_value >= 6111 AND mpk_kbji_value <= 6340) OR (mpk_kbji_value >= 9211 AND mpk_kbji_value <= 9216))
   AND (mpk_kbli_value < 01111 OR mpk_kbli_value > 03300)
),

-- ==================== GROUP N ====================
anomali_N1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbli_value IS NOT NULL
   AND dem_edl_value IS NOT NULL
   AND ((mjj_kbli_value >= 64110 AND mjj_kbli_value <= 64124) OR (mjj_kbli_value >= 84111 AND mjj_kbli_value <= 84234) OR mjj_kbli_value = 99000)
   AND dem_edl_value < 2
),

anomali_N2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND dem_edl_value IS NOT NULL
   AND sjj_kbli_value IS NOT NULL
   AND ((sjj_kbli_value >= 64110 AND sjj_kbli_value <= 64124) OR (sjj_kbli_value >= 84111 AND sjj_kbli_value <= 84234) OR sjj_kbli_value = 99000)
   AND dem_edl_value < 2
),

anomali_N3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND dem_edl_value IS NOT NULL
   AND mpk_kbli_value IS NOT NULL
   AND ((mpk_kbli_value >= 64110 AND mpk_kbli_value <= 64124) OR (mpk_kbli_value >= 84111 AND mpk_kbli_value <= 84234) OR mpk_kbli_value = 99000)
   AND dem_edl_value < 2
),

-- ==================== GROUP O ====================
anomali_O1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND mjj_kbli_value IS NOT NULL
   AND mjjemprel1_value IS NOT NULL
   AND mjj_emprel_value IS NOT NULL
   AND mju_ins_value IS NOT NULL
   AND (mjj_kbji_value = 1111 OR mjj_kbji_value = 1112 OR mjj_kbji_value = 2612 OR mjj_kbji_value = 3351 OR mjj_kbji_value = 3352 OR mjj_kbji_value = 3353 OR mjj_kbji_value = 3354 OR mjj_kbji_value = 3359 OR mjj_kbji_value = 5411 OR mjj_kbji_value = 5413)
   AND ((mjj_kbli_value < 84111 OR mjj_kbli_value > 84300) OR mjjemprel1_value = 2 OR mjj_emprel_value = 2 OR mjj_emprel_value = 3 OR mjj_emprel_value = 5 OR mju_ins_value <> 1)
),

anomali_O2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbli_value IS NOT NULL
   AND sjj_kbji_value IS NOT NULL
   AND sjjemprel1_value IS NOT NULL
   AND sjj_emprel_value IS NOT NULL
   AND (sjj_kbji_value = 1111 OR sjj_kbji_value = 1112 OR sjj_kbji_value = 2612 OR sjj_kbji_value = 3351 OR sjj_kbji_value = 3352 OR sjj_kbji_value = 3353 OR sjj_kbji_value = 3354 OR sjj_kbji_value = 3359 OR sjj_kbji_value = 5411 OR sjj_kbji_value = 5413)
   AND ((sjj_kbli_value < 84111 OR sjj_kbli_value > 84300) OR sjjemprel1_value = 2 OR sjj_emprel_value = 2 OR sjj_emprel_value = 3 OR sjj_emprel_value = 5)
),

anomali_O3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbli_value IS NOT NULL
   AND mpk_kbji_value IS NOT NULL
   AND mpk_status_value IS NOT NULL
   AND (mpk_kbji_value = 1111 OR mpk_kbji_value = 1112 OR mpk_kbji_value = 2612 OR mpk_kbji_value = 3351 OR mpk_kbji_value = 3352 OR mpk_kbji_value = 3353 OR mpk_kbji_value = 3354 OR mpk_kbji_value = 3359 OR mpk_kbji_value = 5411 OR mpk_kbji_value = 5413)
   AND ((mpk_kbli_value < 84111 OR mpk_kbli_value > 84300) OR mpk_status_value = 1 OR mpk_status_value = 2 OR mpk_status_value = 3 OR mpk_status_value = 5 OR mpk_status_value = 6 OR mpk_status_value = 7 OR mpk_status_value = 9)
),

-- ==================== GROUP P ====================
anomali_P1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND ((mjj_kbji_value >= 1111 AND mjj_kbji_value <= 1431) OR (mjj_kbji_value >= 2111 AND mjj_kbji_value <= 2356) OR (mjj_kbji_value >= 2411 AND mjj_kbji_value <= 2643) OR (mjj_kbji_value >= 3111 AND mjj_kbji_value <= 3413))
   AND dem_age < 15
),

anomali_P2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND ((sjj_kbji_value >= 1111 AND sjj_kbji_value <= 1431) OR (sjj_kbji_value >= 2111 AND sjj_kbji_value <= 2356) OR (sjj_kbji_value >= 2411 AND sjj_kbji_value <= 2643) OR (sjj_kbji_value >= 3111 AND sjj_kbji_value <= 3413))
   AND dem_age < 15
),

anomali_P3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND ((mpk_kbji_value >= 1111 AND mpk_kbji_value <= 1431) OR (mpk_kbji_value >= 2111 AND mpk_kbji_value <= 2356) OR (mpk_kbji_value >= 2411 AND mpk_kbji_value <= 2643) OR (mpk_kbji_value >= 3111 AND mpk_kbji_value <= 3413))
   AND dem_age < 15
),

-- ==================== GROUP Q ====================
anomali_Q1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND dem_edl_value IS NOT NULL
   AND (mjj_kbji_value >= 1113 AND mjj_kbji_value <= 1431)
   AND dem_edl_value < 2
),

anomali_Q2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND dem_edl_value IS NOT NULL
   AND (sjj_kbji_value >= 1113 AND sjj_kbji_value <= 1431)
   AND dem_edl_value < 2
),

anomali_Q3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND dem_edl_value IS NOT NULL
   AND (mpk_kbji_value >= 1113 AND mpk_kbji_value <= 1431)
   AND dem_edl_value < 2
)

SELECT DISTINCT
  root.nks,
  root.no_dsrt,
  root.namakrt,
  CASE WHEN a_L1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS L1,
  CASE WHEN a_L2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS L2,
  CASE WHEN a_L3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS L3,
  CASE WHEN a_M1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS M1,
  CASE WHEN a_M2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS M2,
  CASE WHEN a_M3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS M3,
  CASE WHEN a_N1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS N1,
  CASE WHEN a_N2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS N2,
  CASE WHEN a_N3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS N3,
  CASE WHEN a_O1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS O1,
  CASE WHEN a_O2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS O2,
  CASE WHEN a_O3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS O3,
  CASE WHEN a_P1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS P1,
  CASE WHEN a_P2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS P2,
  CASE WHEN a_P3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS P3,
  CASE WHEN a_Q1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS Q1,
  CASE WHEN a_Q2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS Q2,
  CASE WHEN a_Q3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS Q3

FROM tok_3fd42e0e.art_roster art
LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id

LEFT JOIN anomali_L1  a_L1  ON a_L1.assignment_id  = root.assignment_id AND a_L1.nks  = root.nks AND a_L1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_L2  a_L2  ON a_L2.assignment_id  = root.assignment_id AND a_L2.nks  = root.nks AND a_L2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_L3  a_L3  ON a_L3.assignment_id  = root.assignment_id AND a_L3.nks  = root.nks AND a_L3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_M1  a_M1  ON a_M1.assignment_id  = root.assignment_id AND a_M1.nks  = root.nks AND a_M1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_M2  a_M2  ON a_M2.assignment_id  = root.assignment_id AND a_M2.nks  = root.nks AND a_M2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_M3  a_M3  ON a_M3.assignment_id  = root.assignment_id AND a_M3.nks  = root.nks AND a_M3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_N1  a_N1  ON a_N1.assignment_id  = root.assignment_id AND a_N1.nks  = root.nks AND a_N1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_N2  a_N2  ON a_N2.assignment_id  = root.assignment_id AND a_N2.nks  = root.nks AND a_N2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_N3  a_N3  ON a_N3.assignment_id  = root.assignment_id AND a_N3.nks  = root.nks AND a_N3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_O1  a_O1  ON a_O1.assignment_id  = root.assignment_id AND a_O1.nks  = root.nks AND a_O1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_O2  a_O2  ON a_O2.assignment_id  = root.assignment_id AND a_O2.nks  = root.nks AND a_O2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_O3  a_O3  ON a_O3.assignment_id  = root.assignment_id AND a_O3.nks  = root.nks AND a_O3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_P1  a_P1  ON a_P1.assignment_id  = root.assignment_id AND a_P1.nks  = root.nks AND a_P1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_P2  a_P2  ON a_P2.assignment_id  = root.assignment_id AND a_P2.nks  = root.nks AND a_P2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_P3  a_P3  ON a_P3.assignment_id  = root.assignment_id AND a_P3.nks  = root.nks AND a_P3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_Q1  a_Q1  ON a_Q1.assignment_id  = root.assignment_id AND a_Q1.nks  = root.nks AND a_Q1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_Q2  a_Q2  ON a_Q2.assignment_id  = root.assignment_id AND a_Q2.nks  = root.nks AND a_Q2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_Q3  a_Q3  ON a_Q3.assignment_id  = root.assignment_id AND a_Q3.nks  = root.nks AND a_Q3.no_dsrt  = root.no_dsrt

WHERE base.is_active = 1
  AND base.assignment_status_alias <> 'DRAFT'
  AND base.assignment_status_alias <> 'OPEN'
  AND (
    a_L1.assignment_id IS NOT NULL OR a_L2.assignment_id IS NOT NULL OR a_L3.assignment_id IS NOT NULL OR
    a_M1.assignment_id IS NOT NULL OR a_M2.assignment_id IS NOT NULL OR a_M3.assignment_id IS NOT NULL OR
    a_N1.assignment_id IS NOT NULL OR a_N2.assignment_id IS NOT NULL OR a_N3.assignment_id IS NOT NULL OR
    a_O1.assignment_id IS NOT NULL OR a_O2.assignment_id IS NOT NULL OR a_O3.assignment_id IS NOT NULL OR
    a_P1.assignment_id IS NOT NULL OR a_P2.assignment_id IS NOT NULL OR a_P3.assignment_id IS NOT NULL OR
    a_Q1.assignment_id IS NOT NULL OR a_Q2.assignment_id IS NOT NULL OR a_Q3.assignment_id IS NOT NULL
  );
