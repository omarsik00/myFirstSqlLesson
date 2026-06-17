-- 1. 고유 고객 테이블 생성
IF OBJECT_ID('customer', 'U') IS NOT NULL DROP TABLE customer; --"만약 데이터베이스에 이미 customer라는 이름의 유저 테이블('U')이 존재한다면(IS NOT NULL), 그 테이블을 먼저 삭제(DROP)해라."
CREATE TABLE customer (
    mem_no      INT,
    last_name   VARCHAR(10),
    first_name  VARCHAR(20),
    gd          VARCHAR(5),
    birth_dt    DATE,
    entr_dt     DATE,
    grade       VARCHAR(20),
    sign_up_ch  VARCHAR(10)
);

-- 2. 대용량 판매 데이터 테이블 생성
IF OBJECT_ID('sales', 'U') IS NOT NULL DROP TABLE sales;
CREATE TABLE sales (
    InvoiceNo   VARCHAR(20),
    StockCode   VARCHAR(20),
    Description VARCHAR(200),
    Quantity    INT,
    InvoiceDate VARCHAR(50), -- 미국식 날짜 형식(MM/DD/YYYY)이라 에러 방지를 위해 우선 VARCHAR로 받습니다.
    UnitPrice   DECIMAL(10, 2),
    CustomerID  VARCHAR(20),
    Country     VARCHAR(50)
);

--peridical sales
SELECT 
    INVOICEDATE,
    SUM(UnitPrice*Quantity) AS sales,
    SUM(Quantity) AS ORDER_QUANTITY,
    COUNT(DISTINCT InvoiceNo) AS ORDER_QTT,
    COUNT(DISTINCT CustomerID) AS ORDER_CUSTOMER_QTT
FROM SALES
GROUP BY INVOICEDATE
ORDER BY INVOICEDATE

--COUNTRY SALES
SELECT 
    COUNTRY,
    SUM(UnitPrice*Quantity) AS sales,
    SUM(Quantity) AS ORDER_QUANTITY,
    COUNT(DISTINCT InvoiceNo) AS ORDER_QTT,
    COUNT(DISTINCT CustomerID) AS ORDER_CUSTOMER_QTT
FROM SALES
GROUP BY COUNTRY

--COUNTRY X PRODUCT
SELECT
    COUNTRY,
    StockCode,
    SUM(UnitPrice*Quantity) AS sales,
    SUM(Quantity) AS ORDER_QUANTITY,
    COUNT(DISTINCT InvoiceNo) AS ORDER_QTT,
    COUNT(DISTINCT CustomerID) AS ORDER_CUSTOMER_QTT
FROM SALES
GROUP BY COUNTRY, StockCode

--SPECIFIC PRODUCT'S SALES
SELECT
    SUM(UnitPrice*Quantity) AS SALES,
    SUM(Quantity) AS ORDER_QTT,
    COUNT(DISTINCT InvoiceNo) AS ORDER_QTT,
    COUNT(DISTINCT CustomerID) AS ORDER_CSTM
FROM SALES
WHERE StockCode = '21615'

--SPECIFIC PRODUCT X PERIODICAL
SELECT
    CONVERT(DATE, InvoiceDate,101) AS SALEDATE,
    SUM(UnitPrice*Quantity) AS SALES,
    SUM(Quantity) AS ORDER_QTT,
    COUNT(DISTINCT InvoiceNo) AS ORDER_QTT,
    COUNT(DISTINCT CustomerID) AS ORDER_CSTM
FROM SALES
WHERE StockCode IN ('21615', '21737')
GROUP BY CONVERT(DATE, INVOICEDATE, 101)
ORDER BY SALEDATE;