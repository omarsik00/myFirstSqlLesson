use sql_study;
go

CREATE TABLE customer
(
  customer_id		VARCHAR(5),
  last_name			VARCHAR(5),
  first_name		VARCHAR(5),
  phone_number		VARCHAR(20),
  email				VARCHAR(20),
  date_of_birth		DATE
)

INSERT INTO customer VALUES('c001','유','민수','010-1234-5678',NULL,'2000-10-01')
INSERT INTO customer VALUES('c002','김','지은','010-3333-3333','abc@ab.com','1998-10-20')
INSERT INTO customer VALUES('c003','최','진희','010-9876-0001','ddd@cc.com','1997-03-03')
INSERT INTO customer VALUES('c004','김','민국',NULL,'aaa@ab.com','1993-07-20')
INSERT INTO customer VALUES('c005','민','경섭',NULL,NULL,'1980-04-30')

--fullname
select concat(last_name, first_name) as FULLNAME from customer;

--customer contact
select ISNULL(phone_number, email) as CONTACT_INFO from customer;

--year
select 2023-year(date_of_birth) as age from customer;

--year / case
select case 
    when 2023-year(date_of_birth) between 20 and 29 then '20대'
    when 2023-year(date_of_birth) between 30 and 39 then '30대'
    when 2023-year(date_of_birth) between 40 and 49 then '40대'
    end
    as AgeBand
from customer;

--
select 
    customer_id,
    concat(last_name, first_name) as FULLNAME,
    ISNULL(phone_number, email) as CONTACT_INFO,
    2023-year(date_of_birth) as age,
    case
        when 2023-year(date_of_birth) between 20 and 29 then '20대'
        when 2023-year(date_of_birth) between 30 and 39 then '30대'
        when 2023-year(date_of_birth) between 40 and 49 then '40대'
    end
    as AgeBand
from customer;
