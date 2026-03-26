
insert into doctors (full_name, specialisation, email, phone, license_number) VALUES
('Dr. Raj Khanna',   'Diabetologist',           'raj@apollo.in',     '9811001001', 'DL2001'),
('Dr. Priya Venkat', 'Hypertension Specialist', 'priya@fortis.in',   '9845002002', 'KA2005'),
('Dr. Anil Mehta',   'Cardiologist',            'anil@kokila.in',    '9820003003', 'MH2003'),
('Dr. Sunita Iyer',  'General Physician',       'sunita@manipal.in', '9444004004', 'TN2008'),
('Dr. Farukh Khan',  'Diabetologist',           'farukh@kgmu.in',    '9415005005', 'UP2000'),
('Dr. Meera Pillai', 'Cardiologist',            'meera@lisie.in',    '9847006006', 'KL2010');
 
 
insert into patients (full_name, dob, gender, email, phone, address, condition_type, doctor_id) VALUES
('Ramesh Gupta', '1965-03-14', 'Male',   'ramesh@gmail.com', '9312101010',
 'Lajpat Nagar, Delhi', 'Diabetes Type 2,Hypertension', 1),
 
('Anita Sharma', '1972-07-22', 'Female', 'anita@gmail.com',  '9845202020',
 'Indiranagar, Bangalore', 'Hypertension', 2),
 
('Suresh Patel', '1958-11-05', 'Male',   'suresh@gmail.com', '9820303030',
 'Borivali, Mumbai', 'Heart Disease,Hypertension', 3),
 
('Kavitha Nair', '1980-01-30', 'Female', 'kavitha@gmail.com','9444404040',
 'T Nagar, Chennai', 'Diabetes Type 2', 4),
 
('Iqbal Khan',   '1969-09-18', 'Male',   'iqbal@gmail.com',  '9415505050',
 'Mg Road, Lucknow', 'Diabetes Type 1', 5),
 
('Pooja Desai',  '1990-05-12', 'Female', 'pooja@gmail.com',  '9820606060',
 'Navrangpura, Ahmedabad', 'Hypertension', 2),
 
('Brijesh Singh','1955-12-01', 'Male',   'brijesh@gmail.com','9936707070',
 'Civil Lines, Prayagraj', 'Diabetes Type 2,Heart Disease', 1),
 
('Lakshmi Reddy','1975-04-25', 'Female', 'lakshmi@gmail.com','9848808080',
 'Banjara Hills, Hyderabad', 'Diabetes Type 2,Hypertension', 6),
 
('Arvind Kulkarni','1963-08-08','Male','arvind@gmail.com','9881909090',
 'Shivajinagar, Pune', 'Heart Disease', 3),
 
('Deepa Menon','1985-02-17','Female','deepa@gmail.com','9847010011',
 'Palarivattom, Kochi', 'Hypertension,Heart Disease', 6);
 
insert into vitals_reference (condition_name, vital_name, unit, normal_min, normal_max, critical_low, critical_high, description) VALUES
-- Diabetes thresholds
('Diabetes Type 1',  'blood_sugar_fasting',   'mg/dL', 80.00,  130.00, 54.00,  250.00, 'Fasting blood glucose target for Type 1 diabetics'),
('Diabetes Type 1',  'blood_sugar_postmeal',  'mg/dL', 80.00,  180.00, 54.00,  300.00, 'Post-meal glucose target (2 hrs after eating)'),
('Diabetes Type 2',  'blood_sugar_fasting',   'mg/dL', 80.00,  130.00, 54.00,  250.00, 'Fasting blood glucose target for Type 2 diabetics'),
('Diabetes Type 2',  'blood_sugar_postmeal',  'mg/dL', 80.00,  180.00, 54.00,  300.00, 'Post-meal glucose target'),
-- Hypertension thresholds
('Hypertension',     'bp_systolic',           'mmHg',  90.00,  140.00, 80.00,  180.00, 'Systolic BP — upper number'),
('Hypertension',     'bp_diastolic',          'mmHg',  60.00,   90.00, 50.00,  120.00, 'Diastolic BP — lower number'),
-- Heart Disease thresholds
('Heart Disease',    'bp_systolic',           'mmHg',  90.00,  130.00, 80.00,  180.00, 'Systolic BP for cardiac patients (stricter range)'),
('Heart Disease',    'bp_diastolic',          'mmHg',  60.00,   80.00, 50.00,  110.00, 'Diastolic BP for cardiac patients'),
('Heart Disease',    'heart_rate',            'bpm',   50.00,  100.00, 40.00,  130.00, 'Resting heart rate for cardiac patients');
 
 
insert into prescriptions (patient_id, doctor_id, drug_name, dosage_mg, frequency, route, start_date, end_date, notes, is_active) VALUES
-- Ramesh Gupta (Diabetes T2 + Hypertension)
(1, 1, 'Metformin',        500.00, 'Twice daily',  'Oral',      '2024-01-10', NULL,         'Take with meals',                          TRUE),
(1, 1, 'Amlodipine',         5.00, 'Once daily',   'Oral',      '2024-01-10', NULL,         'For BP control',                           TRUE),
-- Anita Sharma (Hypertension)
(2, 2, 'Losartan',           50.00, 'Once daily',  'Oral',      '2023-06-15', NULL,         'Monitor potassium levels',                 TRUE),
(2, 2, 'Hydrochlorothiazide',12.50, 'Once daily',  'Oral',      '2023-06-15', NULL,         'Take in morning',                          TRUE),
-- Suresh Patel (Heart Disease + Hypertension)
(3, 3, 'Atorvastatin',      40.00, 'Once daily',   'Oral',      '2022-09-01', NULL,         'For cholesterol and cardiac protection',    TRUE),
(3, 3, 'Aspirin',           75.00, 'Once daily',   'Oral',      '2022-09-01', NULL,         'Antiplatelet — do not skip',               TRUE),
(3, 3, 'Carvedilol',         6.25, 'Twice daily',  'Oral',      '2022-09-01', NULL,         'Beta blocker for heart failure',           TRUE),
-- Kavitha Nair (Diabetes T2)
(4, 4, 'Glipizide',          5.00, 'Once daily',   'Oral',      '2023-11-20', NULL,         'Take 30 min before breakfast',             TRUE),
(4, 4, 'Metformin',        500.00, 'Twice daily',  'Oral',      '2023-11-20', NULL,         'Take with meals to reduce GI side effects',TRUE),
-- Mohammed Iqbal (Diabetes T1)
(5, 5, 'Insulin Glargine',  10.00, 'Once daily',   'Injection', '2020-03-01', NULL,         'Basal insulin — inject at bedtime',        TRUE),
(5, 5, 'Insulin Lispro',     6.00, 'Thrice daily', 'Injection', '2020-03-01', NULL,         'Bolus insulin — inject before meals',      TRUE),
-- Brijesh Singh (Diabetes T2 + Heart Disease)
(7, 1, 'Metformin',        850.00, 'Twice daily',  'Oral',      '2021-05-12', NULL,         'Higher dose, monitor kidney function',     TRUE),
(7, 1, 'Rosuvastatin',      10.00, 'Once daily',   'Oral',      '2021-05-12', NULL,         'Cardiac protection',                       TRUE),
-- Lakshmi Reddy (Diabetes T2 + Hypertension)
(8, 6, 'Metformin',        500.00, 'Twice daily',  'Oral',      '2023-02-14', NULL,         'Standard dose',                            TRUE),
(8, 6, 'Telmisartan',       40.00, 'Once daily',   'Oral',      '2023-02-14', NULL,         'ARB for BP and kidney protection',         TRUE);
 
 
insert into daily_vitals_log 
  (patient_id, log_date, log_time, blood_sugar_fasting, blood_sugar_postmeal, bp_systolic, bp_diastolic, heart_rate, weight_kg) 
