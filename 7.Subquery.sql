--■ product_info : 제품에 대한 정보
CREATE TABLE product_info
(
  product_id		VARCHAR(4) ,
  product_name		VARCHAR(100),
  category_id		VARCHAR(3),
  price				INT,
  display_status	VARCHAR(10),
  register_date		DATE
)
INSERT INTO product_info VALUES ('p001','A노트북 14inch','c01',1500000,'전시중','2022-10-02')
INSERT INTO product_info VALUES ('p002','B노트북 16inch','c01',2000000,'전시중지','2022-11-30')
INSERT INTO product_info VALUES ('p003','C노트북 16inch','c01',3000000,'전시중','2023-03-11')
INSERT INTO product_info VALUES ('p004','D세탁기','c01',1500000,'전시중','2021-08-08')
INSERT INTO product_info VALUES ('p005','E건조기','c01',1800000,'전시중','2022-08-09')
INSERT INTO product_info VALUES ('p006','핸드폰케이스','c02',21000,'전시중','2023-04-03')
INSERT INTO product_info VALUES ('p007','노트북 액정보호필름','c02',15400,'전시중','2023-04-03')

--■ product_info : 제품 카테고리에 대한 정보
CREATE TABLE category_info
(
  category_id   VARCHAR(10),
  category_name VARCHAR(10)
)

INSERT INTO category_info VALUES ('c01','가전제품')
INSERT INTO category_info VALUES ('c02','액세서리')
SELECT  * FROM product_info

--■ event_info : 이벤트 제품에 대한 정보
CREATE TABLE event_info
(
  event_id   VARCHAR(3),
  product_id VARCHAR(4)
)

INSERT INTO event_info VALUES ('e1','p001')
INSERT INTO event_info VALUES ('e1','p002')
INSERT INTO event_info VALUES ('e1','p003')
INSERT INTO event_info VALUES ('e2','p003')
INSERT INTO event_info VALUES ('e2','p004')
INSERT INTO event_info VALUES ('e2','p005')


--SELECT 
SELECT 
    product_id,
    product_name,
    category_id,
    price,
    display_status,
    register_date,
    (SELECT category_name FROM category_info WHERE category_id = P.category_id)
    AS category_name
FROM product_info P

--FROM
SELECT *
FROM (
        SELECT 
            category_id,
            COUNT(product_id) AS COUNT_OF_PRODUCT
        FROM product_info
        GROUP BY category_id
        ) P
WHERE COUNT_OF_PRODUCT >= 5

