Create database BankingDB ;
Use BankingDB ;
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE,
    Add 
    );
ALTER TABLE Customer
ADD CONSTRAINT uq_Email UNIQUE (Email);
ALTER TABLE Customer
MODIFY COLUMN FirstName VARCHAR(50) NOT NULL;
ALTER TABLE Customer
ADD column City VARCHAR(10);
ALTER TABLE Customer
ADD Age TINYINT;
ALTER TABLE Customer ADD DateOfBirth DATE;
INSERT INTO Customer (CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth, City, Age)
VALUES
(102, 'Priya', 'Patil', 'priya.patil@gmail.com', '9999999999', '2025-05-03', '2000-09-20', 'Mumbai', 25),
(103, 'Harshada', 'Borade', 'harshada.borade@gmail.com', '85554879640', '2025-06-03', '2002-08-08', 'Mumbai', 23),
(104, 'Tanvi', 'Malhan', 'tanvi.malhan@gmail.com', '885421369', '2025-07-03', '2005-06-17', 'Pune', 20),
(105, 'Umesh', 'Sharma', 'umesh.sharma@gmail.com', '9028635379', '2025-11-04', '2006-03-17', 'Delhi', 19),
(106, 'Sahil', 'Pawar', 'sahil.pawar@gmail.com', '7854236987', '2025-11-09', '2003-10-10', 'Thane', 22),
(107, 'Ananya', 'Kaur', 'ananya.kaur@gmail.com', '896532147', '2025-11-11', '2003-01-09', 'Nagpur', 23);
UPDATE Customer
SET Phone = '9999999999'
WHERE CustomerID = 102;
UPDATE Customer SET Email = 'priya.patil@gmail.com' WHERE CustomerID = 102;
UPDATE Customer SET Email = 'harshada.borade@gmail.com' WHERE CustomerID = 103;
UPDATE Customer SET Email = 'tanvi.malhan@gmail.com' WHERE CustomerID = 104;
UPDATE Customer SET Email = 'umesh.sharma@gmail.com' WHERE CustomerID = 105;
UPDATE Customer SET Email = 'sahil.pawar@gmail.com' WHERE CustomerID = 106;
UPDATE Customer SET Email = 'ananya.kaur@gmail.com' WHERE CustomerID = 107;
UPDATE Customer SET City = 'Mumbai', Age = 23 WHERE CustomerID = 103;
UPDATE Customer SET City = 'Pune', Age = 20 WHERE CustomerID = 104;
UPDATE Customer SET City = 'Delhi', Age = 19 WHERE CustomerID = 105;
UPDATE Customer SET City = 'Thane', Age = 22 WHERE CustomerID = 106;
UPDATE Customer SET City = 'Nagpur', Age = 23 WHERE CustomerID = 107;
UPDATE Customer SET City = 'Kalyan', Age = 21 WHERE CustomerID = 102;
Select * FROM  	Customer;
Create table Accounts (
AccountID INT PRIMARY KEY,
CustomerID INT,
AccountType varchar(20),
Balance decimal(10,2),
foreign key (CustomerID) references Customer(CustomerID) );
INSERT INTO Accounts
(AccountID, CustomerID,AccountType,Balance)
VALUES
(1100, 107, 'Saving',1799.99); INSERT INTO Accounts(AccountID, CustomerID,AccountType,Balance)VALUES(1101, 106, 'Current',160000);
INSERT INTO Accounts(AccountID, CustomerID,AccountType,Balance)VALUES(1102, 105, 'Saving',123559.68);
INSERT INTO Accounts(AccountID, CustomerID,AccountType,Balance)VALUES(1103, 104, 'Saving',239999);
INSERT INTO Accounts(AccountID, CustomerID,AccountType,Balance)VALUES(1104, 103, 'Current',234567.11);
INSERT INTO Accounts(AccountID, CustomerID,AccountType,Balance)VALUES(1105, 102, 'Saving',780000);
create table Transactions (
TransactionID INT PRIMARY KEY,
AccountID INT,
TransactionDate DATE,
Amount DECIMAL (10,2),
TransactionType varchar(20),
foreign key (AccountID) references Accounts(AccountID) );
INSERT INTO Transactions (TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(1001, 1100, '2026-07-01', 1500.00, 'Deposit'),
(1002, 1101, '2026-07-02', 500.00, 'Withdrawal'),
(1003, 1102, '2026-07-02', 2500.50, 'Deposit'),
(1004, 1103, '2026-07-03', 1200.75, 'Transfer'),
(1005, 1104, '2026-07-03', 800.00, 'Withdrawal');
CREATE TABLE Branches (
	BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15));
    INSERT INTO Branches(BranchID,BranchName,BranchAddress,BranchPhone)VALUES('989', 'Lower Parel','Lodha Park Retail, Ground Floor, Unit 6A & 6B, Senapati Bapat Marg, Lower Parel (W), Mumbai – 400013','1860-266-2666');
	INSERT INTO Branches(BranchID,BranchName,BranchAddress,BranchPhone)VALUES('899', 'Ulhasnagar','Kalyan–Badlapur Road, Vitthalwadi, Ulhasnagar – 421002','1800-425-3800');
	INSERT INTO Branches(BranchID,BranchName,BranchAddress,BranchPhone)VALUES('011786', 'Kalyan','S No. 5 to 7, Shubham Apartment, Syndicate Road, Part A to D, Kalyan – 421301, Maharashtra','1800-1601');
	INSERT INTO Branches(BranchID,BranchName,BranchAddress,BranchPhone)VALUES('011782', 'Dombivli','Shop No. FG‑01, Runwal Galleria, Runwal Garden City, Shilphata Road, Dombivli (East), Kalyan,ombivli, Maharashtra – 421203','1800-1080');
    UPDATE Branches
