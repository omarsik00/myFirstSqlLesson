CREATE TABLE sales_2022
(
  order_id       VARCHAR(10),
  order_date	 DATE,
  order_amount   INT
)

INSERT INTO sales_2022 VALUES ('or0001','2022-10-01',100000)
INSERT INTO sales_2022 VALUES ('or0002','2022-10-03',100000)
INSERT INTO sales_2022 VALUES ('or0003','2022-10-03',100000)
INSERT INTO sales_2022 VALUES ('or0004','2022-12-23',120000)

--
CREATE TABLE sales_2023
(
  order_id       VARCHAR(10),
  order_date	 DATE,
  order_amount   INT
)

INSERT INTO sales_2023 VALUES ('or0005','2023-05-01',50000)
INSERT INTO sales_2023 VALUES ('or0006','2023-07-31',70000)
INSERT INTO sales_2023 VALUES ('or0007','2023-12-31',120000)

--
SELECT *
FROM (
        SELECT * 
            FROM sales_2022
        UNION ALL
        SELECT * 
            FROM sales_2023) A --왜 a를 쓰지?