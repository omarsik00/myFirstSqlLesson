USE master;
GO

-- 2. 기존에 잘못 생성된 sql_study 데이터베이스 강제 삭제
IF DB_ID('sql_study') IS NOT NULL
BEGIN
    ALTER DATABASE sql_study SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE sql_study;
END
GO

-- 3. [핵심] 한글(VARCHAR)을 기본으로 인식하는 한국어 정렬 표준으로 데이터베이스 생성
CREATE DATABASE sql_study COLLATE Korean_Wansung_CI_AS;
GO