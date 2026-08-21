-- Keterangan lengkap daftar anomali dapat dilihat di sini : http://s.bps.go.id/anomali_sakernas_ags26
-- Part 2: Groups F-K

WITH 

-- ==================== GROUP F ====================
anomali_F1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_emprel_value IS NOT NULL
   AND mjj_emprel_value = 5
   AND mjj_kbli_value IS NOT NULL
   AND (
     (mjj_kbli_value > 82990 AND mjj_kbli_value < 85101)
     OR (mjj_kbli_value > 85104 AND mjj_kbli_value < 85560)
     OR (mjj_kbli_value > 85699 AND mjj_kbli_value < 86201)
     OR (mjj_kbli_value > 63900 AND mjj_kbli_value < 64191)
     OR (mjj_kbli_value > 64999 AND mjj_kbli_value < 66149)
     OR (mjj_kbli_value > 33203 AND mjj_kbli_value < 35133)
     OR (mjj_kbli_value > 28152 AND mjj_kbli_value < 30912)
     OR (mjj_kbli_value > 10423 AND mjj_kbli_value < 10501)
     OR (mjj_kbli_value = 85578 OR mjj_kbli_value = 87301 OR mjj_kbli_value = 87991 OR mjj_kbli_value = 66292 OR mjj_kbli_value = 64920 OR mjj_kbli_value = 60311 OR mjj_kbli_value = 49111 OR mjj_kbli_value = 49119 OR mjj_kbli_value = 49120 OR mjj_kbli_value = 52212 OR mjj_kbli_value = 35159 OR mjj_kbli_value = 35401 OR mjj_kbli_value = 35202 OR mjj_kbli_value = 20292 OR mjj_kbli_value = 91111 OR mjj_kbli_value = 91121 OR mjj_kbli_value = 91211 OR mjj_kbli_value = 91300 OR mjj_kbli_value = 91221 OR mjj_kbli_value = 94110 OR mjj_kbli_value = 94121 OR mjj_kbli_value = 94200 OR mjj_kbli_value = 94920)
   )
),

anomali_F2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_emprel_value IS NOT NULL
   AND sjj_emprel_value = 5
   AND sjj_kbli_value IS NOT NULL
   AND (
     (sjj_kbli_value > 82990 AND sjj_kbli_value < 85101)
     OR (sjj_kbli_value > 85104 AND sjj_kbli_value < 85560)
     OR (sjj_kbli_value > 85699 AND sjj_kbli_value < 86201)
     OR (sjj_kbli_value > 63900 AND sjj_kbli_value < 64191)
     OR (sjj_kbli_value > 64999 AND sjj_kbli_value < 66149)
     OR (sjj_kbli_value > 33203 AND sjj_kbli_value < 35133)
     OR (sjj_kbli_value > 28152 AND sjj_kbli_value < 30912)
     OR (sjj_kbli_value > 10423 AND sjj_kbli_value < 10501)
     OR (sjj_kbli_value = 85578 OR sjj_kbli_value = 87301 OR sjj_kbli_value = 87991 OR sjj_kbli_value = 66292 OR sjj_kbli_value = 64920 OR sjj_kbli_value = 60311 OR sjj_kbli_value = 49111 OR sjj_kbli_value = 49119 OR sjj_kbli_value = 49120 OR sjj_kbli_value = 52212 OR sjj_kbli_value = 35159 OR sjj_kbli_value = 35401 OR sjj_kbli_value = 35202 OR sjj_kbli_value = 20292 OR sjj_kbli_value = 91111 OR sjj_kbli_value = 91121 OR sjj_kbli_value = 91211 OR sjj_kbli_value = 91300 OR sjj_kbli_value = 91221 OR sjj_kbli_value = 94110 OR sjj_kbli_value = 94121 OR sjj_kbli_value = 94200 OR sjj_kbli_value = 94920)
   )
),

