/*
올려주신 두 파일(`customer.txt`, `sales.txt`)은 안을 보니 **탭(Tab)으로 데이터가 구분**되어 있고, 줄바꿈이 포함된 대용량 텍스트 파일이네요.
지금처럼 **도커(Docker) 환경에서 MS-SQL**을 쓸 때는 데이터베이스 엔진이 내 맥북의 로컬 폴더에 직접 접근할 수가 없습니다. 도커라는 독립된 방에 격리되어 있기 때문이죠.
따라서 가장 깔끔하고 빠른 업로드 방법은 "1) 파일을 도커 내부로 복사한 뒤, 2) VS Code에서 `BULK INSERT` 명령어로 한 번에 밀어 넣는 것"입니다.

## 1단계: 터미널에서 파일을 도커 안으로 복사하기

먼저 맥의 터미널(Terminal.app)을 열고, 파일이 다운로드된 폴더(예: 다운로드 폴더)로 이동하거나 파일이 있는 곳에서 아래 명령어를 실행합니다.

> 💡 터미널에서 `docker ps`를 입력해 현재 실행 중인 MS-SQL 컨테이너 이름을 먼저 확인하세요. (아래 코드의 `<컨테이너_이름>` 자리에 그걸 적어주시면 됩니다. 보통 `mssql_server` 등으로 되어 있습니다.)

```bash
# customer.txt와 sales.txt를 도커 내부의 /tmp/ 폴더로 복사
docker cp customer.txt <컨테이너_이름>:/tmp/customer.txt
docker cp sales.txt <컨테이너_이름>:/tmp/sales.txt

```

이러면 데이터베이스 엔진이 파일을 읽을 수 있도록 도커 배달이 완료됩니다.
*/
---

/*
## 2단계: VS Code에서 대량 데이터를 받을 테이블 만들기
이제 VS Code 쿼리 창으로 돌아와서 두 파일의 규격에 맞는 깨끗한 테이블을 생성해 줍니다.
아까 데이터베이스를 한국어 설정(`Korean_Wansung_CI_AS`)으로 깔끔하게 새로 만드셨기 때문에, 이번에는 `NVARCHAR`를 쓰지 않고 교재 스타일의 **`VARCHAR`를 그대로 써도 한글이 절대 깨지지 않습니다!**
*/

USE sql_study;
GO

-- 1. 고유 고객 테이블 생성
IF OBJECT_ID('customer', 'U') IS NOT NULL DROP TABLE customer;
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
GO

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
GO

/*
## 3단계: `BULK INSERT`로 한 번에 업로드하기
테이블 껍데기가 만들어졌으니, 아까 도커 분리 수거함(`/tmp/`)에 넣어둔 파일들을 테이블에 그대로 쏟아붓겠습니다. 아래 쿼리를 실행해 주세요.
*/

USE sql_study;
GO

-- 1. customer 테이블에 데이터 밀어넣기
BULK INSERT customer
FROM '/tmp/customer.txt'
WITH (
    FIRSTROW = 2,           -- 1번째 줄(컬럼명 헤더)은 제외하고 2번째 줄부터 가져옴
    FIELDTERMINATOR = '\t', -- 탭(\t)으로 구분된 파일임을 명시
    ROWTERMINATOR = '\n'    -- 엔터(줄바꿈)로 행을 구분
);
GO

-- 2. sales 테이블에 데이터 밀어넣기
BULK INSERT sales
FROM '/tmp/sales.txt'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = '\t',
    ROWTERMINATOR = '\n'
);
GO

/*
## 🎉 잘 들어갔는지 최종 확인
업로드가 끝나면 아래 명령어로 데이터가 깨짐 없이 잘 들어갔는지 슥 훑어보시면 됩니다.
*/
SELECT TOP 10 * FROM customer;
SELECT TOP 10 * FROM sales;

--`sales` 테이블의 양이 꽤 많을 텐데, `BULK INSERT`를 쓰면 몇 십만 건의 데이터도 몇 초 만에 뚝딱 들어갑니다. 터미널 복사부터 차근차근 진행해 보세요!