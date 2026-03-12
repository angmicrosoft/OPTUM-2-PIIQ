-- ============================================================================
-- PIIQ POC — Database Setup with Priority-Question-Ready Sample Data
-- ============================================================================
-- Target  : Databricks (hive_metastore — Unity Catalog not required)
-- Schema  : piiq
-- Purpose : Create all 16 tables from the PIIQ Report-Dataset Mapping and
--           populate with 6 months of sample data designed to answer all 6
--           priority questions (PQ-001 through PQ-006).
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Schema (uses default hive_metastore catalog)
-- ----------------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS piiq;

USE piiq;

-- ============================================================================
-- 2. DIMENSION TABLES
-- ============================================================================

CREATE OR REPLACE TABLE v_dim_calendar (
    calendar_date       DATE          NOT NULL,
    calendar_year       INT,
    calendar_month      INT,
    calendar_quarter    INT,
    month_name          STRING,
    quarter_label       STRING,
    year_month          STRING,
    day_of_week         INT,
    is_weekday          BOOLEAN,
    fiscal_year         INT,
    fiscal_quarter      INT
);

CREATE OR REPLACE TABLE v_dim_drugs_list_medispan (
    drug_key            BIGINT        NOT NULL,
    drug_name           STRING        NOT NULL,
    generic_name        STRING,
    brand_name          STRING,
    drug_ndc            STRING,
    drug_strength       STRING,
    drug_form           STRING,
    manufacturer_name   STRING,
    icd10_code          STRING,
    icd10_description   STRING,
    medispan_tc         STRING,
    medispan_tc_desc    STRING,
    is_generic          BOOLEAN,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_dim_affiliates (
    affiliate_key       BIGINT        NOT NULL,
    affiliate_id        STRING        NOT NULL,
    affiliate_name      STRING,
    affiliate_type      STRING,
    parent_company      STRING,
    region              STRING,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_dim_state (
    state_key           BIGINT        NOT NULL,
    state_code          STRING        NOT NULL,
    state_name          STRING        NOT NULL,
    census_region       STRING,
    census_division     STRING
);

CREATE OR REPLACE TABLE v_competitor_drugs (
    competitor_drug_key BIGINT        NOT NULL,
    drug_key            BIGINT        NOT NULL,
    competitor_drug_key_ref BIGINT    NOT NULL,
    icd10_code          STRING,
    relationship_type   STRING,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_piiq_icd (
    icd_key             BIGINT        NOT NULL,
    icd10_code          STRING        NOT NULL,
    icd10_description   STRING,
    therapeutic_class   STRING,
    therapeutic_subclass STRING,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_dim_piiq_payr (
    payer_key           BIGINT        NOT NULL,
    payer_id            STRING        NOT NULL,
    payer_name          STRING,
    payer_type          STRING,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_dim_piiq_plan (
    plan_key            BIGINT        NOT NULL,
    plan_id             STRING        NOT NULL,
    plan_name           STRING,
    plan_type           STRING,
    payer_key           BIGINT,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_dim_piiq_pbr (
    prescriber_key      BIGINT        NOT NULL,
    rx_npi              STRING        NOT NULL,
    prescriber_name     STRING,
    prescriber_specialty STRING,
    prescriber_state    STRING,
    prescriber_city     STRING,
    prescriber_zip      STRING,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_dim_smf_flag (
    smf_key             BIGINT        NOT NULL,
    smf_code            STRING        NOT NULL,
    smf_description     STRING,
    is_active           BOOLEAN
);

CREATE OR REPLACE TABLE v_dim_oop_range (
    oop_range_key       BIGINT        NOT NULL,
    oop_range_code      STRING        NOT NULL,
    oop_range_label     STRING,
    oop_min             DECIMAL(10,2),
    oop_max             DECIMAL(10,2),
    is_active           BOOLEAN
);

-- ============================================================================
-- 3. FACT TABLES
-- ============================================================================

CREATE OR REPLACE TABLE v_fact_piiq_shipment (
    shipment_key        BIGINT        NOT NULL,
    calendar_date       DATE          NOT NULL,
    drug_key            BIGINT        NOT NULL,
    affiliate_key       BIGINT,
    state_key           BIGINT,
    prescriber_key      BIGINT,
    payer_key           BIGINT,
    plan_key            BIGINT,
    icd_key             BIGINT,
    smf_key             BIGINT,
    oop_range_key       BIGINT,
    shpmt_cnt           BIGINT,
    shpmt_qty           DECIMAL(18,2),
    total_cost          DECIMAL(18,2),
    patient_pay         DECIMAL(18,2),
    plan_pay            DECIMAL(18,2),
    pct_share           DECIMAL(8,4),
    new_patient_cnt     BIGINT,
    returning_patient_cnt BIGINT,
    total_patient_cnt   BIGINT,
    days_supply         INT
);

CREATE OR REPLACE TABLE v_fact_piiq_shipment_medispan (
    shipment_medispan_key BIGINT      NOT NULL,
    calendar_date       DATE          NOT NULL,
    drug_key            BIGINT        NOT NULL,
    affiliate_key       BIGINT,
    state_key           BIGINT,
    icd_key             BIGINT,
    shpmt_cnt           BIGINT,
    shpmt_qty           DECIMAL(18,2),
    total_cost          DECIMAL(18,2),
    pct_share           DECIMAL(8,4),
    new_patient_cnt     BIGINT,
    returning_patient_cnt BIGINT,
    total_patient_cnt   BIGINT
);

CREATE OR REPLACE TABLE v_fact_piiq_adherence_medispan (
    adherence_key       BIGINT        NOT NULL,
    calendar_date       DATE          NOT NULL,
    drug_key            BIGINT        NOT NULL,
    affiliate_key       BIGINT,
    pdc_rate            DECIMAL(8,4),
    adherent_patient_cnt BIGINT,
    non_adherent_patient_cnt BIGINT,
    total_patient_cnt   BIGINT,
    avg_days_supply     DECIMAL(8,2),
    avg_refill_gap_days DECIMAL(8,2)
);

CREATE OR REPLACE TABLE v_fact_piiq_switch_medispan (
    switch_key          BIGINT        NOT NULL,
    calendar_date       DATE          NOT NULL,
    from_drug_key       BIGINT        NOT NULL,
    to_drug_key         BIGINT        NOT NULL,
    affiliate_key       BIGINT,
    state_key           BIGINT,
    icd_key             BIGINT,
    switch_patient_cnt  BIGINT,
    switch_direction    STRING,
    pct_switch          DECIMAL(8,4)
);

CREATE OR REPLACE TABLE v_fact_piiq_copd_medispan (
    copd_key            BIGINT        NOT NULL,
    calendar_date       DATE          NOT NULL,
    drug_key            BIGINT        NOT NULL,
    affiliate_key       BIGINT,
    state_key           BIGINT,
    copd_patient_cnt    BIGINT,
    copd_rx_cnt         BIGINT,
    copd_adherence_rate DECIMAL(8,4),
    copd_cost           DECIMAL(18,2),
    pct_share           DECIMAL(8,4)
);


-- ============================================================================
-- 4. DIMENSION SAMPLE DATA
-- ============================================================================

INSERT INTO v_dim_calendar VALUES
('2025-09-15', 2025, 9,  3, 'September', 'Q3', '2025-09', 2, true,  2025, 3),
('2025-10-15', 2025, 10, 4, 'October',   'Q4', '2025-10', 4, true,  2025, 4),
('2025-11-15', 2025, 11, 4, 'November',  'Q4', '2025-11', 7, false, 2025, 4),
('2025-12-15', 2025, 12, 4, 'December',  'Q4', '2025-12', 2, true,  2025, 4),
('2026-01-15', 2026, 1,  1, 'January',   'Q1', '2026-01', 4, true,  2026, 1),
('2026-02-15', 2026, 2,  1, 'February',  'Q1', '2026-02', 7, false, 2026, 1);

INSERT INTO v_dim_drugs_list_medispan VALUES
(1, 'DrugAlpha',    'alphalide',    'DrugAlpha',   '12345-6789-01', '10mg',  'Tablet',     'PharmaCo A',  'J45.0', 'Asthma',          'TC001', 'Respiratory Agents',  false, true);

INSERT INTO v_dim_drugs_list_medispan VALUES
(2, 'DrugBeta',     'betalol',      'DrugBeta',    '12345-6789-02', '20mg',  'Capsule',    'PharmaCo A',  'J45.0', 'Asthma',          'TC001', 'Respiratory Agents',  false, true);

INSERT INTO v_dim_drugs_list_medispan VALUES
(3, 'DrugGamma',    'gammazine',    'DrugGamma',   '22345-6789-01', '50mg',  'Tablet',     'PharmaCo B',  'J45.0', 'Asthma',          'TC001', 'Respiratory Agents',  false, true);

INSERT INTO v_dim_drugs_list_medispan VALUES
(4, 'DrugDelta',    'deltamycin',   'DrugDelta',   '22345-6789-02', '100mg', 'Injectable', 'PharmaCo B',  'J44.1', 'COPD',            'TC002', 'Bronchodilators',     false, true);

INSERT INTO v_dim_drugs_list_medispan VALUES
(5, 'DrugEpsilon',  'epsilonib',    'DrugEpsilon', '32345-6789-01', '5mg',   'Tablet',     'PharmaCo C',  'J44.1', 'COPD',            'TC002', 'Bronchodilators',     false, true);

INSERT INTO v_dim_drugs_list_medispan VALUES
(6, 'DrugZeta',     'zetafloxacin', 'DrugZeta',    '32345-6789-02', '250mg', 'Capsule',    'PharmaCo C',  'E11.9', 'Type 2 Diabetes', 'TC003', 'Antidiabetic Agents', false, true);

INSERT INTO v_dim_drugs_list_medispan VALUES
(7, 'GenericAlpha', 'alphalide',    NULL,           '42345-6789-01', '10mg',  'Tablet',     'GenericCo X', 'J45.0', 'Asthma',          'TC001', 'Respiratory Agents',  true,  true);

INSERT INTO v_dim_drugs_list_medispan VALUES
(8, 'DrugTheta',    'thetalol',     'DrugTheta',   '42345-6789-02', '25mg',  'Tablet',     'PharmaCo D',  'E11.9', 'Type 2 Diabetes', 'TC003', 'Antidiabetic Agents', false, true);

INSERT INTO v_dim_affiliates VALUES
(1, 'AFF001', 'PharmaCo A',  'Manufacturer', 'PharmaCo Holdings', 'East',     true),
(2, 'AFF002', 'PharmaCo B',  'Manufacturer', 'PharmaCo Holdings', 'West',     true),
(3, 'AFF003', 'PharmaCo C',  'Manufacturer', 'IndependentPharma', 'Central',  true),
(4, 'AFF004', 'PharmaCo D',  'Manufacturer', 'GlobalPharma Inc',  'South',    true),
(5, 'AFF005', 'GenericCo X', 'Manufacturer', 'GenericCo Group',   'National', true);

INSERT INTO v_dim_state VALUES
(1,  'TX', 'Texas',          'South',     'West South Central'),
(2,  'CA', 'California',     'West',      'Pacific'),
(3,  'NY', 'New York',       'Northeast', 'Middle Atlantic'),
(4,  'FL', 'Florida',        'South',     'South Atlantic'),
(5,  'IL', 'Illinois',       'Midwest',   'East North Central'),
(6,  'PA', 'Pennsylvania',   'Northeast', 'Middle Atlantic'),
(7,  'OH', 'Ohio',           'Midwest',   'East North Central'),
(8,  'GA', 'Georgia',        'South',     'South Atlantic'),
(9,  'NC', 'North Carolina', 'South',     'South Atlantic'),
(10, 'MI', 'Michigan',       'Midwest',   'East North Central');

INSERT INTO v_competitor_drugs VALUES
(1, 1, 3, 'J45.0', 'same_class', true),
(2, 1, 7, 'J45.0', 'substitute', true),
(3, 2, 3, 'J45.0', 'same_class', true),
(4, 3, 1, 'J45.0', 'same_class', true),
(5, 3, 2, 'J45.0', 'same_class', true),
(6, 4, 5, 'J44.1', 'same_class', true),
(7, 5, 4, 'J44.1', 'same_class', true),
(8, 6, 8, 'E11.9', 'same_class', true),
(9, 8, 6, 'E11.9', 'same_class', true);

INSERT INTO v_piiq_icd VALUES
(1, 'J45.0', 'Predominantly allergic asthma',        'Respiratory', 'Asthma',            true),
(2, 'J44.1', 'COPD with acute exacerbation',         'Respiratory', 'COPD',              true),
(3, 'E11.9', 'Type 2 diabetes without complication',  'Endocrine',  'Diabetes Mellitus', true),
(4, 'I10',   'Essential hypertension',                 'Circulatory','Hypertension',      true),
(5, 'C34.9', 'Malignant neoplasm of bronchus/lung',   'Oncology',   'Lung Cancer',       true);

INSERT INTO v_dim_piiq_payr VALUES
(1, 'PAYR001', 'BlueCross BlueShield', 'Commercial', true),
(2, 'PAYR002', 'Aetna',               'Commercial', true),
(3, 'PAYR003', 'UnitedHealthcare',     'Commercial', true),
(4, 'PAYR004', 'Medicare Part D',      'Medicare',   true),
(5, 'PAYR005', 'Medicaid',             'Medicaid',   true);

INSERT INTO v_dim_piiq_plan VALUES
(1, 'PLN001', 'BCBS PPO Gold',      'PPO', 1, true),
(2, 'PLN002', 'BCBS HMO Silver',    'HMO', 1, true),
(3, 'PLN003', 'Aetna PPO Standard', 'PPO', 2, true),
(4, 'PLN004', 'UHC Choice Plus',    'PPO', 3, true),
(5, 'PLN005', 'Medicare PDP',       'PDP', 4, true),
(6, 'PLN006', 'Medicaid FFS',       'FFS', 5, true);

INSERT INTO v_dim_piiq_pbr VALUES
(1,  '1234567890', 'Dr. Sarah Johnson',   'Pulmonology',       'TX', 'Houston',      '77001', true),
(2,  '1234567891', 'Dr. Michael Chen',    'Internal Medicine', 'CA', 'Los Angeles',  '90001', true),
(3,  '1234567892', 'Dr. Emily Williams',  'Pulmonology',       'NY', 'New York',     '10001', true),
(4,  '1234567893', 'Dr. James Brown',     'Family Medicine',   'FL', 'Miami',        '33101', true),
(5,  '1234567894', 'Dr. Lisa Davis',      'Endocrinology',     'IL', 'Chicago',      '60601', true),
(6,  '1234567895', 'Dr. Robert Wilson',   'Pulmonology',       'PA', 'Philadelphia', '19101', true),
(7,  '1234567896', 'Dr. Maria Garcia',    'Internal Medicine', 'OH', 'Columbus',     '43201', true),
(8,  '1234567897', 'Dr. David Martinez',  'Pulmonology',       'GA', 'Atlanta',      '30301', true),
(9,  '1234567898', 'Dr. Jennifer Lee',    'Family Medicine',   'NC', 'Charlotte',    '28201', true),
(10, '1234567899', 'Dr. Thomas Anderson', 'Endocrinology',     'MI', 'Detroit',      '48201', true);

INSERT INTO v_dim_smf_flag VALUES
(1, 'R', 'Retail Pharmacy',         true),
(2, 'M', 'Mail Order Pharmacy',     true),
(3, 'S', 'Specialty Pharmacy',      true),
(4, 'L', 'Long-Term Care Pharmacy', true);

INSERT INTO v_dim_oop_range VALUES
(1, 'OOP01', '$0 - $10',   0.00,    10.00,   true),
(2, 'OOP02', '$10 - $25',  10.01,   25.00,   true),
(3, 'OOP03', '$25 - $50',  25.01,   50.00,   true),
(4, 'OOP04', '$50 - $100', 50.01,   100.00,  true),
(5, 'OOP05', '$100+',      100.01,  9999.99, true);


-- ============================================================================
-- 5. FACT SAMPLE DATA
-- ============================================================================
-- Data design (mapped to priority questions):
--
-- PQ-001 "How has my drug performed over time?"
--   DrugAlpha DECLINING share: 0.34 -> 0.28 over 6 months
--   DrugGamma GAINING share: 0.22 -> 0.30
--   N/R patient counts shift: DrugAlpha losing new patients
--
-- PQ-002 "What has changed to explain performance?"
--   GenericAlpha entry visible from Oct 2025 (new generic competitor)
--   DrugGamma payer coverage expansion visible in Dec 2025 spike
--   Switch data shows patient outflow from DrugAlpha accelerating
--
-- PQ-003 "What actions to increase market share?"
--   Data shows states FL, GA, NC where DrugAlpha under-indexes
--   Prescribers 6-10 with high competitor new patient starts
--   Payer mix shows opportunity in Medicare/Medicaid segments
--
-- PQ-004 "Under-indexing states and prescribers with competitor new patients"
--   States GA, NC, MI: LOW DrugAlpha share but HIGH DrugGamma new patients
--   Prescribers 6-10: prescribe 3x more competitor new patients
--
-- PQ-005 "How many patients switched between drugs?"
--   Net loss accelerating for DrugAlpha (from net -15/mo to net -30/mo)
--   GenericAlpha cannibalizing DrugAlpha from Oct onward
--
-- PQ-006 "What factors influenced switching?"
--   Switch acceleration aligns with GenericAlpha launch
--   OOP cost: DrugAlpha patients in higher cost ranges switch more
--   State-level: FL and GA have highest switch-out rates
-- ============================================================================

-- === Sep 2025: DrugAlpha dominant, pre-generic ===
INSERT INTO v_fact_piiq_shipment VALUES
(1001, '2025-09-15', 1, 1, 1, 1, 1, 1, 1, 1, 2, 320, 9600.00, 14560.00, 2640.00, 11920.00, 0.3400, 45, 275, 320, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1002, '2025-09-15', 1, 1, 2, 2, 2, 3, 1, 1, 2, 290, 8700.00, 13195.00, 2392.50, 10802.50, 0.3300, 40, 250, 290, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1003, '2025-09-15', 1, 1, 3, 3, 3, 4, 1, 1, 3, 270, 8100.00, 12285.00, 2227.50, 10057.50, 0.3200, 38, 232, 270, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1004, '2025-09-15', 1, 1, 4, 4, 4, 5, 1, 1, 2, 250, 7500.00, 11375.00, 2062.50, 9312.50, 0.3100, 35, 215, 250, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1005, '2025-09-15', 1, 1, 5, 5, 5, 6, 1, 1, 2, 230, 6900.00, 10465.00, 1897.50, 8567.50, 0.3000, 32, 198, 230, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1006, '2025-09-15', 1, 1, 6, 6, 1, 1, 1, 1, 3, 140, 4200.00, 6370.00, 1155.00, 5215.00, 0.2200, 15, 125, 140, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1007, '2025-09-15', 1, 1, 7, 7, 2, 2, 1, 1, 3, 130, 3900.00, 5915.00, 1072.50, 4842.50, 0.2100, 14, 116, 130, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1008, '2025-09-15', 1, 1, 8, 8, 3, 3, 1, 1, 4, 110, 3300.00, 5005.00, 907.50, 4097.50, 0.1800, 10, 100, 110, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1009, '2025-09-15', 1, 1, 9, 9, 4, 4, 1, 1, 4, 100, 3000.00, 4550.00, 825.00, 3725.00, 0.1600, 8, 92, 100, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1010, '2025-09-15', 1, 1, 10, 10, 5, 5, 1, 1, 4, 90, 2700.00, 4095.00, 742.50, 3352.50, 0.1500, 7, 83, 90, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1011, '2025-09-15', 3, 2, 1, 1, 1, 1, 1, 1, 2, 200, 6000.00, 10200.00, 1650.00, 8550.00, 0.2200, 35, 165, 200, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1012, '2025-09-15', 3, 2, 2, 2, 2, 3, 1, 1, 2, 210, 6300.00, 10710.00, 1732.50, 8977.50, 0.2300, 38, 172, 210, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1013, '2025-09-15', 3, 2, 3, 3, 3, 4, 1, 1, 2, 190, 5700.00, 9690.00, 1567.50, 8122.50, 0.2100, 30, 160, 190, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1014, '2025-09-15', 3, 2, 4, 4, 4, 5, 1, 1, 2, 220, 6600.00, 11220.00, 1815.00, 9405.00, 0.2400, 40, 180, 220, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1015, '2025-09-15', 3, 2, 5, 5, 5, 6, 1, 1, 2, 180, 5400.00, 9180.00, 1485.00, 7695.00, 0.2000, 28, 152, 180, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1016, '2025-09-15', 3, 2, 6, 6, 1, 1, 1, 1, 2, 280, 8400.00, 14280.00, 2310.00, 11970.00, 0.3500, 55, 225, 280, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1017, '2025-09-15', 3, 2, 7, 7, 2, 2, 1, 1, 2, 300, 9000.00, 15300.00, 2475.00, 12825.00, 0.3700, 60, 240, 300, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1018, '2025-09-15', 3, 2, 8, 8, 3, 3, 1, 1, 2, 310, 9300.00, 15810.00, 2557.50, 13252.50, 0.3900, 65, 245, 310, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1019, '2025-09-15', 3, 2, 9, 9, 4, 4, 1, 1, 2, 290, 8700.00, 14790.00, 2392.50, 12397.50, 0.3600, 58, 232, 290, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(1020, '2025-09-15', 3, 2, 10, 10, 5, 5, 1, 1, 2, 305, 9150.00, 15555.00, 2516.25, 13038.75, 0.3800, 62, 243, 305, 30);

-- === Oct 2025: GenericAlpha enters, DrugAlpha starts eroding ===
INSERT INTO v_fact_piiq_shipment VALUES
(2001, '2025-10-15', 1, 1, 1, 1, 1, 1, 1, 1, 2, 305, 9150.00, 13882.50, 2517.38, 11365.13, 0.3250, 40, 265, 305, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2002, '2025-10-15', 1, 1, 2, 2, 2, 3, 1, 1, 2, 275, 8250.00, 12518.75, 2270.63, 10248.13, 0.3150, 36, 239, 275, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2003, '2025-10-15', 1, 1, 3, 3, 3, 4, 1, 1, 3, 255, 7650.00, 11606.25, 2105.06, 9501.19, 0.3050, 34, 221, 255, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2004, '2025-10-15', 1, 1, 4, 4, 4, 5, 1, 1, 2, 235, 7050.00, 10693.75, 1939.69, 8754.06, 0.2950, 30, 205, 235, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2005, '2025-10-15', 1, 1, 5, 5, 5, 6, 1, 1, 2, 218, 6540.00, 9923.00, 1800.15, 8122.85, 0.2850, 28, 190, 218, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2006, '2025-10-15', 1, 1, 6, 6, 1, 1, 1, 1, 3, 125, 3750.00, 5687.50, 1031.25, 4656.25, 0.2000, 12, 113, 125, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2007, '2025-10-15', 1, 1, 7, 7, 2, 2, 1, 1, 3, 118, 3540.00, 5371.00, 974.25, 4396.75, 0.1900, 11, 107, 118, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2008, '2025-10-15', 1, 1, 8, 8, 3, 3, 1, 1, 4, 100, 3000.00, 4550.00, 825.00, 3725.00, 0.1600, 8, 92, 100, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2009, '2025-10-15', 1, 1, 9, 9, 4, 4, 1, 1, 4, 90, 2700.00, 4095.00, 742.50, 3352.50, 0.1450, 6, 84, 90, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2010, '2025-10-15', 1, 1, 10, 10, 5, 5, 1, 1, 4, 80, 2400.00, 3640.00, 660.00, 2980.00, 0.1300, 5, 75, 80, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2011, '2025-10-15', 3, 2, 1, 1, 1, 1, 1, 1, 2, 220, 6600.00, 11220.00, 1815.00, 9405.00, 0.2400, 40, 180, 220, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2012, '2025-10-15', 3, 2, 2, 2, 2, 3, 1, 1, 2, 230, 6900.00, 11730.00, 1897.50, 9832.50, 0.2500, 42, 188, 230, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2013, '2025-10-15', 3, 2, 3, 3, 3, 4, 1, 1, 2, 210, 6300.00, 10710.00, 1732.50, 8977.50, 0.2300, 35, 175, 210, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2014, '2025-10-15', 3, 2, 4, 4, 4, 5, 1, 1, 2, 240, 7200.00, 12240.00, 1980.00, 10260.00, 0.2600, 45, 195, 240, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2015, '2025-10-15', 3, 2, 5, 5, 5, 6, 1, 1, 2, 195, 5850.00, 9945.00, 1608.75, 8336.25, 0.2150, 32, 163, 195, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2016, '2025-10-15', 3, 2, 6, 6, 1, 1, 1, 1, 2, 295, 8850.00, 15045.00, 2433.75, 12611.25, 0.3650, 60, 235, 295, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2017, '2025-10-15', 3, 2, 7, 7, 2, 2, 1, 1, 2, 315, 9450.00, 16065.00, 2598.75, 13466.25, 0.3850, 65, 250, 315, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2018, '2025-10-15', 3, 2, 8, 8, 3, 3, 1, 1, 2, 325, 9750.00, 16575.00, 2681.25, 13893.75, 0.4050, 70, 255, 325, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2019, '2025-10-15', 3, 2, 9, 9, 4, 4, 1, 1, 2, 305, 9150.00, 15555.00, 2516.25, 13038.75, 0.3750, 62, 243, 305, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2020, '2025-10-15', 3, 2, 10, 10, 5, 5, 1, 1, 2, 320, 9600.00, 16320.00, 2640.00, 13680.00, 0.4000, 68, 252, 320, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2021, '2025-10-15', 7, 5, 1, 1, 1, 1, 1, 1, 1, 30, 900.00, 810.00, 135.00, 675.00, 0.0350, 25, 5, 30, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2022, '2025-10-15', 7, 5, 2, 2, 2, 3, 1, 1, 1, 28, 840.00, 756.00, 126.00, 630.00, 0.0300, 22, 6, 28, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2023, '2025-10-15', 7, 5, 3, 3, 3, 4, 1, 1, 1, 25, 750.00, 675.00, 112.50, 562.50, 0.0280, 20, 5, 25, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2024, '2025-10-15', 7, 5, 4, 4, 4, 5, 1, 1, 1, 22, 660.00, 594.00, 99.00, 495.00, 0.0250, 18, 4, 22, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(2025, '2025-10-15', 7, 5, 5, 5, 5, 6, 1, 1, 1, 20, 600.00, 540.00, 90.00, 450.00, 0.0220, 16, 4, 20, 30);

-- === Nov 2025: Decline continues ===
INSERT INTO v_fact_piiq_shipment VALUES
(3001, '2025-11-15', 1, 1, 1, 1, 1, 1, 1, 1, 2, 290, 8700.00, 13195.00, 2392.50, 10802.50, 0.3100, 36, 254, 290, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3002, '2025-11-15', 1, 1, 2, 2, 2, 3, 1, 1, 2, 260, 7800.00, 11830.00, 2145.00, 9685.00, 0.3000, 32, 228, 260, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3003, '2025-11-15', 1, 1, 3, 3, 3, 4, 1, 1, 3, 240, 7200.00, 10920.00, 1980.00, 8940.00, 0.2900, 30, 210, 240, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3004, '2025-11-15', 1, 1, 4, 4, 4, 5, 1, 1, 2, 220, 6600.00, 10010.00, 1815.00, 8195.00, 0.2800, 26, 194, 220, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3005, '2025-11-15', 1, 1, 5, 5, 5, 6, 1, 1, 2, 205, 6150.00, 9327.50, 1691.25, 7636.25, 0.2700, 24, 181, 205, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3006, '2025-11-15', 1, 1, 6, 6, 1, 1, 1, 1, 3, 115, 3450.00, 5232.50, 949.13, 4283.38, 0.1850, 10, 105, 115, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3007, '2025-11-15', 1, 1, 7, 7, 2, 2, 1, 1, 3, 108, 3240.00, 4914.00, 891.00, 4023.00, 0.1750, 9, 99, 108, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3008, '2025-11-15', 1, 1, 8, 8, 3, 3, 1, 1, 4, 92, 2760.00, 4186.00, 759.00, 3427.00, 0.1500, 7, 85, 92, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3009, '2025-11-15', 1, 1, 9, 9, 4, 4, 1, 1, 4, 82, 2460.00, 3731.00, 676.50, 3054.50, 0.1350, 5, 77, 82, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3010, '2025-11-15', 1, 1, 10, 10, 5, 5, 1, 1, 4, 72, 2160.00, 3276.00, 594.00, 2682.00, 0.1200, 4, 68, 72, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3011, '2025-11-15', 3, 2, 1, 1, 1, 1, 1, 1, 2, 235, 7050.00, 11985.00, 1938.75, 10046.25, 0.2550, 44, 191, 235, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3012, '2025-11-15', 3, 2, 2, 2, 2, 3, 1, 1, 2, 245, 7350.00, 12495.00, 2021.25, 10473.75, 0.2650, 46, 199, 245, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3013, '2025-11-15', 3, 2, 3, 3, 3, 4, 1, 1, 2, 225, 6750.00, 11475.00, 1856.25, 9618.75, 0.2450, 38, 187, 225, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3014, '2025-11-15', 3, 2, 4, 4, 4, 5, 1, 1, 2, 255, 7650.00, 13005.00, 2103.75, 10901.25, 0.2750, 48, 207, 255, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3015, '2025-11-15', 3, 2, 5, 5, 5, 6, 1, 1, 2, 210, 6300.00, 10710.00, 1732.50, 8977.50, 0.2300, 35, 175, 210, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3016, '2025-11-15', 3, 2, 6, 6, 1, 1, 1, 1, 2, 310, 9300.00, 15810.00, 2557.50, 13252.50, 0.3800, 65, 245, 310, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3017, '2025-11-15', 3, 2, 7, 7, 2, 2, 1, 1, 2, 330, 9900.00, 16830.00, 2722.50, 14107.50, 0.4000, 70, 260, 330, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3018, '2025-11-15', 3, 2, 8, 8, 3, 3, 1, 1, 2, 340, 10200.00, 17340.00, 2805.00, 14535.00, 0.4200, 75, 265, 340, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3019, '2025-11-15', 3, 2, 9, 9, 4, 4, 1, 1, 2, 320, 9600.00, 16320.00, 2640.00, 13680.00, 0.3900, 66, 254, 320, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3020, '2025-11-15', 3, 2, 10, 10, 5, 5, 1, 1, 2, 335, 10050.00, 17085.00, 2763.75, 14321.25, 0.4150, 72, 263, 335, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3021, '2025-11-15', 7, 5, 1, 1, 1, 1, 1, 1, 1, 48, 1440.00, 1296.00, 216.00, 1080.00, 0.0520, 38, 10, 48, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3022, '2025-11-15', 7, 5, 2, 2, 2, 3, 1, 1, 1, 45, 1350.00, 1215.00, 202.50, 1012.50, 0.0480, 35, 10, 45, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3023, '2025-11-15', 7, 5, 3, 3, 3, 4, 1, 1, 1, 40, 1200.00, 1080.00, 180.00, 900.00, 0.0430, 32, 8, 40, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3024, '2025-11-15', 7, 5, 4, 4, 4, 5, 1, 1, 1, 38, 1140.00, 1026.00, 171.00, 855.00, 0.0400, 30, 8, 38, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(3025, '2025-11-15', 7, 5, 5, 5, 5, 6, 1, 1, 1, 35, 1050.00, 945.00, 157.50, 787.50, 0.0370, 28, 7, 35, 30);

-- === Dec 2025: DrugGamma coverage expansion spike ===
INSERT INTO v_fact_piiq_shipment VALUES
(4001, '2025-12-15', 1, 1, 1, 1, 1, 1, 1, 1, 2, 275, 8250.00, 12518.75, 2270.63, 10248.13, 0.2950, 32, 243, 275, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4002, '2025-12-15', 1, 1, 2, 2, 2, 3, 1, 1, 2, 248, 7440.00, 11284.00, 2046.00, 9238.00, 0.2850, 28, 220, 248, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4003, '2025-12-15', 1, 1, 3, 3, 3, 4, 1, 1, 3, 228, 6840.00, 10374.00, 1881.00, 8493.00, 0.2750, 26, 202, 228, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4004, '2025-12-15', 1, 1, 4, 4, 4, 5, 1, 1, 2, 210, 6300.00, 9555.00, 1732.50, 7822.50, 0.2650, 22, 188, 210, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4005, '2025-12-15', 1, 1, 5, 5, 5, 6, 1, 1, 2, 195, 5850.00, 8872.50, 1608.75, 7263.75, 0.2550, 20, 175, 195, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4006, '2025-12-15', 1, 1, 6, 6, 1, 1, 1, 1, 3, 105, 3150.00, 4777.50, 866.25, 3911.25, 0.1700, 8, 97, 105, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4007, '2025-12-15', 1, 1, 7, 7, 2, 2, 1, 1, 3, 98, 2940.00, 4459.00, 808.50, 3650.50, 0.1600, 7, 91, 98, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4008, '2025-12-15', 1, 1, 8, 8, 3, 3, 1, 1, 4, 85, 2550.00, 3867.50, 701.25, 3166.25, 0.1400, 5, 80, 85, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4009, '2025-12-15', 1, 1, 9, 9, 4, 4, 1, 1, 4, 75, 2250.00, 3412.50, 618.75, 2793.75, 0.1250, 4, 71, 75, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4010, '2025-12-15', 1, 1, 10, 10, 5, 5, 1, 1, 4, 65, 1950.00, 2957.50, 536.25, 2421.25, 0.1100, 3, 62, 65, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4011, '2025-12-15', 3, 2, 1, 1, 1, 1, 1, 1, 2, 260, 7800.00, 13260.00, 2145.00, 11115.00, 0.2800, 50, 210, 260, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4012, '2025-12-15', 3, 2, 2, 2, 2, 3, 1, 1, 2, 270, 8100.00, 13770.00, 2227.50, 11542.50, 0.2900, 52, 218, 270, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4013, '2025-12-15', 3, 2, 3, 3, 3, 4, 1, 1, 2, 250, 7500.00, 12750.00, 2062.50, 10687.50, 0.2700, 45, 205, 250, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4014, '2025-12-15', 3, 2, 4, 4, 4, 5, 1, 1, 2, 280, 8400.00, 14280.00, 2310.00, 11970.00, 0.3000, 55, 225, 280, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4015, '2025-12-15', 3, 2, 5, 5, 5, 6, 1, 1, 2, 235, 7050.00, 11985.00, 1938.75, 10046.25, 0.2550, 40, 195, 235, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4016, '2025-12-15', 3, 2, 6, 6, 1, 1, 1, 1, 2, 340, 10200.00, 17340.00, 2805.00, 14535.00, 0.4100, 75, 265, 340, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4017, '2025-12-15', 3, 2, 7, 7, 2, 2, 1, 1, 2, 355, 10650.00, 18105.00, 2928.75, 15176.25, 0.4300, 80, 275, 355, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4018, '2025-12-15', 3, 2, 8, 8, 3, 3, 1, 1, 2, 365, 10950.00, 18615.00, 3011.25, 15603.75, 0.4500, 85, 280, 365, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4019, '2025-12-15', 3, 2, 9, 9, 4, 4, 1, 1, 2, 345, 10350.00, 17595.00, 2846.25, 14748.75, 0.4200, 78, 267, 345, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4020, '2025-12-15', 3, 2, 10, 10, 5, 5, 1, 1, 2, 360, 10800.00, 18360.00, 2970.00, 15390.00, 0.4400, 82, 278, 360, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4021, '2025-12-15', 7, 5, 1, 1, 1, 1, 1, 1, 1, 65, 1950.00, 1755.00, 292.50, 1462.50, 0.0700, 50, 15, 65, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4022, '2025-12-15', 7, 5, 2, 2, 2, 3, 1, 1, 1, 60, 1800.00, 1620.00, 270.00, 1350.00, 0.0650, 46, 14, 60, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4023, '2025-12-15', 7, 5, 3, 3, 3, 4, 1, 1, 1, 55, 1650.00, 1485.00, 247.50, 1237.50, 0.0600, 42, 13, 55, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4024, '2025-12-15', 7, 5, 4, 4, 4, 5, 1, 1, 1, 52, 1560.00, 1404.00, 234.00, 1170.00, 0.0550, 40, 12, 52, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(4025, '2025-12-15', 7, 5, 5, 5, 5, 6, 1, 1, 1, 48, 1440.00, 1296.00, 216.00, 1080.00, 0.0520, 38, 10, 48, 30);

-- === Jan 2026: Trend continues ===
INSERT INTO v_fact_piiq_shipment VALUES
(5001, '2026-01-15', 1, 1, 1, 1, 1, 1, 1, 1, 2, 262, 7860.00, 11921.00, 2161.50, 9759.50, 0.2850, 28, 234, 262, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5002, '2026-01-15', 1, 1, 2, 2, 2, 3, 1, 1, 2, 235, 7050.00, 10693.75, 1939.69, 8754.06, 0.2750, 25, 210, 235, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5003, '2026-01-15', 1, 1, 3, 3, 3, 4, 1, 1, 3, 218, 6540.00, 9919.00, 1799.25, 8119.75, 0.2650, 22, 196, 218, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5004, '2026-01-15', 1, 1, 4, 4, 4, 5, 1, 1, 2, 200, 6000.00, 9100.00, 1650.00, 7450.00, 0.2550, 18, 182, 200, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5005, '2026-01-15', 1, 1, 5, 5, 5, 6, 1, 1, 2, 188, 5640.00, 8554.00, 1551.00, 7003.00, 0.2450, 16, 172, 188, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5006, '2026-01-15', 1, 1, 6, 6, 1, 1, 1, 1, 3, 95, 2850.00, 4322.50, 784.13, 3538.38, 0.1550, 6, 89, 95, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5007, '2026-01-15', 1, 1, 7, 7, 2, 2, 1, 1, 3, 88, 2640.00, 4004.00, 726.00, 3278.00, 0.1450, 5, 83, 88, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5008, '2026-01-15', 1, 1, 8, 8, 3, 3, 1, 1, 4, 78, 2340.00, 3549.00, 643.50, 2905.50, 0.1300, 4, 74, 78, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5009, '2026-01-15', 1, 1, 9, 9, 4, 4, 1, 1, 4, 68, 2040.00, 3094.00, 561.00, 2533.00, 0.1150, 3, 65, 68, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5010, '2026-01-15', 1, 1, 10, 10, 5, 5, 1, 1, 4, 58, 1740.00, 2639.00, 478.50, 2160.50, 0.1000, 2, 56, 58, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5011, '2026-01-15', 3, 2, 1, 1, 1, 1, 1, 1, 2, 272, 8160.00, 13872.00, 2244.00, 11628.00, 0.2900, 52, 220, 272, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5012, '2026-01-15', 3, 2, 2, 2, 2, 3, 1, 1, 2, 282, 8460.00, 14382.00, 2326.50, 12055.50, 0.3000, 55, 227, 282, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5013, '2026-01-15', 3, 2, 3, 3, 3, 4, 1, 1, 2, 262, 7860.00, 13362.00, 2161.50, 11200.50, 0.2800, 48, 214, 262, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5014, '2026-01-15', 3, 2, 4, 4, 4, 5, 1, 1, 2, 292, 8760.00, 14892.00, 2409.00, 12483.00, 0.3100, 58, 234, 292, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5015, '2026-01-15', 3, 2, 5, 5, 5, 6, 1, 1, 2, 248, 7440.00, 12648.00, 2046.00, 10602.00, 0.2650, 42, 206, 248, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5016, '2026-01-15', 3, 2, 6, 6, 1, 1, 1, 1, 2, 355, 10650.00, 18105.00, 2928.75, 15176.25, 0.4250, 80, 275, 355, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5017, '2026-01-15', 3, 2, 7, 7, 2, 2, 1, 1, 2, 370, 11100.00, 18870.00, 3052.50, 15817.50, 0.4450, 85, 285, 370, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5018, '2026-01-15', 3, 2, 8, 8, 3, 3, 1, 1, 2, 380, 11400.00, 19380.00, 3135.00, 16245.00, 0.4650, 90, 290, 380, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5019, '2026-01-15', 3, 2, 9, 9, 4, 4, 1, 1, 2, 360, 10800.00, 18360.00, 2970.00, 15390.00, 0.4300, 82, 278, 360, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5020, '2026-01-15', 3, 2, 10, 10, 5, 5, 1, 1, 2, 375, 11250.00, 19125.00, 3093.75, 16031.25, 0.4500, 88, 287, 375, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5021, '2026-01-15', 7, 5, 1, 1, 1, 1, 1, 1, 1, 82, 2460.00, 2214.00, 369.00, 1845.00, 0.0880, 62, 20, 82, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5022, '2026-01-15', 7, 5, 2, 2, 2, 3, 1, 1, 1, 78, 2340.00, 2106.00, 351.00, 1755.00, 0.0830, 58, 20, 78, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5023, '2026-01-15', 7, 5, 3, 3, 3, 4, 1, 1, 1, 72, 2160.00, 1944.00, 324.00, 1620.00, 0.0770, 54, 18, 72, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5024, '2026-01-15', 7, 5, 4, 4, 4, 5, 1, 1, 1, 68, 2040.00, 1836.00, 306.00, 1530.00, 0.0730, 52, 16, 68, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(5025, '2026-01-15', 7, 5, 5, 5, 5, 6, 1, 1, 1, 62, 1860.00, 1674.00, 279.00, 1395.00, 0.0680, 48, 14, 62, 30);

-- === Feb 2026: Latest month ===
INSERT INTO v_fact_piiq_shipment VALUES
(6001, '2026-02-15', 1, 1, 1, 1, 1, 1, 1, 1, 2, 250, 7500.00, 11375.00, 2062.50, 9312.50, 0.2750, 24, 226, 250, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6002, '2026-02-15', 1, 1, 2, 2, 2, 3, 1, 1, 2, 225, 6750.00, 10237.50, 1856.25, 8381.25, 0.2650, 22, 203, 225, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6003, '2026-02-15', 1, 1, 3, 3, 3, 4, 1, 1, 3, 208, 6240.00, 9464.00, 1716.00, 7748.00, 0.2550, 20, 188, 208, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6004, '2026-02-15', 1, 1, 4, 4, 4, 5, 1, 1, 2, 192, 5760.00, 8736.00, 1584.00, 7152.00, 0.2450, 16, 176, 192, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6005, '2026-02-15', 1, 1, 5, 5, 5, 6, 1, 1, 2, 180, 5400.00, 8190.00, 1485.00, 6705.00, 0.2350, 14, 166, 180, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6006, '2026-02-15', 1, 1, 6, 6, 1, 1, 1, 1, 3, 88, 2640.00, 4004.00, 726.00, 3278.00, 0.1450, 5, 83, 88, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6007, '2026-02-15', 1, 1, 7, 7, 2, 2, 1, 1, 3, 80, 2400.00, 3640.00, 660.00, 2980.00, 0.1350, 4, 76, 80, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6008, '2026-02-15', 1, 1, 8, 8, 3, 3, 1, 1, 4, 72, 2160.00, 3276.00, 594.00, 2682.00, 0.1200, 3, 69, 72, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6009, '2026-02-15', 1, 1, 9, 9, 4, 4, 1, 1, 4, 62, 1860.00, 2821.00, 511.50, 2309.50, 0.1050, 2, 60, 62, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6010, '2026-02-15', 1, 1, 10, 10, 5, 5, 1, 1, 4, 52, 1560.00, 2366.00, 429.00, 1937.00, 0.0900, 1, 51, 52, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6011, '2026-02-15', 3, 2, 1, 1, 1, 1, 1, 1, 2, 285, 8550.00, 14535.00, 2351.25, 12183.75, 0.3000, 55, 230, 285, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6012, '2026-02-15', 3, 2, 2, 2, 2, 3, 1, 1, 2, 295, 8850.00, 15045.00, 2433.75, 12611.25, 0.3100, 58, 237, 295, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6013, '2026-02-15', 3, 2, 3, 3, 3, 4, 1, 1, 2, 275, 8250.00, 14025.00, 2268.75, 11756.25, 0.2900, 50, 225, 275, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6014, '2026-02-15', 3, 2, 4, 4, 4, 5, 1, 1, 2, 305, 9150.00, 15555.00, 2516.25, 13038.75, 0.3200, 60, 245, 305, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6015, '2026-02-15', 3, 2, 5, 5, 5, 6, 1, 1, 2, 260, 7800.00, 13260.00, 2145.00, 11115.00, 0.2750, 45, 215, 260, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6016, '2026-02-15', 3, 2, 6, 6, 1, 1, 1, 1, 2, 368, 11040.00, 18768.00, 3036.00, 15732.00, 0.4400, 85, 283, 368, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6017, '2026-02-15', 3, 2, 7, 7, 2, 2, 1, 1, 2, 385, 11550.00, 19635.00, 3176.25, 16458.75, 0.4600, 90, 295, 385, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6018, '2026-02-15', 3, 2, 8, 8, 3, 3, 1, 1, 2, 395, 11850.00, 20145.00, 3258.75, 16886.25, 0.4800, 95, 300, 395, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6019, '2026-02-15', 3, 2, 9, 9, 4, 4, 1, 1, 2, 372, 11160.00, 18972.00, 3069.00, 15903.00, 0.4450, 86, 286, 372, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6020, '2026-02-15', 3, 2, 10, 10, 5, 5, 1, 1, 2, 390, 11700.00, 19890.00, 3217.50, 16672.50, 0.4700, 92, 298, 390, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6021, '2026-02-15', 7, 5, 1, 1, 1, 1, 1, 1, 1, 95, 2850.00, 2565.00, 427.50, 2137.50, 0.1020, 72, 23, 95, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6022, '2026-02-15', 7, 5, 2, 2, 2, 3, 1, 1, 1, 90, 2700.00, 2430.00, 405.00, 2025.00, 0.0960, 68, 22, 90, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6023, '2026-02-15', 7, 5, 3, 3, 3, 4, 1, 1, 1, 85, 2550.00, 2295.00, 382.50, 1912.50, 0.0910, 65, 20, 85, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6024, '2026-02-15', 7, 5, 4, 4, 4, 5, 1, 1, 1, 80, 2400.00, 2160.00, 360.00, 1800.00, 0.0860, 62, 18, 80, 30);

INSERT INTO v_fact_piiq_shipment VALUES
(6025, '2026-02-15', 7, 5, 5, 5, 5, 6, 1, 1, 1, 75, 2250.00, 2025.00, 337.50, 1687.50, 0.0810, 58, 17, 75, 30);


-- v_fact_piiq_shipment_medispan (Summary Snapshot aggregates)
INSERT INTO v_fact_piiq_shipment_medispan VALUES
(101, '2025-09-15', 1, 1, 1, 1, 1360, 40800.00, 61880.00, 0.3400, 190, 1170, 1360);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(102, '2025-09-15', 3, 2, 1, 1, 1000, 30000.00, 51000.00, 0.2200, 180, 820, 1000);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(103, '2025-10-15', 1, 1, 1, 1, 1288, 38640.00, 58618.00, 0.3250, 170, 1118, 1288);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(104, '2025-10-15', 3, 2, 1, 1, 1095, 32850.00, 55845.00, 0.2400, 194, 901, 1095);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(105, '2025-10-15', 7, 5, 1, 1, 125, 3750.00, 3375.00, 0.0300, 101, 24, 125);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(106, '2025-11-15', 1, 1, 1, 1, 1215, 36450.00, 55282.50, 0.3100, 152, 1063, 1215);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(107, '2025-11-15', 3, 2, 1, 1, 1170, 35100.00, 59670.00, 0.2550, 210, 960, 1170);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(108, '2025-11-15', 7, 5, 1, 1, 206, 6180.00, 5562.00, 0.0480, 163, 43, 206);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(109, '2025-12-15', 1, 1, 1, 1, 1156, 34680.00, 52581.00, 0.2950, 128, 1028, 1156);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(110, '2025-12-15', 3, 2, 1, 1, 1265, 37950.00, 64515.00, 0.2800, 235, 1030, 1265);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(111, '2025-12-15', 7, 5, 1, 1, 280, 8400.00, 7560.00, 0.0650, 216, 64, 280);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(112, '2026-01-15', 1, 1, 1, 1, 1103, 33090.00, 50186.50, 0.2850, 108, 995, 1103);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(113, '2026-01-15', 3, 2, 1, 1, 1356, 40680.00, 69156.00, 0.2900, 255, 1101, 1356);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(114, '2026-01-15', 7, 5, 1, 1, 362, 10860.00, 9774.00, 0.0830, 274, 88, 362);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(115, '2026-02-15', 1, 1, 1, 1, 1055, 31650.00, 48002.50, 0.2750, 92, 963, 1055);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(116, '2026-02-15', 3, 2, 1, 1, 1420, 42600.00, 72420.00, 0.3000, 275, 1145, 1420);

INSERT INTO v_fact_piiq_shipment_medispan VALUES
(117, '2026-02-15', 7, 5, 1, 1, 425, 12750.00, 11475.00, 0.1020, 325, 100, 425);


-- v_fact_piiq_adherence_medispan
INSERT INTO v_fact_piiq_adherence_medispan VALUES
(201, '2025-09-15', 1, 1, 0.8200, 820, 180, 1000, 29.0, 4.5);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(202, '2025-09-15', 3, 2, 0.7800, 624, 176, 800, 27.5, 5.8);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(203, '2025-10-15', 1, 1, 0.8100, 810, 190, 1000, 28.8, 4.7);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(204, '2025-10-15', 3, 2, 0.7900, 632, 168, 800, 27.8, 5.5);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(205, '2025-10-15', 7, 5, 0.7200, 180, 70, 250, 26.0, 7.2);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(206, '2025-11-15', 1, 1, 0.8000, 800, 200, 1000, 28.5, 4.9);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(207, '2025-11-15', 3, 2, 0.8000, 640, 160, 800, 28.0, 5.3);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(208, '2025-11-15', 7, 5, 0.7100, 213, 87, 300, 25.8, 7.5);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(209, '2025-12-15', 1, 1, 0.7900, 790, 210, 1000, 28.2, 5.1);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(210, '2025-12-15', 3, 2, 0.8100, 648, 152, 800, 28.2, 5.0);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(211, '2025-12-15', 7, 5, 0.7000, 245, 105, 350, 25.5, 7.8);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(212, '2026-01-15', 1, 1, 0.7800, 780, 220, 1000, 28.0, 5.3);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(213, '2026-01-15', 3, 2, 0.8200, 656, 144, 800, 28.5, 4.8);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(214, '2026-01-15', 7, 5, 0.7100, 284, 116, 400, 25.5, 7.6);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(215, '2026-02-15', 1, 1, 0.7700, 770, 230, 1000, 27.8, 5.5);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(216, '2026-02-15', 3, 2, 0.8300, 664, 136, 800, 28.8, 4.6);

INSERT INTO v_fact_piiq_adherence_medispan VALUES
(217, '2026-02-15', 7, 5, 0.7200, 324, 126, 450, 26.0, 7.3);


-- v_fact_piiq_switch_medispan (PQ-005, PQ-006)
-- DrugAlpha to DrugGamma LOSSES (accelerating)
INSERT INTO v_fact_piiq_switch_medispan VALUES
(301, '2025-09-15', 1, 3, 1, 1, 1, 45, 'loss', 0.0350);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(302, '2025-09-15', 1, 3, 1, 4, 1, 40, 'loss', 0.0320);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(303, '2025-10-15', 1, 3, 1, 1, 1, 55, 'loss', 0.0430);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(304, '2025-10-15', 1, 3, 1, 4, 1, 48, 'loss', 0.0380);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(305, '2025-11-15', 1, 3, 1, 1, 1, 62, 'loss', 0.0490);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(306, '2025-11-15', 1, 3, 1, 4, 1, 55, 'loss', 0.0440);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(307, '2025-12-15', 1, 3, 1, 1, 1, 72, 'loss', 0.0580);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(308, '2025-12-15', 1, 3, 1, 4, 1, 65, 'loss', 0.0520);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(309, '2026-01-15', 1, 3, 1, 1, 1, 80, 'loss', 0.0650);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(310, '2026-01-15', 1, 3, 1, 4, 1, 70, 'loss', 0.0560);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(311, '2026-02-15', 1, 3, 1, 1, 1, 88, 'loss', 0.0710);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(312, '2026-02-15', 1, 3, 1, 4, 1, 75, 'loss', 0.0600);

-- DrugGamma to DrugAlpha GAINS (slower, declining)
INSERT INTO v_fact_piiq_switch_medispan VALUES
(313, '2025-09-15', 3, 1, 2, 1, 1, 30, 'gain', 0.0250);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(314, '2025-10-15', 3, 1, 2, 1, 1, 28, 'gain', 0.0220);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(315, '2025-11-15', 3, 1, 2, 1, 1, 25, 'gain', 0.0200);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(316, '2025-12-15', 3, 1, 2, 1, 1, 22, 'gain', 0.0175);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(317, '2026-01-15', 3, 1, 2, 1, 1, 20, 'gain', 0.0160);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(318, '2026-02-15', 3, 1, 2, 1, 1, 18, 'gain', 0.0145);

-- DrugAlpha to GenericAlpha LOSSES (starts Oct, generic cannibalization)
INSERT INTO v_fact_piiq_switch_medispan VALUES
(319, '2025-10-15', 1, 7, 1, 1, 1, 22, 'loss', 0.0175);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(320, '2025-10-15', 1, 7, 1, 2, 1, 20, 'loss', 0.0160);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(321, '2025-11-15', 1, 7, 1, 1, 1, 35, 'loss', 0.0280);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(322, '2025-11-15', 1, 7, 1, 2, 1, 30, 'loss', 0.0240);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(323, '2025-12-15', 1, 7, 1, 1, 1, 48, 'loss', 0.0385);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(324, '2025-12-15', 1, 7, 1, 2, 1, 42, 'loss', 0.0340);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(325, '2026-01-15', 1, 7, 1, 1, 1, 58, 'loss', 0.0470);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(326, '2026-01-15', 1, 7, 1, 2, 1, 52, 'loss', 0.0420);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(327, '2026-02-15', 1, 7, 1, 1, 1, 68, 'loss', 0.0550);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(328, '2026-02-15', 1, 7, 1, 2, 1, 60, 'loss', 0.0480);

-- DrugDelta to DrugEpsilon (COPD class)
INSERT INTO v_fact_piiq_switch_medispan VALUES
(329, '2025-09-15', 4, 5, 2, 1, 2, 15, 'loss', 0.0200);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(330, '2025-10-15', 4, 5, 2, 1, 2, 18, 'loss', 0.0240);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(331, '2025-11-15', 4, 5, 2, 1, 2, 20, 'loss', 0.0270);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(332, '2025-12-15', 4, 5, 2, 1, 2, 22, 'loss', 0.0290);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(333, '2026-01-15', 4, 5, 2, 1, 2, 25, 'loss', 0.0330);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(334, '2026-02-15', 4, 5, 2, 1, 2, 28, 'loss', 0.0370);

-- DrugZeta to DrugTheta (Diabetes class)
INSERT INTO v_fact_piiq_switch_medispan VALUES
(335, '2025-09-15', 6, 8, 3, 5, 3, 12, 'loss', 0.0180);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(336, '2025-10-15', 6, 8, 3, 5, 3, 14, 'loss', 0.0210);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(337, '2025-11-15', 6, 8, 3, 5, 3, 16, 'loss', 0.0240);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(338, '2025-12-15', 6, 8, 3, 5, 3, 18, 'loss', 0.0270);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(339, '2026-01-15', 6, 8, 3, 5, 3, 20, 'loss', 0.0300);

INSERT INTO v_fact_piiq_switch_medispan VALUES
(340, '2026-02-15', 6, 8, 3, 5, 3, 22, 'loss', 0.0330);


-- v_fact_piiq_copd_medispan
INSERT INTO v_fact_piiq_copd_medispan VALUES
(401, '2025-09-15', 4, 2, 1, 350, 520, 0.7200, 28600.00, 0.5500);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(402, '2025-09-15', 5, 3, 1, 280, 410, 0.6800, 22550.00, 0.4500);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(403, '2025-10-15', 4, 2, 1, 340, 505, 0.7100, 27775.00, 0.5350);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(404, '2025-10-15', 5, 3, 1, 295, 432, 0.6900, 23760.00, 0.4650);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(405, '2025-11-15', 4, 2, 1, 330, 490, 0.7000, 26950.00, 0.5200);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(406, '2025-11-15', 5, 3, 1, 310, 455, 0.7000, 25025.00, 0.4800);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(407, '2025-12-15', 4, 2, 1, 318, 472, 0.6900, 25960.00, 0.5050);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(408, '2025-12-15', 5, 3, 1, 325, 478, 0.7100, 26290.00, 0.4950);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(409, '2026-01-15', 4, 2, 1, 305, 455, 0.6800, 25025.00, 0.4900);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(410, '2026-01-15', 5, 3, 1, 338, 498, 0.7200, 27390.00, 0.5100);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(411, '2026-02-15', 4, 2, 1, 295, 440, 0.6700, 24200.00, 0.4750);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(412, '2026-02-15', 5, 3, 1, 350, 520, 0.7300, 28600.00, 0.5250);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(413, '2025-09-15', 4, 2, 3, 200, 298, 0.7300, 16390.00, 0.5600);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(414, '2025-09-15', 5, 3, 3, 160, 235, 0.6700, 12925.00, 0.4400);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(415, '2025-10-15', 4, 2, 3, 195, 290, 0.7200, 15950.00, 0.5450);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(416, '2025-10-15', 5, 3, 3, 170, 250, 0.6800, 13750.00, 0.4550);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(417, '2025-11-15', 4, 2, 3, 188, 280, 0.7100, 15400.00, 0.5300);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(418, '2025-11-15', 5, 3, 3, 180, 264, 0.6900, 14520.00, 0.4700);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(419, '2025-12-15', 4, 2, 3, 180, 268, 0.7000, 14740.00, 0.5150);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(420, '2025-12-15', 5, 3, 3, 188, 276, 0.7000, 15180.00, 0.4850);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(421, '2026-01-15', 4, 2, 3, 172, 256, 0.6900, 14080.00, 0.5000);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(422, '2026-01-15', 5, 3, 3, 198, 292, 0.7100, 16060.00, 0.5000);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(423, '2026-02-15', 4, 2, 3, 165, 245, 0.6800, 13475.00, 0.4850);

INSERT INTO v_fact_piiq_copd_medispan VALUES
(424, '2026-02-15', 5, 3, 3, 208, 308, 0.7200, 16940.00, 0.5150);


-- ============================================================================
-- 6. VERIFICATION QUERIES
-- ============================================================================

SELECT 'v_dim_calendar' AS tbl, COUNT(*) AS rows FROM v_dim_calendar
UNION ALL SELECT 'v_dim_drugs_list_medispan', COUNT(*) FROM v_dim_drugs_list_medispan
UNION ALL SELECT 'v_dim_affiliates',          COUNT(*) FROM v_dim_affiliates
UNION ALL SELECT 'v_dim_state',               COUNT(*) FROM v_dim_state
UNION ALL SELECT 'v_competitor_drugs',        COUNT(*) FROM v_competitor_drugs
UNION ALL SELECT 'v_piiq_icd',                COUNT(*) FROM v_piiq_icd
UNION ALL SELECT 'v_dim_piiq_payr',           COUNT(*) FROM v_dim_piiq_payr
UNION ALL SELECT 'v_dim_piiq_plan',           COUNT(*) FROM v_dim_piiq_plan
UNION ALL SELECT 'v_dim_piiq_pbr',            COUNT(*) FROM v_dim_piiq_pbr
UNION ALL SELECT 'v_dim_smf_flag',            COUNT(*) FROM v_dim_smf_flag
UNION ALL SELECT 'v_dim_oop_range',           COUNT(*) FROM v_dim_oop_range
UNION ALL SELECT 'v_fact_piiq_shipment',      COUNT(*) FROM v_fact_piiq_shipment
UNION ALL SELECT 'v_fact_shipment_medispan',  COUNT(*) FROM v_fact_piiq_shipment_medispan
UNION ALL SELECT 'v_fact_adherence_medispan', COUNT(*) FROM v_fact_piiq_adherence_medispan
UNION ALL SELECT 'v_fact_switch_medispan',    COUNT(*) FROM v_fact_piiq_switch_medispan
UNION ALL SELECT 'v_fact_copd_medispan',      COUNT(*) FROM v_fact_piiq_copd_medispan
ORDER BY tbl;

-- PQ-001: Drug performance over time (share trend)
SELECT c.year_month, d.drug_name,
       SUM(f.shpmt_cnt) AS total_shipments,
       ROUND(AVG(f.pct_share), 4) AS avg_share,
       SUM(f.new_patient_cnt) AS new_patients,
       SUM(f.returning_patient_cnt) AS returning_patients,
       SUM(f.total_patient_cnt) AS total_patients
FROM v_fact_piiq_shipment f
JOIN v_dim_calendar c ON f.calendar_date = c.calendar_date
JOIN v_dim_drugs_list_medispan d ON f.drug_key = d.drug_key
WHERE d.icd10_code = 'J45.0'
GROUP BY c.year_month, d.drug_name
ORDER BY d.drug_name, c.year_month;

-- PQ-004: Under-indexing states (competitor new patients vs our drug)
SELECT s.state_name,
       SUM(CASE WHEN d.drug_name = 'DrugAlpha' THEN f.new_patient_cnt ELSE 0 END) AS alpha_new_pts,
       SUM(CASE WHEN d.drug_name = 'DrugGamma' THEN f.new_patient_cnt ELSE 0 END) AS gamma_new_pts,
       ROUND(AVG(CASE WHEN d.drug_name = 'DrugAlpha' THEN f.pct_share END), 4) AS alpha_share,
       ROUND(AVG(CASE WHEN d.drug_name = 'DrugGamma' THEN f.pct_share END), 4) AS gamma_share
FROM v_fact_piiq_shipment f
JOIN v_dim_state s ON f.state_key = s.state_key
JOIN v_dim_drugs_list_medispan d ON f.drug_key = d.drug_key
WHERE d.drug_name IN ('DrugAlpha', 'DrugGamma')
  AND f.calendar_date = '2026-02-15'
GROUP BY s.state_name
ORDER BY gamma_new_pts DESC;

-- PQ-005: Switch summary
SELECT c.year_month,
       d_from.drug_name AS from_drug,
       d_to.drug_name AS to_drug,
       s.switch_direction,
       SUM(s.switch_patient_cnt) AS patients_switched
FROM v_fact_piiq_switch_medispan s
JOIN v_dim_calendar c ON s.calendar_date = c.calendar_date
JOIN v_dim_drugs_list_medispan d_from ON s.from_drug_key = d_from.drug_key
JOIN v_dim_drugs_list_medispan d_to ON s.to_drug_key = d_to.drug_key
GROUP BY c.year_month, d_from.drug_name, d_to.drug_name, s.switch_direction
ORDER BY c.year_month, from_drug, to_drug;
