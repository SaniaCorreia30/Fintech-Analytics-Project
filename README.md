## Fintech Behavioral Intelligence & Fraud Analytics Platform

# Introduction
This project analyzes 250,000 UPI transactions from 2024 to understand payment behavior, detect fraud patterns, and support data-driven decisions for fintech stakeholders. The analysis was performed using Python for data preparation, MySQL for business queries, and Power BI for interactive visualization.

# Project Overview
The dataset covers a full calendar year of UPI transactions across Indian states, banks, merchant categories, age groups, and device types. After cleaning and feature engineering in Python, 27 structured SQL queries were executed to extract insights across six domains: transaction performance, user behavior, geography, fraud detection, bank analysis, and temporal trends.

# Key numbers at a glance:
- MetricValueTotal Transactions250,000
- Total Transaction ValueINR 328M
- Avg Transaction ValueINR 1,311.76
- Success Rate95.05%
- Fraud Rate0.19% (480 transactions)

# Key Findings
- The 26–35 age group contributes the highest transaction volume and total value on the platform.
- Afternoon hours (12:00–16:00) see the highest transaction activity across all days.
- Evening and Night periods carry a disproportionately higher share of fraud transactions.
- High-value transactions (>INR 5,000) have a higher fraud rate than standard transactions despite being only 4.38% of total volume.
- SBI and ICICI are the top banks by both transaction count and total value processed.
- Grocery and Shopping are the leading merchant categories by revenue but also appear prominently in fraud distribution.
- Fraud is extremely low overall at 0.19%, but concentrated risk exists across specific times, states, and merchant categories.
