use sql_study;
go

CREATE TABLE grocery_sales
(
  order_id		 VARCHAR(5),
  order_date	 DATE,
  sales_channel	 VARCHAR(10),
  category_name	 VARCHAR(10),
  product_name   VARCHAR(20),
  sales_amount	 INT,
  sales_quantity INT
)

INSERT INTO grocery_sales VALUES (1,'2023-01-10','자사몰','라면','매운맛라면','1000','1')
INSERT INTO grocery_sales VALUES (2,'2023-01-10','자사몰','라면','매운맛라면','2000','2')
INSERT INTO grocery_sales VALUES (3,'2023-02-15','오픈마켓','라면','짜장라면','3000','2')
INSERT INTO grocery_sales VALUES (3,'2023-02-15','오픈마켓','과자','초코과자','3000','1')
INSERT INTO grocery_sales VALUES (3,'2023-02-15','오픈마켓','과자','땅콩과자','4000','2')
INSERT INTO grocery_sales VALUES (4,'2023-02-22','오픈마켓','과자','초코과자','9000','3')
INSERT INTO grocery_sales VALUES (5,'2023-02-22','편의점','과자','초코과자','12000','4')
INSERT INTO grocery_sales VALUES (6,'2023-03-20','직영매장','음료','아메리카노','3000','3')

--월별 제품 매출 및 수량
SELECT 
    MONTH(order_date) AS SALES_MONTH,
    SUM(sales_amount) AS AMOUNT_BY_MONTH,
    SUM(sales_quantity) AS QUANTITY_BY_MONTH
FROM grocery_sales
GROUP BY MONTH(order_date)

--판매채널 별 제품 판매 매출과 수량
select 
    sales_channel as CHANEL_NAME,
    sum(sales_amount) as AMOUNT_BY_channel,
    SUM(sales_quantity) AS QUANTITY_BY_channel
from grocery_sales
group by sales_channel

--판매채널의 대분류 별로 제품의 판매 매출과 수량 | 자사몰 오픈마켓 > 온라인 / 편의점 직역매장 > 오프라인
select
    case
        when sales_channel in ('자사몰', '오픈마켓') then '온라인'
        when sales_channel in ('편의점', '직영매장') then '오프라인'
    end as CHANEL_NAME,
    sum(sales_amount) as AMOUNT_BY_channel,
    SUM(sales_quantity) AS QUANTITY_BY_channel
from 
group by 
    case
        when sales_channel in ('자사몰', '오픈마켓') then '온라인'
        when sales_channel in ('편의점', '직영매장') then '오프라인'
    end


--제품별로 판매 매출과 수량 확인 후 총 판매수량 3개 이상인 제품만
SELECT 
    product_name,
    SUM(sales_amount) AS AMOUNT_BY_PRODUCT,
    SUM(sales_quantity) AS QUANTITY_BY_PRODUCT
FROM grocery_sales
GROUP BY product_name
HAVING SUM(sales_quantity) >= 3 --WHERE에는 집계함수(SUM, COUNT 등)를 못 쓴다. WHERE가 실행되는 시점엔 아직 그룹화/집계가 안 끝났으니까. 반면 HAVING은 GROUP BY로 묶고 SUM/COUNT 계산까지 끝난 뒤에 작동해서 그 결과값으로 필터링


-- ORDER BY
CREATE TABLE employee_info
(
  employee_id	VARCHAR(5),
  employee_name	VARCHAR(10),
  join_date		DATE,
  salary		INT
)

INSERT INTO employee_info VALUES ('a001','이민규','2020-10-03',5000)
INSERT INTO employee_info VALUES ('a002','최태호','2015-02-02',6000)
INSERT INTO employee_info VALUES ('a003','김미나','2016-12-31',7500)
INSERT INTO employee_info VALUES ('a004','이주영','2012-05-20',8000)
INSERT INTO employee_info VALUES ('a005','민다혜','2012-05-26',8000)

SELECT 
    employee_id,
    employee_name,
    join_date as join_dt,
    salary
FROM employee_info
ORDER BY 4 DESC, 3 ASC