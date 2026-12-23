CREATE DATABASE BankingDB;
USE BankingDB;

CREATE TABLE Customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches (
    AssignmentDate DATE
);

CREATE TABLE Loans(
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);


select * from Loans;

ALTER TABLE Customers ADD DateOfBirth DATE;
ALTER TABLE Customers MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance CHECK (Balance >= 1000);

DROP TABLE AccountBranches;




ALTER TABLE Customers
ADD CONSTRAINT PK_Customers PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
MODIFY AccountID INT PRIMARY KEY;

ALTER TABLE Branches
MODIFY BranchID INT PRIMARY KEY;

ALTER TABLE Transactions
ADD CONSTRAINT PK_Transactions PRIMARY KEY (TransactionID);

ALTER TABLE Loans
ADD CONSTRAINT PK_Loans PRIMARY KEY (LoanID);




ALTER TABLE Accounts ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);

ALTER TABLE Accounts ADD BranchID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID) REFERENCES Branches(BranchID);

ALTER TABLE Transactions ADD AccountID INT;

ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID);

ALTER TABLE Loans ADD CustomerID INT;

ALTER TABLE Loans
ADD CONSTRAINT FK_Loans_Customers
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);




ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);




SELECT * FROM Accounts;
SELECT * FROM Transactions;
SELECT * FROM Loans;

DESCRIBE Accounts;
DESCRIBE Loans;
DESCRIBE Customers;
DESCRIBE Branches;
DESCRIBE Transactions;



ALTER TABLE Loans
DROP FOREIGN KEY FK_Loans_Customers;

ALTER TABLE Loans
DROP COLUMN CustomerID;

ALTER TABLE Transactions
DROP FOREIGN KEY FK_Transactions_Accounts;

ALTER TABLE Transactions
DROP COLUMN AccountID;



INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(101, 'Rahul', 'rahul@gmail.com', '9876543210', '1998-04-15');

INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(102,'Sita','sita@gmail.com','7020244979','1999-03-16');

INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(103,'Arya','arya@gmail.com','9823317979','2007-05-12');
INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(104,'Aryan','aryan@gmali.com','8329460069','2005-02-10');
INSERT INTO Customers
(CustomerID, FirstName, Email, Phone, DateOfBirth)
VALUES
(105,'Usha','usha@gmail.com','9823317979','2006-07-27');

