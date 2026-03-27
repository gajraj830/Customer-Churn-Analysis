-- View full dataset
select * from sql_python;

-- Analyze average total charges by gender and churn
select gender,Churn,round(avg(TotalCharges),2) as avg_totalcharges
from sql_python
group by Churn,gender;

-- Count total number of customers
select count(*) from sql_python;

-- Analyze average total charges by contract type
select Contract,round(avg(TotalCharges),2) as avg_totalcharges
from sql_python
group by Contract;

-- View table structure
describe sql_python;

-- Analyze tenure, monthly charges and total charges by gender and churn
select gender,Churn,
round(avg(tenure),2) as avg_tenure,
round(sum(MonthlyCharges),2) as Total_monthlycharges,
round(sum(TotalCharges),2) as TotalCharges,
round(avg(MonthlyCharges),2) as avg_monthlycharges,
round(avg(TotalCharges),2) as avg_totalcharges
from sql_python
group by Churn,gender;

-- Count churn by contract type
select Contract,Churn,count(Churn) as Churn_count
from sql_python
group by Contract,Churn
order by count(Churn) desc;

-- Count total churn vs non-churn customers
select Churn,count(Churn) as churn_count
from sql_python
group by Churn;

-- Calculate average total charges for churned customers
select Churn ,round(avg(TotalCharges),2) as avg_Totalcharges
from sql_python
where Churn='Yes'
group by Churn;

-- Calculate churn percentage
SELECT 
    Churn,
    round(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sql_python),2) AS churn_percentage
FROM sql_python
GROUP BY Churn;

-- Analyze average tenure of churned customers by contract
SELECT Contract, AVG(tenure) AS avg_tenure
FROM sql_python
WHERE Churn = 'Yes'
GROUP BY Contract;

-- Calculate total revenue lost due to churn
SELECT 
    round(SUM(TotalCharges),2) AS revenue_lost
FROM sql_python
WHERE Churn = 'Yes';

-- Compare average monthly charges for churn vs non-churn
SELECT 
    Churn,
    round(AVG(MonthlyCharges),2) as Avg_monthlycharges
FROM sql_python
GROUP BY Churn;

-- Analyze churn based on tenure groups
SELECT 
    CASE 
        WHEN tenure < 12 THEN '0-1 Year'
        WHEN tenure < 24 THEN '1-2 Years'
        ELSE '2+ Years'
    END AS tenure_group,
    Churn,
    COUNT(*) as count_churn 
FROM sql_python
GROUP BY tenure_group, Churn
order by tenure_group;

-- Compare average tenure between churned and retained customers
SELECT Churn, ROUND(AVG(tenure),2) AS avg_tenure
FROM sql_python
GROUP BY Churn;

-- Analyze churn based on Online Security service
select OnlineSecurity,Churn,count(*) as churn_count
from sql_python
group by OnlineSecurity, Churn
order by OnlineSecurity;

-- Analyze churn based on dependents
select Dependents,Churn,count(*) as churn_count
from sql_python
group by Dependents, Churn
order by Dependents;

-- Analyze churn based on phone service
select PhoneService,Churn,count(*) as churn_count
from sql_python
group by PhoneService, Churn
order by PhoneService;

-- Analyze churn based on senior citizen status
select SeniorCitizen,Churn,count(*) as churn_count
from sql_python
group by SeniorCitizen, Churn
order by SeniorCitizen;

-- Analyze churn based on internet service type
select InternetService,Churn,count(*) as churn_count
from sql_python
group by InternetService, Churn
order by InternetService;

-- Analyze churn based on streaming TV service
select StreamingTV,Churn, count(*) as churn_count
from sql_python
group by StreamingTV, Churn
order by StreamingTV;

-- Calculate churn rate by contract type
SELECT 
    Contract,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 2) AS churn_rate
FROM sql_python
GROUP BY Contract;

-- Insights from the Analysis
# Overall churn rate is 26.5%, indicating a significant customer loss problem
# Month-to-month contract customers contribute majority of churn cases
# Customers with shorter tenure have higher churn probability
# Higher monthly charges are positively correlated with churn
# Customers without value-added services (OnlineSecurity, TechSupport) show higher churn counts
# Revenue loss from churned customers is substantial (high TotalCharges lost)
# Long-term contract customers demonstrate strong retention behavior