-- Create Tables
DROP TABLE IF EXISTS Hospital_Data;
CREATE TABLE Hospital_Data (
		Hospital_Name	VARCHAR(100),
		Location	VARCHAR(100),
		Department	VARCHAR(100),
		Doctors_Count	INT,
		Patients_Count	INT,
		Admission_Date	DATE,
		Discharge_Date	DATE,
		Medical_Expenses NUMERIC	
    );

select * from Hospital_Data


-- Import Data into Hospital_Data Table
COPY Hospital_Data(Hospital_Name,Location,Department,Doctors_Count,Patients_Count,Admission_Date,Discharge_Date,Medical_Expenses
) 
FROM 'E:\Learn\PostgralSQL Class\Assignment file\Hospital_Data.csv'
CSV HEADER;

-- 1. Total Number of Patients
select sum(patients_count) as Total_Patients
from Hospital_Data 

-- 2. Average Number of Doctors per Hospital

select hospital_name,avg(doctors_count) 
from Hospital_Data
group by hospital_name; 

-- 3. Top 3 Departments with the Highest Number of Patients

SELECT department, SUM(patients_count) AS total_patients
FROM Hospital_Data
GROUP BY department
ORDER BY total_patients DESC
LIMIT 3;

-- 4. Hospital with the Maximum Medical Expenses 

select hospital_name, sum(medical_expenses) as Maximum_Expenses
from Hospital_Data
group by  Hospital_name
order by Maximum_Expenses desc
limit 1;

-- 5. Daily Average Medical Expenses

select hospital_name,admission_date, ROUND(avg(medical_expenses),2) as avg_daily_expenses
from Hospital_Data
group by hospital_name,admission_date
order by admission_date

-- 6. Longest Hospital Stay

SELECT hospital_name,
		admission_date,
       	discharge_date,
	    COALESCE(discharge_date, CURRENT_DATE) - admission_date AS stay_duration

FROM Hospital_Data
ORDER BY stay_duration DESC
LIMIT 1;


-- 7. Total Patients Treated Per City

select location, sum(patients_count) as Total_Treated
from Hospital_Data
group by location
order by Total_Treated DESC;

-- 8. Average Length of Stay Per Department
SELECT department,
	    ROUND(avg(COALESCE(discharge_date, CURRENT_DATE) - admission_date),2) AS Avg_stay_duration

FROM Hospital_Data
GROUP BY department;


-- 9. Identify the Department with the Lowest Number of Patients

select department, sum(patients_count) as Total_patients
from Hospital_Data
group by department 
order by Total_patients asc
limit 1;

-- 10. Monthly Medical Expenses Report 

SELECT 
    DATE_TRUNC('month', Admission_Date)::DATE AS month,
    SUM(Medical_Expenses) AS Total_medical_expenses
FROM Hospital_Data
GROUP BY month
ORDER BY month;

