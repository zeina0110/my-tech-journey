-- Day 1-step 1: Database Inspection
select @@VERSION;
/*
sys.schemas: فيه معلومات عن الـ Schemas الموجودة في قاعدة البيانات.
sys.tables: فيه معلومات عن الجداول الموجودة في قاعدة البيانات.
*/
-- 1. List all schemas
select 
	name as schema_name 
from sys.schemas
WHERE name NOT IN ('sys', 'INFORMATION_SCHEMA')
ORDER BY name;
-- 2. Count all tables
select COUNT(*) as total_tables
from sys.tables
;
-- 3. list tables
SELECT
    s.name AS schema_name,
    t.name AS table_name
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
ORDER BY s.name, t.name
;
-- 4. Distribution of Tables
SELECT
    s.name AS schema_name,
    COUNT(t.object_id) AS tables_count
FROM sys.schemas s
LEFT JOIN sys.tables t
    ON s.schema_id = t.schema_id
WHERE s.name NOT IN ('sys', 'INFORMATION_SCHEMA')
GROUP BY s.name
ORDER BY tables_count DESC, s.name
;

-- Day 1 — Step 2: Explore Database Structure
/*
هنشتغل على 3 مستويات:
1. Schemas: تقسيمات قاعدة البيانات.
2. Tables: الجداول الموجودة داخل كل تقسيم.
3. Columns: الأعمدة الموجودة داخل كل جدول.
*/
--	Tables Map
SELECT
    s.name AS schema_name,
    t.name AS table_name
FROM sys.tables t
inner JOIN sys.schemas s
    ON t.schema_id = s.schema_id
ORDER BY 
	s.name, 
	t.name
;
-- Tables Name
select DISTINCT schema_name
from (
	SELECT
    s.name AS schema_name,
    t.name AS table_name
FROM sys.tables t
inner JOIN sys.schemas s
    ON t.schema_id = s.schema_id
) as t
ORDER BY 
	schema_name
;
-- Sales Schema Tables
SELECT
    s.name as schema_table_name,
	t.name AS table_name
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE s.name = 'Sales'
ORDER BY t.name
;
-- Sales Schema Tables by function
/*
العملاء	Customer, Store
الطلبات والمبيعات	SalesOrderHeader, SalesOrderDetail
المنتجات والعروض	SpecialOffer, SpecialOfferProduct
مندوبي المبيعات	SalesPerson, SalesPersonQuotaHistory
المناطق الجغرافية	SalesTerritory, SalesTerritoryHistory
المدفوعات والعملات	CreditCard, PersonCreditCard, Currency, CurrencyRate
أسباب المبيعات	SalesReason, SalesOrderHeaderSalesReason
الضرائب	SalesTaxRate
سلة التسوق	ShoppingCartItem
أخرى	CountryRegionCurrency, store_Archive
*/
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
	ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Sales'
  AND TABLE_NAME IN (
      'SalesOrderHeader',
      'SalesOrderDetail'
  )
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION
;
/*
*********************SalesOrderHeader*******************************
						SalesOrderID
						Primary Key
						واحد لكل طلب
						One-to-Many (1:N)
*********************SalesOrderDetail********************************
						SalesOrderID
						Foreign Key
					يتكرر حسب عدد المنتجات في الطلب
*/
-- The Relationships between Tables [SalesOrderHeader one to many SalesOrderDetail]
SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS ChildTable,
    COL_NAME(
        fkc.parent_object_id,
        fkc.parent_column_id
    ) AS ChildColumn,
    OBJECT_NAME(fk.referenced_object_id) AS ParentTable,
    COL_NAME(
        fkc.referenced_object_id,
        fkc.referenced_column_id
    ) AS ParentColumn
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc
    ON fk.object_id = fkc.constraint_object_id
WHERE fk.parent_object_id IN (
    OBJECT_ID('Sales.SalesOrderHeader'),
    OBJECT_ID('Sales.SalesOrderDetail')
)
;
