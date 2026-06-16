USE sql_study;
GO
--SELECT 표현식

--1 *(모든 칼럼 보여줘)
--1.1
SELECT  * FROM staff
--1.2
SELECT employee_id, employee_name, gender, birth_date, department_id, position
FROM staff;

--2.alias
SELECT employee_id, birth_date as dob
from staff;

--3.distinct (중복이면 중복건 제외 한 번만 출력)
SELECT DISTINCT gender as gen from staff;
--3.1중복값 제거해야 하는 칼럼이 하나가 아니라 여러개라면?
SELECT DISTINCT gender AS gen, Position as pos from staff;

--#함수랑 표현식은 다른 개념인가?
/*
표현식 : select 절에서만 사용
함수 : 
*/
