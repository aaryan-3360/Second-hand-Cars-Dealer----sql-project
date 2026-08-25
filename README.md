# Second-hand-Cars-Dealer----sql-project
# Cars Database Analysis

Database containing comprehensive car data with information about different models, years, and fuel types.

---

## Database Schema

```sql
CREATE SCHEMA cars;
USE cars;
```

### Table: `cars.cars`

| Column | Type | Description |
|--------|------|-------------|
| id | INT | Car unique identifier |
| year | INT | Year of manufacture |
| fuel | VARCHAR | Fuel type (Petrol, Diesel, CNG) |
| price | DECIMAL | Car price |
| model | VARCHAR | Car model name |

---

## SQL Queries

### 1. **Read All Data**
View complete cars database:
```sql
SELECT * FROM cars.cars;
```
**Purpose:** Display all records from cars table

---

### 2. **Total Cars Count**
Get total number of cars in database:
```sql
SELECT COUNT(*) FROM cars;
```
**Output:** Total count of all cars

---

### 3. **Cars Available in 2023**
Count cars manufactured in 2023:
```sql
SELECT COUNT(*) FROM cars WHERE year = '2023';
```
**Output:** Number of cars from 2023

---

### 4. **Cars by Year (2020, 2021, 2022)**
Count cars for specific years:
```sql
SELECT year, COUNT(*) FROM cars 
WHERE year IN (2020, 2021, 2022) 
GROUP BY year;
```
**Output:** Year-wise count for 2020, 2021, 2022

---

### 5. **Total Cars by Year (All Years)**
Complete year-wise distribution:
```sql
SELECT year, COUNT(*) FROM cars 
GROUP BY year;
```
**Output:** Count of cars for each year in database

---

### 6. **Diesel Cars in 2020**
```sql
SELECT COUNT(*) AS Diesel_cars 
FROM cars 
WHERE fuel = 'Diesel' AND year = '2020';
```
**Output:** Total diesel cars in 2020

---

### 7. **Petrol Cars in 2020**
```sql
SELECT COUNT(*) AS Petrol_cars 
FROM cars 
WHERE fuel = 'Petrol' AND year = '2020';
```
**Output:** Total petrol cars in 2020

---

### 8. **Petrol Cars by Year**
Year-wise distribution of petrol cars:
```sql
SELECT year, COUNT(*) FROM cars 
WHERE fuel = 'Petrol' 
GROUP BY year;
```
**Output:** Petrol cars count for each year

---

### 9. **Diesel Cars by Year**
Year-wise distribution of diesel cars:
```sql
SELECT year, COUNT(*) FROM cars 
WHERE fuel = 'Diesel' 
GROUP BY year;
```
**Output:** Diesel cars count for each year

---

### 10. **CNG Cars by Year**
Year-wise distribution of CNG cars:
```sql
SELECT year, COUNT(*) FROM cars 
WHERE fuel = 'CNG' 
GROUP BY year;
```
**Output:** CNG cars count for each year

---

### 11. **Years with More Than 100 Cars**
Manager asked: Which year had more than 100 cars?
```sql
SELECT year, COUNT(*) FROM cars 
GROUP BY year 
HAVING COUNT(*) > 100;
```
**Output:** Years with car count > 100

---

### 12. **Total Cars Between 2015 and 2023**
Count cars manufactured between 2015 and 2023:
```sql
SELECT COUNT(*) FROM cars 
WHERE year BETWEEN 2015 AND 2023;
```
**Output:** Total cars in 2015-2023 range

---

## Key Insights

| Query | Purpose |
|-------|---------|
| Fuel Type Analysis | Understand market share of Petrol, Diesel, CNG |
| Yearly Trends | See which years had highest car production |
| Period Analysis | Analyze specific time ranges |
| Threshold Queries | Find years meeting specific conditions |

---

## How to Use

1. Create the database schema using provided SQL
2. Load your cars data into `cars.cars` table
3. Run individual queries to extract insights
4. Combine queries for deeper analysis

---

## Notes

- Year format: 4-digit integer (e.g., 2020, 2021)
- Fuel types: 'Petrol', 'Diesel', 'CNG'
- Use `GROUP BY` for aggregated results
- Use `HAVING` for filtering aggregated data

---

## Author
Aaryan | BCA Student | Data Analysis Practice
