Vetty SQL Test – Solutions

Candidate: Rupesh Kumbhakar
Date: 05 Dec 2025

This repository contains my solutions to the SQL assessment provided by Vetty.
All answers are written in MySQL and aligned with the dataset provided in the PDF.

Contents
SQL_Answers.sql – Contains SQL queries for Questions 1–8

Approach Summary

1.Used window functions (ROW_NUMBER) for ranking.
2.Used MySQL date functions (DATE_FORMAT, TIMESTAMPDIFF) for time calculations.
3.Excluded refunded transactions where required.
4.Joined the items table only where item names were needed.
5.Aggregated and grouped data appropriately for insights.

Notes

1.Queries were tested locally on MySQL.
2.Refund processing criteria: refund within 72 hours.
3.For ranking questions, only non-refunded transactions were considered as instructed.