anomali_F3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_status_value IS NOT NULL
   AND mpk_status_value = 9
   AND mpk_kbli_value IS NOT NULL
   AND (
     (mpk_kbli_value > 82990 AND mpk_kbli_value < 85101)
     OR (mpk_kbli_value > 85104 AND mpk_kbli_value < 85560)
     OR (mpk_kbli_value > 85699 AND mpk_kbli_value < 86201)
     OR (mpk_kbli_value > 63900 AND mpk_kbli_value < 64191)
     OR (mpk_kbli_value > 64999 AND mpk_kbli_value < 66149)
     OR (mpk_kbli_value > 33203 AND mpk_kbli_value < 35133)
     OR (mpk_kbli_value > 28152 AND mpk_kbli_value < 30912)
     OR (mpk_kbli_value > 10423 AND mpk_kbli_value < 10501)
     OR (mpk_kbli_value = 85578 OR mpk_kbli_value = 87301 OR mpk_kbli_value = 87991 OR mpk_kbli_value = 66292 OR mpk_kbli_value = 64920 OR mpk_kbli_value = 60311 OR mpk_kbli_value = 49111 OR mpk_kbli_value = 49119 OR mpk_kbli_value = 49120 OR mpk_kbli_value = 52212 OR mpk_kbli_value = 35159 OR mpk_kbli_value = 35401 OR mpk_kbli_value = 35202 OR mpk_kbli_value = 20292 OR mpk_kbli_value = 91111 OR mpk_kbli_value = 91121 OR mpk_kbli_value = 91211 OR mpk_kbli_value = 91300 OR mpk_kbli_value = 91221 OR mpk_kbli_value = 94110 OR mpk_kbli_value = 94121 OR mpk_kbli_value = 94200 OR mpk_kbli_value = 94920)
   )
),

-- ==================== GROUP G ====================
anomali_G1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND mjj_kbli_value IS NOT NULL
   AND mjj_kbji_value = 2320
   AND mjj_kbli_value <> 85321 AND mjj_kbli_value <> 85322 AND mjj_kbli_value <> 85323 AND mjj_kbli_value <> 85324
   AND mjj_kbli_value <> 85401 AND mjj_kbli_value <> 85402 AND mjj_kbli_value <> 85403 AND mjj_kbli_value <> 85404
),

anomali_G2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND sjj_kbli_value IS NOT NULL
   AND sjj_kbji_value = 2320
   AND sjj_kbli_value <> 85321 AND sjj_kbli_value <> 85322 AND sjj_kbli_value <> 85323 AND sjj_kbli_value <> 85324
   AND sjj_kbli_value <> 85401 AND sjj_kbli_value <> 85402 AND sjj_kbli_value <> 85403 AND sjj_kbli_value <> 85404
),

anomali_G3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND mpk_kbli_value IS NOT NULL
   AND mpk_kbji_value = 2320
   AND mpk_kbli_value <> 85321 AND mpk_kbli_value <> 85322 AND mpk_kbli_value <> 85323 AND mpk_kbli_value <> 85324
   AND mpk_kbli_value <> 85401 AND mpk_kbli_value <> 85402 AND mpk_kbli_value <> 85403 AND mpk_kbli_value <> 85404
),

-- ==================== GROUP H ====================
anomali_H1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND mjj_kbli_value IS NOT NULL
   AND mjj_kbji_value = 2330
   AND mjj_kbli_value <> 85311 AND mjj_kbli_value <> 85312 AND mjj_kbli_value <> 85313 AND mjj_kbli_value <> 85314
   AND mjj_kbli_value <> 85315 AND mjj_kbli_value <> 85316 AND mjj_kbli_value <> 85317 AND mjj_kbli_value <> 85318
   AND mjj_kbli_value <> 85321 AND mjj_kbli_value <> 85322 AND mjj_kbli_value <> 85323 AND mjj_kbli_value <> 85324
   AND mjj_kbli_value <> 85330
),

anomali_H2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND sjj_kbli_value IS NOT NULL
   AND sjj_kbji_value = 2330
   AND sjj_kbli_value <> 85311 AND sjj_kbli_value <> 85312 AND sjj_kbli_value <> 85313 AND sjj_kbli_value <> 85314
   AND sjj_kbli_value <> 85315 AND sjj_kbli_value <> 85316 AND sjj_kbli_value <> 85317 AND sjj_kbli_value <> 85318
   AND sjj_kbli_value <> 85321 AND sjj_kbli_value <> 85322 AND sjj_kbli_value <> 85323 AND sjj_kbli_value <> 85324
   AND sjj_kbli_value <> 85330
),

