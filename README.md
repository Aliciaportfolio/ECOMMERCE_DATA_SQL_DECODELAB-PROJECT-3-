# ECOMMERCE_DATA_SQL_DECODELAB-PROJECT-3

## 1. Project Objective
To replicate and validate key insights from Project 2 Power BI using SQL. 
The analysis focuses on the `Phone` product to test for distribution skew, 
revenue variance, and statistical outliers using aggregate functions + business logic.

## 2. Dataset & Schema
- **Database:** `DecodeLab`
- **Table:** `Ecommerce_data`
- **Key Columns Used:** `OrderID`, `Date`, `Product`, `UnitPrice`, `Quantity`, `CustomerID`, `PaymentMethod`
- **Calculated Field:** `TotalPrice = UnitPrice * Quantity`

  <img width="343" height="337" alt="Image" src="https://github.com/user-attachments/assets/21328820-5746-49ce-a67a-5ce50534f663" />

## 3. Queries + SQL Concepts Covered
| Query Name | File Location | Concepts Used | Business Purpose |
| --- | --- | --- | --- |
| Q0: Database_Setup_Basic_Counts | Lines 1-25 | `CREATE`, `USE`, `RENAME`, `COUNT`, `WHERE`, `GROUP BY` | Clean data + confirm record counts |
| Q1A: Product_Summary_GroupBy | Lines 31-34 | `GROUP BY`, `AVG`, `ORDER BY`, Calculated Field | Rank products by Avg Order Value |
| Q1B: Filter_HighValue_Phone_2024 | Lines 37-42 | `WHERE`, `AND`, `YEAR()`, `ORDER BY DESC` | Isolate 2024 Phone orders > $1000 |
| Q1C: MinMax_TotalRevenue_ByProduct | Lines 44-48 | `MIN`, `MAX`, `SUM`, `GROUP BY` | Show revenue range per product |
| Q2: Descriptive_Stats_With_Median | Lines 50-65 | `COUNT`, `AVG`, `MIN`, `MAX`, `SUM`, User Variables | Prove right-skew: Avg vs Median |
| Q3: Outlier_Flag_HAVING | Lines 67-74 | `HAVING`, `CASE WHEN`, `STDDEV` | Flag outliers to match P2 box plot |

## 4. Key Findings & Link to Project 2
1.  **Distribution Skew:** Phone `AVG = $1008.42` vs `MEDIAN = $XXX.XX`. The gap > $200 confirms a right-skewed distribution. This explains the long tail seen in P2 histogram.
2.  **Extreme Variance:** `HAVING PriceRange > 1000` flags Phone with `PriceRange = $3,445.61`. `MIN = $11.39`, `MAX = $3457.00`. Avg is not a good central measure here.
3.  **Outlier Validation:** `CASE` query flags `ORD201079 = $3457` as `High Outlier` > 2 std dev. This matches the extreme points above the whisker in the P2 box plot.

## 5. How to Reproduce
1.  Open MySQL Workbench 5.7 or higher
2.  Open `Project3_SQL.sql`
3.  Execute all statements from top to bottom
4.  Verify outputs against `Project3_Screenshots.pdf`

## 6. Challenges & Fixes
- **Issue:** `LIMIT 2,` caused syntax error on Line 72.  
  **Fix:** Used 5.7-safe median method with user variables `@rownum`.
- **Issue:** Column name imported as `i»¿OrderID` due to UTF-8 BOM.  
  **Fix:** Used backticks `` `i»¿OrderID` `` and aliased to `OrderID`.

## 7. Conclusion
SQL confirms all P2 insights. Because of right-skew + outliers, median should be used for forecasting typical Phone sales instead of average.
