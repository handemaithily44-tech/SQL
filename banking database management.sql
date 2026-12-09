create database BankingDB;
use BankingDB;
create table Customers(customer_id int primary key,Firstname varchar(50),Lastname varchar(50),Email varchar(100),Phone varchar(15),AccountCreationDate date);
describe Customers;