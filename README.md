# HR Analytics Dashboard (Power BI + SQL)

## Overview
Built a comprehensive workforce analytics dashboard tracking headcount, attrition, hiring velocity, and department-level trends for a 2,000+ employee financial institution. Designed to give executive leadership real-time visibility into workforce KPIs.

## Problem
HR leadership relied on manual Excel reports that took 10+ hours per week to compile, were prone to errors, and provided no real-time visibility into workforce trends.

## Solution
- Designed a relational data model in SQL Server connecting employee, department, position, and termination data
- Built custom SQL queries for headcount snapshots, attrition rates, tenure analysis, and hiring velocity
- Created Power BI dashboards with DAX measures for executive-level KPI tracking
- Automated data refresh pipelines to eliminate manual reporting

## Results
- Reduced manual data errors by 30%
- Saved 10+ hours per week in reporting effort
- Dashboards adopted by C-suite as primary workforce analytics tool
- Enabled data-driven decisions on hiring, retention, and DEIB initiatives

## Tools
- SQL Server (SSMS)
- Power BI (DAX measures, relational data models)
- Excel (data validation)
- UKG HRIS (source system)

## Files in This Repo
- `create_tables.sql` - Database schema for the HR analytics data model
- `analysis_queries.sql` - SQL queries for KPI calculations
- `data_model.md` - Data model documentation and DAX measure logic

## Dashboard KPIs
- Headcount by department, location, and job level
- Monthly and annual attrition rate
- Average tenure by department
- Hiring velocity (time to fill)
- DEIB metrics (diversity breakdown by department and level)
- Voluntary vs involuntary turnover breakdown
- New hires trend and headcount month-over-month

## Author
Vijay Teli | [LinkedIn](https://www.linkedin.com/in/vijay-teli-581854145/)
