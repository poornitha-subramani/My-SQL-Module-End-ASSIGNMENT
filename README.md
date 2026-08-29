📊 E-Learning Platform Purchase Analysis (SQL)

A relational database project analyzing purchase behavior on a fictional e-learning platform using MySQL. This project demonstrates database design, data population, and advanced SQL querying techniques — including joins, subqueries, CTEs, CASE expressions, NULL handling, and views — to extract actionable business insights.

📌 Project Overview

The goal of this project is to model a simple e-learning purchase system and use SQL to answer real business questions such as:

Who are the top-spending learners, and where are they from?
Which courses and categories drive the most revenue?
Are there courses that have never been purchased?
Can learners be segmented into spending tiers for targeted marketing?

🗂️ Database Schema

The database E_Learning_Platform_Purchases consists of three related tables:

learners:

Column	Type	Description
learner_id	INT (PK)	Unique learner identifier
full_name	VARCHAR(30)	Learner's name
country	VARCHAR(20)	Country of residence

courses:

Column	Type	Description
course_id	INT (PK)	Unique course identifier
course_name	VARCHAR(50)	Course title
category	VARCHAR(30)	Course category
unit_price	DECIMAL(10,2)	Price per course

purchases:

Column	Type	Description
purchase_id	INT (PK)	Unique purchase identifier
learner_id	INT (FK → learners)	Learner who made the purchase
course_id	INT (FK → courses)	Course purchased
quantity	INT	Number of units purchased
purchase_date	DATE	Date of purchase

🛠️ Tech Stack
Database: MySQL 8.0
Tool: MySQL Workbench
Techniques used: INNER/LEFT/RIGHT JOIN, subqueries, correlated subqueries, CTEs (WITH), CASE expressions, IFNULL, Views, GROUP BY/HAVING, aggregate functions
📁 Repository Structure
├── sql/
│   └── e_learning_platform_analysis.sql   # Full script: schema, data, all queries, view
├── report/
│   └── summary_report.pdf                  # One-page insights & recommendations report
├── screenshots/
│   └── *.png                               # Query results captured from MySQL Workbench
└── README.md

🔍 Analysis Breakdown
1. Data Exploration (Joins)

Combined learner, course, and purchase data using all three join types to compare matched vs. unmatched records — including learners with no purchases and courses that were never bought.

2. Core Analytical Queries
Total spending per learner (with country)
Top 3 most purchased courses
Revenue and unique learner count per category
Learners purchasing across multiple categories
Courses never purchased

3. Subqueries & Correlated Subqueries
Learners spending above the platform-wide average
Courses priced above the Beginner category
Learners spending above the average within their own country

4. CTEs, CASE Logic, NULL Handling & Views
CTE to calculate total spending per learner, filtered above a threshold
CASE expression to classify learners into High / Medium / Low value tiers
IFNULL to handle courses with zero purchases
A reusable view (category_performance_view) summarizing category-level performance.

💡 Key Insights
Data Analytics is the top-performing category by both revenue and unique learner count.
Spending patterns are individual-driven, not tied to geography.
One course had zero purchases, identified only through a RIGHT JOIN — a gap that would be missed with an INNER JOIN alone.
A small number of learners account for a disproportionate share of revenue, consistent with a long-tail distribution.
