
-- =========================================
-- Test Script: Database Functions
-- =========================================

-- Enable output messages
SET SERVEROUTPUT ON;

-- =========================================
-- Test 1: Average Order Total by Category
-- =========================================

-- Valid input: Existing category
SELECT FN_AVG_ORDER_TOTAL('Burgers') AS Average_Burger_Total
FROM DUAL;

-- Edge case: Category with no matching orders
-- Expected result: NULL
SELECT FN_AVG_ORDER_TOTAL('NoSuchCategory') AS Average_Total
FROM DUAL;


-- =========================================
-- Test 2: Customer Total Spending
-- =========================================

-- Valid input: Existing customer
SELECT FN_CUSTOMER_TOTAL_SPENDING(1) AS Customer_Spending
FROM DUAL;

-- Edge case: Customer ID with no orders
-- Expected result: 0
SELECT FN_CUSTOMER_TOTAL_SPENDING(-1) AS Customer_Spending
FROM DUAL;


-- =========================================
-- Test 3: Most Ordered Menu Item
-- =========================================

-- Valid input: Requires at least one non-cancelled order
-- Expected result: Name of the most ordered menu item
SELECT FN_MOST_ORDERED_ITEM() AS Most_Ordered_Item
FROM DUAL;


-- =========================================
-- End of Test Script
-- =========================================
