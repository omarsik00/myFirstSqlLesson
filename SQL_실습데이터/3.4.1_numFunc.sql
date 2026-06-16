/***********************************************************
■ 데이터 3.4.1
■ sales : 매출에 대한 정보
■ 방법 : CREATE부터 INSERT INTO의 마지막줄까지 드래그 후 실행(단축키F5)시켜주세요.
************************************************************/

CREATE TABLE sales
(
  order_date		DATE,
  refund_date		DATE,
  product_name	    VARCHAR(10),
  sales_amount		INT,
  sales_amount_usd  DECIMAL(38,2)
)

INSERT INTO sales VALUES('2023-01-01',NULL,'신발',80000,60.38)
INSERT INTO sales VALUES(NULL,'2023-01-02','신발',-80000,-60.38)
INSERT INTO sales VALUES('2023-02-10',NULL,'책',40000,30.19)
INSERT INTO sales VALUES('2023-02-10',NULL,'카디건',35000,26.42)
INSERT INTO sales VALUES('2023-03-31',NULL,'신발',40000,30.19)

SELECT * from sales;

--abs 절대깂
select sales_amount, ABS(sales_amount) as funcResult from sales;
/*
80000	80000
-80000	80000
40000	40000
35000	35000
40000	40000
*/

--ceiling 
select sales_amount_usd, ceiling(sales_amount_usd) as funcResult from sales;
/*
60.38	61
-60.38	-60
30.19	31
26.42	27
30.19	31
*/

--round
select sales_amount_usd
    , round(sales_amount_usd, 1) as funcResult1 -- 0.x
    , round(sales_amount_usd, 0) as funcResult2 -- x.0
    , round(sales_amount_usd, -1) as funcResult3 -- x0.0
from sales;
/*
60.38	60.40	60.00	60.00
-60.38	-60.40	-60.00	-60.00
30.19	30.20	30.00	30.00
26.42	26.40	26.00	30.00
30.19	30.20	30.00	30.00
*/