values
-- Ramesh Gupta — Day 1 (borderline high sugar + high BP)
(1, '2026-02-10', '07:30:00', 142.00, 198.00, 152, 96,  78, 82.5),
-- Ramesh Gupta — Day 2 (normal)
(1, '2026-02-11', '07:15:00', 118.00, 165.00, 136, 88,  76, 82.3),
-- Ramesh Gupta — Day 3 (CRITICAL high sugar + CRITICAL BP)
(1, '2026-02-12', '07:00:00', 268.00, 320.00, 182, 112, 88, 82.8),
 
-- Anita Sharma — normal readings
(2, '2026-02-10', '08:00:00', NULL,   NULL,   128, 84,  72, 65.0),
-- Anita Sharma — HIGH BP
(2, '2026-02-12', '08:30:00', NULL,   NULL,   158, 102, 80, 65.2),
 
-- Suresh Patel — cardiac patient, HIGH heart rate + HIGH BP
(3, '2026-02-10', '06:45:00', NULL,   NULL,   145, 92,  112, 78.0),
-- Suresh Patel — normal
(3, '2026-02-11', '06:45:00', NULL,   NULL,   126, 78,  88,  77.8),
 
-- Kavitha Nair — normal
(4, '2026-02-10', '07:00:00', 110.00, 155.00, NULL, NULL, 74, 62.5),
-- Kavitha Nair — HIGH post meal
(4, '2026-02-12', '07:00:00', 126.00, 215.00, NULL, NULL, 76, 62.7),
 
-- Mohammed Iqbal — CRITICAL LOW sugar (hypoglycemia risk)
(5, '2026-02-11', '06:30:00',  48.00, NULL,   NULL, NULL, 82, 70.1),
-- Mohammed Iqbal — normal
(5, '2026-02-12', '06:30:00',  95.00, 145.00, NULL, NULL, 78, 70.0),
 
-- Brijesh Singh — high sugar + high BP
(7, '2026-02-10', '07:30:00', 175.00, 240.00, 148, 94,  80, 90.0),
(7, '2026-02-12', '07:30:00', 132.00, 182.00, 138, 88,  76, 89.5),
 
-- Lakshmi Reddy — borderline
(8, '2026-02-11', '07:00:00', 138.00, 188.00, 144, 92,  74, 68.0),
(8, '2026-02-12', '07:00:00', 122.00, 172.00, 132, 86,  72, 67.8);
 
 
insert into side_effects_log (patient_id, prescription_id, reported_date, symptom, severity, action_taken, resolved) VALUES
(1, 1,  '2026-01-15', 'Nausea and loose stools',      'Mild',     'Advised to take with food; continued',             FALSE),
(4, 9,  '2026-01-20', 'Stomach upset',                'Mild',     'Dose timing adjusted to after breakfast',          TRUE),
(5, 10, '2026-02-01', 'Injection site redness',       'Moderate', 'Rotate injection sites; antihistamine prescribed', FALSE),
(3, 7,  '2026-01-10', 'Dizziness on standing up',     'Moderate', 'Dose reduced from 12.5mg to 6.25mg',              TRUE),
(2, 3,  '2026-02-05', 'Mild leg cramps at night',     'Mild',     'Potassium supplement added',                       FALSE),
(7, 12, '2026-01-28', 'Metallic taste in mouth',      'Mild',     'Informed doctor; continued medication',            FALSE);
 