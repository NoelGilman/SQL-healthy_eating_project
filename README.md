#  Healthy Eating Dataset – SQL Data Analysis

This project analyzes a nutritional dataset using SQL to explore how meal type, cuisine, and diet classification affect calorie intake, cholesterol levels, protein, fiber, and other key nutrients. Using SQL queries, this project identifies the healthiest meals and provides insights to support better dietary strategies.

---

## Objectives

- Create and manage a structured nutritional database using SQL
- Analyze nutritional composition across different meal types
- Compare diet categories (Vegan, Keto, Balanced, etc.)
- Identify meals with the best protein-to-calorie and fiber balance
- Rank meals based on health indicators
- Generate insights for better dietary planning

---

## Tech Stack

- SQL (MySQL)
- Database ERD design
- Data cleaning using SQL queries
- Aggregation, Joins, Subqueries, Window Functions

  ---

## 📊 Example SQL Queries

### 1. Highest protein meals
```sql
SELECT meal, protein
FROM healthy_eating
ORDER BY protein DESC
LIMIT 10;

### 2. Meal type with lowest average calories
```sql
SELECT meal_type, AVG(calories) AS avg_calories
FROM healthy_eating
GROUP BY meal_type
ORDER BY avg_calories ASC;

### 3. Top meals ranked based on overall healthy nutrition
```sql
SELECT meal, calories, protein, fiber
FROM healthy_eating
ORDER BY protein DESC, fiber DESC, calories ASC
LIMIT 5;

Key Insights

Vegan and Mediterranean meals contain highest fiber
Breakfasts showed moderate calories and lowest cholesterol
Keto meals are high in fat but low in sugar impact
Snacks tend to be calorie dense due to processed ingredients
A high-protein + high-fiber combination leads to healthier outcomes

Recommendations

- Promote vegetable-based meals with high fiber
- Limit high cholesterol dinners
- Prioritize Mediterranean and vegetarian cuisines
- Encourage data-based diet personalization using SQL analytics

Author
Name: [Noel Gilman]
Role: Data Analyst 
LinkedIn: 
GitHub: https://github.com/NoelGilman
