use sql_study;
go

SELECT * from apparel_product_info;

-- left
select product_id, left(product_id, 2) as 함수적용결과 --이 칼럼의 왼쪽기준 2개의 문자를 출력
from apparel_product_info;

-- substring
select product_id, substring(product_id, 6, 2) AS funcResult from apparel_product_info;
/*
JK_23FW_01	FW
JK_23FW_02	FW
CD_23FW_03	FW
BL_22SS_04	SS
SK_23SS_05	SS
OP_22SS_05	SS
*/

-- concat 단계적 세부주제
SELECT category1, category2, CONCAT(category1, '>', category2) AS funResult from apparel_product_info;

-- replace
select product_id, replace(product_id, 'F', 'A') as funcResult from apparel_product_info;
/*
JK_23FW_01	JK_23AW_01
JK_23FW_02	JK_23AW_02
CD_23FW_03	CD_23AW_03
BL_22SS_04	BL_22SS_04
SK_23SS_05	SK_23SS_05
OP_22SS_05	OP_22SS_05
*/

--ISNULL
SELECT category2, ISNULL(category2, 'no Info') as funcResult from apparel_product_info;
/*
재킷	재킷
재킷	재킷
카디건	카디건
블라우스	블라우스
치마	치마
NULL	no Info
*/