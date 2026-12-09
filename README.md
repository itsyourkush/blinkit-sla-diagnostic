# Blinkit Delivery SLA Diagnostic

## Project Overview

An end-to-end data analytics project designed to evaluate simulated Blinkit delivery performance against a 10-minute Service Level Agreement (SLA).

The project identifies underperforming delivery clusters, time bands and product categories to support operational decision-making.

## Business Objective

Achieve at least 80% SLA compliance across every delivery cluster and hour band by the end of the next quarter.

## Key Performance Indicator

SLA Compliance (%) = (Orders delivered within 10 minutes / Total delivered orders) × 100

Cancelled orders are excluded from the calculation.

## Technology Stack

- Python — Synthetic data generation and CSV exports
- SQLite — Database management and SQL analysis
- Google Sheets — Statistical analysis and pivot tables
- Tableau Public — Interactive dashboard development
- Git and GitHub — Version control and project submission

## Project Structure

- Part A: Business requirements and KPI definitions
- Part B: Database generation, SQL analysis and CSV exports
- Part C: Descriptive statistics and probability analysis
- Part D: Dashboard visualization and business recommendations

## Dataset

- Total simulated orders: 6,000
- Cities: Mumbai and Bengaluru
- Analysis period: 5 October 2026 to 1 November 2026
- Data source: Synthetic Python-generated dataset
- Random seed: 1010

## Expected Outcomes

- Identify underperforming delivery clusters.
- Analyse delivery performance across different time bands.
- Measure SLA compliance and delivery-time variability.
- Identify worsening performance trends.
- Provide evidence-based operational recommendations.

## Disclaimer

This project uses synthetic data for educational purposes. It does not represent actual Blinkit operational data and is not affiliated with Blinkit.