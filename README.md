# Wolt Analytics Project

This project simulates an analytics system for a delivery platform similar to Wolt.

## Goal
Analyze delivery performance and detect issues such as:
- late deliveries
- order cancellations
- weak courier performance

## Tools
- SQLite
- DB Browser for SQLite
- VS Code
- SQL

## Project Structure
- `data/wolt.db` – database
- `sql/schema.sql` – tables
- `sql/seed.sql` – small sample data
- `sql/generate_data.sql` – generated large dataset
- `sql/kpi_queries.sql` – KPI and analysis queries

## Analysis Performed
- total orders
- cancel rate
- late delivery rate
- performance by city
- performance by courier

## Summary
The project demonstrates how to build a simple analytics workflow:
database design, data generation, KPI analysis, and detection of operational issues.