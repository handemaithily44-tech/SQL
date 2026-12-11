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

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);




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