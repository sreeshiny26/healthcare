-- Database Schema for Healthcare System

CREATE TABLE patients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    last_visit_date DATE,
    dob DATE
);

CREATE TABLE medical_history (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    has_chronic_condition BOOLEAN DEFAULT FALSE,
    condition_details TEXT,
    last_updated DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

-- Query to identify high-priority patients who are overdue for a visit
-- This identifies patients with chronic conditions who haven't visited in over a year
SELECT 
    p.patient_name,
    p.phone_number,
    p.last_visit_date,
    DATEDIFF(CURRENT_DATE, p.last_visit_date) as days_since_visit
FROM patients p
JOIN medical_history mh ON p.id = mh.patient_id
WHERE 
    p.last_visit_date < DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR)
    AND mh.has_chronic_condition = TRUE
ORDER BY p.last_visit_date ASC;