anomali_H3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND mpk_kbli_value IS NOT NULL
   AND mpk_kbji_value = 2330
   AND mpk_kbli_value <> 85311 AND mpk_kbli_value <> 85312 AND mpk_kbli_value <> 85313 AND mpk_kbli_value <> 85314
   AND mpk_kbli_value <> 85315 AND mpk_kbli_value <> 85316 AND mpk_kbli_value <> 85317 AND mpk_kbli_value <> 85318
   AND mpk_kbli_value <> 85321 AND mpk_kbli_value <> 85322 AND mpk_kbli_value <> 85323 AND mpk_kbli_value <> 85324
   AND mpk_kbli_value <> 85330
),

-- ==================== GROUP I ====================
anomali_I1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjjemprel1_value IS NOT NULL
   AND mjj_kbji_value IS NOT NULL
   AND mjj_kbli_value IS NOT NULL
   AND mju_ins_value IS NOT NULL
   AND (mjj_kbji_value >= 0111 AND mjj_kbji_value <= 0315)
   AND ((mjj_kbli_value < 84221 OR mjj_kbli_value > 84232) OR mjjemprel1_value <> 1 OR mju_ins_value <> 1)
),

anomali_I2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjjemprel1_value IS NOT NULL
   AND sjj_kbli_value IS NOT NULL
   AND sjj_kbji_value IS NOT NULL
   AND (sjj_kbji_value >= 0111 AND sjj_kbji_value <= 0315)
   AND ((sjj_kbli_value < 84221 OR sjj_kbli_value > 84232) OR sjjemprel1_value <> 1)
),

anomali_I3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_status_value IS NOT NULL
   AND mpk_kbli_value IS NOT NULL
   AND mpk_kbji_value IS NOT NULL
   AND (mpk_kbji_value >= 0111 AND mpk_kbji_value <= 0315)
   AND ((mpk_kbli_value < 84221 OR mpk_kbli_value > 84232) OR mpk_status_value <> 4)
),

-- ==================== GROUP J ====================
anomali_J1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND (mjj_kbji_value >= 0111 AND mjj_kbji_value <= 0115)
   AND (dem_edl_value < 9 OR dem_age < 18)
),

anomali_J2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND (sjj_kbji_value >= 0111 AND sjj_kbji_value <= 0115)
   AND (dem_edl_value < 9 OR dem_age < 18)
),

anomali_J3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND (mpk_kbji_value >= 0111 AND mpk_kbji_value <= 0115)
   AND (dem_edl_value < 9 OR dem_age < 18)
),

-- ==================== GROUP K ====================
anomali_K1 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mjj_kbji_value IS NOT NULL
   AND (mjj_kbji_value >= 0211 AND mjj_kbji_value <= 0215)
   AND (dem_edl_value < 4 OR dem_age < 16)
),

anomali_K2 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND sjj_kbji_value IS NOT NULL
   AND (sjj_kbji_value >= 0211 AND sjj_kbji_value <= 0215)
   AND (dem_edl_value < 4 OR dem_age < 16)
),

anomali_K3 AS (
 SELECT DISTINCT root.assignment_id, root.nks, root.no_dsrt, root.namakrt
 FROM tok_3fd42e0e.art_roster art
 LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
 LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id
 WHERE base.is_active = 1
   AND dem_age >= 5
   AND mpk_kbji_value IS NOT NULL
   AND (mpk_kbji_value >= 0211 AND mpk_kbji_value <= 0215)
   AND (dem_edl_value < 4 OR dem_age < 16)
)

SELECT DISTINCT
  root.nks,
  root.no_dsrt,
  root.namakrt,
  CASE WHEN a_F1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS F1,
  CASE WHEN a_F2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS F2,
  CASE WHEN a_F3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS F3,
  CASE WHEN a_G1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS G1,
  CASE WHEN a_G2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS G2,
  CASE WHEN a_G3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS G3,
  CASE WHEN a_H1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS H1,
  CASE WHEN a_H2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS H2,
  CASE WHEN a_H3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS H3,
  CASE WHEN a_I1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS I1,
  CASE WHEN a_I2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS I2,
  CASE WHEN a_I3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS I3,
  CASE WHEN a_J1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS J1,
  CASE WHEN a_J2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS J2,
  CASE WHEN a_J3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS J3,
  CASE WHEN a_K1.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS K1,
  CASE WHEN a_K2.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS K2,
  CASE WHEN a_K3.assignment_id IS NOT NULL THEN 1 ELSE 0 END AS K3

