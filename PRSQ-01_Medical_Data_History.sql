-- Show first name, last name, and gender of patients who's gender is 'M'
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';

-- Show first name and last name of patients who do not have allergies
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;

-- Show first name of patients that start with the letter 'C'
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- Show first name and last name of patients that weight within the range of 100 to 120 (inclusive)
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- Update the patients table for the allergies column (replace NULL with 'NKA')
SELECT 
    patient_id,
    first_name,
    last_name,
    COALESCE(allergies, 'NKA') AS allergies
FROM patients;

-- Show first name and last name concatenated into one column to show their full name
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

--  Show first name, last name, and the full province name of each patient
SELECT p.first_name, p.last_name, pr.province_name
FROM patients p
JOIN province_names pr ON p.province_id = pr.province_id;

--  Show how many patients have a birth_date with 2010 as the birth year
SELECT COUNT(*) AS total_patients
FROM patients
WHERE YEAR(birth_date) = 2010;

--  Show the first_name, last_name, and height of the patient with the greatest height
SELECT first_name, last_name, height
FROM patients
WHERE height = (SELECT MAX(height) FROM patients);

-- Show all columns for patients who have one of the following patient_ids: 1, 45, 534, 879, 1000
SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);

--  Show the total number of admissions
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- Show all the columns from admissions where the patient was admitted and discharged on the same day
SELECT *
FROM admissions
WHERE admission_date = discharge_date;

--  Show the total number of admissions for patient_id 579
SELECT patient_id, COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;

-- Show unique cities that are in province_id 'NS'
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

-- Find the first_name, last name and birth date of patients who have height > 160 and weight > 70
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160 AND weight > 70;

-- Show unique birth years from patients and order them by ascending
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;

-- Show unique first names from the patients table which only occur once in the list
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(first_name) = 1;

-- Show patient_id and first_name where first_name starts and ends with 's' and is at least 6 characters long
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's____%s';

-- Show patient_id, first_name, last_name from patients whose diagnosis is 'Dementia
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

-- Display every patient's first_name, ordered by length and then alphabetically
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name) ASC, first_name ASC;

-- Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row
SELECT 
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count
FROM patients;

-- Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
SELECT 
        SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
FROM patients;

-- Show patient_id, diagnosis from admissions for patients admitted multiple times for the same diagnosis
SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

-- Show the city and total number of patients in the city (most to least, then city name ascending)
SELECT city, COUNT(*) AS num_patients
FROM patients
GROUP BY city
ORDER BY num_patients DESC, city ASC;

--  Show first name, last name and role ('Patient' or 'Doctor') of every person
SELECT first_name, last_name, 'Patient' AS role FROM patients
UNION ALL
SELECT first_name, last_name, 'Doctor' AS role FROM doctors;

--  Show all allergies ordered by popularity (excluding NULL values)
SELECT allergies, COUNT(*) AS total_diagnosis
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total_diagnosis DESC;

-- Show first_name, last_name, and birth_date of patients born in the 1970s (earliest first)
SELECT first_name, last_name, birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date ASC;

-- Display full name as LASTNAME,firstname, ordered by first_name descending
SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS new_name_format
FROM patients
ORDER BY first_name DESC;

-- Show province_id(s) and sum of height where total height is >= 7,000
SELECT province_id, SUM(height) AS sum_height
FROM patients
GROUP BY province_id
HAVING sum_height >= 7000;

--  Show the difference between the largest weight and smallest weight for patients with last name 'Maroni'
SELECT (MAX(weight) - MIN(weight)) AS weight_delta
FROM patients
WHERE last_name = 'Maroni';

-- Show all days of the month (1–31) and how many admission_dates occurred on that day (most to least)
SELECT DAY(admission_date) AS day_number, COUNT(*) AS number_of_admissions
FROM admissions
GROUP BY day_number
ORDER BY number_of_admissions DESC;

-- Group patients into weight groups (100, 110, etc.) ordered descending
SELECT 
    FLOOR(weight / 10) * 10 AS weight_group,
    COUNT(*) AS patients_in_group
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;

--  Show patient_id, weight, height, and isObese (0 or 1 where BMI >= 30)
SELECT 
    patient_id, 
    weight, 
    height,
    CASE 
        WHEN weight / POWER(height / 100.0, 2) >= 30 THEN 1 
        ELSE 0 
    END AS isObese
FROM patients;

-- Show patient_id, first_name, last_name, and attending doctor's speciality for 'Epilepsy' patients treated by Dr. 'Lisa'
SELECT 
    p.patient_id, 
    p.first_name, 
    p.last_name, 
    d.specialty
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy' 
  AND d.first_name = 'Lisa'
  AND p.patient_id IS NOT NULL
  AND p.first_name IS NOT NULL
  AND p.last_name IS NOT NULL
  AND d.specialty IS NOT NULL;