SELECT * FROM Customers;
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202,102,'Savings',24000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(203,103,'Savings',26000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(204,104,'Savings',27000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(205,105,'Savings',28000);

select*from Accounts;

SET SQL_SAFE_UPDATES=0

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Customers
SET Email='rahul@gmail.com'
WHERE CustomerID=101;


update accounts 
set balance=30000
where customerID=2001;

select * from accounts;

delete from transactions
where transactionTD=302;
select * from transactionns;

delete from accounts 
where accountID =202;

Select*from Customers;

SELECT FirstName, Email, Phone
FROM Customers;

select AccountID,AccountType,Balance from Accounts;

Select*From Accounts
Where AccountType = 'Savings';

select*from Accounts
where Balance > 25000;

select*from Transactions
where Amount between 5000 and 20000;

select*from Customers
where CustomerID in (101,102,103);

select*from Customers
where FirstName like 'R%';

select*from Accounts
where AccountType="Current";

select*from Accounts
where Balance<15000;

select*from Accounts
where Balance between 1000 and 10000;

select*from Customers
where CustomerID in(104,105);

select * from Customers
where firstname like "s%";

select*from Customers order by FirstName asc;

select*from Accounts
order by Balance desc;

select distinct AccountType
from Accounts;

select*from Accounts order by Balance desc limit 3;

select*from Transactions limit 5 offset 2;

select*from Customers 
order by firstname asc;

select*from transactions order by Amount desc limit 5;

select distinct transactionType from Transactions;

select*from Transactions limit 4 offset 3;

select*from Customers
where Phone is null;

select*from Customers
where Email is not null;

select*from Customers 
where Email is null;

select * from Accounts
where Balance is not null;

select AccountID,
       Balance,
       case
           when Balance >= 50000 then 'Premium Account'
           when Balance >= 25000 then 'Standard Account'
           else 'Basic Account'
       end as AccountCategory
from Accounts;

select TransactionID,Amount,
case
    when Amount >= 10000 then "high transaction"
    when Amount >= 5000 then "medium transaction"
    else "low transaction"
end as TransactionCategory
from Transactions;

select AccountID,Balance,
       rank() over (order by Balance desc) as BalanceRank
from Accounts;

select TransactionID,Amount,sum(Amount) over (order by TransactionDate) as RunningTotal from Transactions;

select TransactionID,Amount,avg(Amount) over () as AverageTransaction from Transactions;

select AccountID,Balance,rank() over (order by Balance desc) as CustomerRank from Accounts;

select AccountID,Balance,sum(Balance) over (order by AccountID) as RunningTotal from Accounts;

select TransactionID,Amount,max(Amount) over () as MaximumAmount from Transactions;

select * from Customers where FirstName like 'A%';

select*from Customers where Email like '%gmail%';

SELECT *
FROM Customers
WHERE firstname LIKE '%a';

SELECT *
FROM Customers
WHERE firstname LIKE 'R%';

SELECT *
FROM Customers
WHERE Email LIKE '%yahoo%';

SELECT *
FROM Customers
WHERE firstname LIKE 'P%';

select * from Customers 
where Phone like '%99';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

insert into Transactions
 (TransactionId, TransactionDate, Amount, TransactionType) 
 values
(1, '2026-05-28', 250000, 'Deposit'),
(2, '2026-05-29', 15000, 'Withdrawal'),
(3, '2026-05-30', 50000, 'Deposit'),
(4, '2026-06-01', 10000, 'Transfer'),
(5, '2026-06-02', 75000, 'Deposit');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

select * from Accounts 
where AccountType in ('Salary','Savings');

INSERT INTO Transactions VALUES(101, '2026-12-01', 5000, 'Deposit'),
(102, '2026-12-02', 7000, 'Withdrawal'),
(103, '2026-12-03', 10000, 'Deposit'),
(104, '2026-12-04', 3000, 'Withdrawal'),
(105, '2026-12-05', 8000, 'Deposit');


select * from Transactions 
where TransactionType in ('Withdrawal','Deposit');

select * from Customers where CustomerID in (103,104);

select * from Accounts where AccountID in (201,203);

SELECT *
FROM Customers
ORDER BY firstname ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

select * from Customers order by firstname asc;

select * from Accounts order by AccountType asc;

select * from Transactions order by Amount desc;

select * from Customers;

 
select * from Customers order by DateofBirth asc;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

SELECT * FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

SELECT * FROM Customers
LIMIT 4;

SELECT * FROM Accounts
LIMIT 3 OFFSET 2;

SELECT * FROM Transactions
ORDER BY TransactionDate DESC
LIMIT 5;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

select * from customers;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT
CONCAT(CustomerID,' - ',firstname) AS details
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;
SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select * from customers

SELECT CURDATE(); 

SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

select*from Accounts;

INSERT INTO Loans (LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID)
VALUES
(1, 500000, 8.5, '2026-01-10', '2031-01-10', 101),
(2, 300000, 9.0, '2026-02-15', '2030-02-15', 102),
(3, 200000, 7.5, '2026-03-20', '2030-03-20', 103),
(4, 150000, 11.0, '2026-04-05', '2029-04-05', 104),
(5, 800000, 10.5, '2026-05-12', '2036-05-12', 105);

Select
    LoanID,
    CustomerID, LoanAmount, RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;

SELECT
    LoanID, CustomerID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;

select a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a
inner join Transactions t
on a.AccountID = t.AccountID;

select*from Transactions;
 
select a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a
left join Transactions t
on a.AccountID = t.AccountID;

select a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a
inner join Transactions t
on a.AccountID = t.AccountID where t.TransactionType = 'Deposit';

select a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
from Accounts a
inner join Transactions t
ON a.AccountID = t.AccountID where a.Balance > 30000 order by a.Balance desc;