FROM tok_3fd42e0e.art_roster art
LEFT JOIN tok_3fd42e0e.root_table root ON root.assignment_id = art.assignment_id
LEFT JOIN tok_3fd42e0e.base_table_assignment base ON base.id = art.assignment_id

LEFT JOIN anomali_F1  a_F1  ON a_F1.assignment_id  = root.assignment_id AND a_F1.nks  = root.nks AND a_F1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_F2  a_F2  ON a_F2.assignment_id  = root.assignment_id AND a_F2.nks  = root.nks AND a_F2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_F3  a_F3  ON a_F3.assignment_id  = root.assignment_id AND a_F3.nks  = root.nks AND a_F3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_G1  a_G1  ON a_G1.assignment_id  = root.assignment_id AND a_G1.nks  = root.nks AND a_G1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_G2  a_G2  ON a_G2.assignment_id  = root.assignment_id AND a_G2.nks  = root.nks AND a_G2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_G3  a_G3  ON a_G3.assignment_id  = root.assignment_id AND a_G3.nks  = root.nks AND a_G3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_H1  a_H1  ON a_H1.assignment_id  = root.assignment_id AND a_H1.nks  = root.nks AND a_H1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_H2  a_H2  ON a_H2.assignment_id  = root.assignment_id AND a_H2.nks  = root.nks AND a_H2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_H3  a_H3  ON a_H3.assignment_id  = root.assignment_id AND a_H3.nks  = root.nks AND a_H3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_I1  a_I1  ON a_I1.assignment_id  = root.assignment_id AND a_I1.nks  = root.nks AND a_I1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_I2  a_I2  ON a_I2.assignment_id  = root.assignment_id AND a_I2.nks  = root.nks AND a_I2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_I3  a_I3  ON a_I3.assignment_id  = root.assignment_id AND a_I3.nks  = root.nks AND a_I3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_J1  a_J1  ON a_J1.assignment_id  = root.assignment_id AND a_J1.nks  = root.nks AND a_J1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_J2  a_J2  ON a_J2.assignment_id  = root.assignment_id AND a_J2.nks  = root.nks AND a_J2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_J3  a_J3  ON a_J3.assignment_id  = root.assignment_id AND a_J3.nks  = root.nks AND a_J3.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_K1  a_K1  ON a_K1.assignment_id  = root.assignment_id AND a_K1.nks  = root.nks AND a_K1.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_K2  a_K2  ON a_K2.assignment_id  = root.assignment_id AND a_K2.nks  = root.nks AND a_K2.no_dsrt  = root.no_dsrt
LEFT JOIN anomali_K3  a_K3  ON a_K3.assignment_id  = root.assignment_id AND a_K3.nks  = root.nks AND a_K3.no_dsrt  = root.no_dsrt

WHERE base.is_active = 1
  AND base.assignment_status_alias <> 'DRAFT'
  AND base.assignment_status_alias <> 'OPEN'
  AND (
    a_F1.assignment_id IS NOT NULL OR a_F2.assignment_id IS NOT NULL OR a_F3.assignment_id IS NOT NULL OR
    a_G1.assignment_id IS NOT NULL OR a_G2.assignment_id IS NOT NULL OR a_G3.assignment_id IS NOT NULL OR
    a_H1.assignment_id IS NOT NULL OR a_H2.assignment_id IS NOT NULL OR a_H3.assignment_id IS NOT NULL OR
    a_I1.assignment_id IS NOT NULL OR a_I2.assignment_id IS NOT NULL OR a_I3.assignment_id IS NOT NULL OR
    a_J1.assignment_id IS NOT NULL OR a_J2.assignment_id IS NOT NULL OR a_J3.assignment_id IS NOT NULL OR
    a_K1.assignment_id IS NOT NULL OR a_K2.assignment_id IS NOT NULL OR a_K3.assignment_id IS NOT NULL
  );