SET BranchName = 'Dombivli',
    BranchAddress = 'Shop No. FG‑01, Runwal Galleria, Runwal Garden City, Shilphata Road, Dombivli (East), Kalyan, Maharashtra – 421203',
    BranchPhone = '1800-1080'
WHERE BranchID = '011782';
INSERT INTO Branches(BranchID,BranchName,BranchAddress,BranchPhone)VALUES('000605', 'Ulhasnagar','Ground Floor, Maharaja Hall, Shop No. 2, Kalyan–Ambernath Road, Ulhasnagar No. 3, Thane District – 421003, Maharashtra','2710201');
Select * from Branches;
Create table AccountBranches (
    AccountID INT,
    BranchID INT,
    AssignmentDate date,
    foreign key (AccountID) references Accounts(AccountID) );
    INSERT INTO AccountBranches(AccountID,BranchID,AssignmentDate)VALUES('1100','605','2025-09-01');
    INSERT INTO AccountBranches(AccountID,BranchID,AssignmentDate)VALUES('1101','609','2025-08-01');
	INSERT INTO AccountBranches(AccountID,BranchID,AssignmentDate)VALUES('1102','899','2025-08-11');
	INSERT INTO AccountBranches(AccountID,BranchID,AssignmentDate)VALUES('1103','989','2025-09-19');
	INSERT INTO AccountBranches(AccountID,BranchID,AssignmentDate)VALUES('1104','11782','2025-11-19');
	INSERT INTO AccountBranches(AccountID,BranchID,AssignmentDate)VALUES('1105','11786','2025-11-23');
INSERT INTO Loans (LoanID, CustomerID, LoanAmount, InterestRate, StartDate, EndDate)
VALUES
(201, 102, 50000.00, 7.5, '2026-07-01', '2029-07-01'),
(202, 103, 75000.00, 8.0, '2026-07-02', '2030-07-02'),
(203, 104, 30000.00, 6.5, '2026-07-03', '2028-07-03'),
(204, 105, 100000.00, 9.0, '2026-07-04', '2031-07-04'),
(205, 106, 45000.00, 7.0, '2026-07-05', '2029-07-05');  
Select * from AccountBranches;
select * from Loans;
Use BankingDB;
   describe Customer;
   Describe Loans;
Use BankingDB;
select * From AccountBranches;
Create table Branches_backup
(
BranchID Int primary key,
BranchName varchar(20),
BranchAddress varchar(50),
BranchPhone varchar(15)
);
// Copy data from one table to another table
insert into Branches_backup(BranchID,BranchName,BranchAddress,BranchPhone)
Select * from Branches;
Select * from Branches_backup;
# Order By Clause
select * from Branches
order by BranchName;
Select * from Branches
order by BranchId;
# Group By Clause
select city,sum(age) from Customer
group by city;
/* Column Alias*/
select city,sum(age) as Total from Customers
group by city;
/*Limit*/
select * from Customer limit 4;
/*Offset*/
SELECT *  FROM Customer LIMIT 2 OFFSET 4;

/* Having Clause*/
select city, sum(age) from Customer
group by city
having sum(age)>22;
/* Wildcards */
SELECT *  FROM Customer WHERE FirstName LIKE 'S%';
select *from Customer where LastName like 'K%';
select *from Customer where FirstName like 'A%';
select *from Customer where LastName like '_b';
select *from Customer where FirstName like '_a';
select *from Customer where FirstName like '_b%';
select *from Customer where LastName like '%S%';

/* Inserting Null Values*/
Describe Customer;
INSERT INTO Customer
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth, City, Age)
VALUES
(105, 'Harshada', 'Mehta', NULL, NULL, '2025-12-01', NULL, NULL, NULL);

/*Null Values */
Select * from Customer where FirstName is null;
Select * from Customer where FirstName is not null;

