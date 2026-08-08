create database banking;
use banking;
create table customers(customer_id int,customer_name varchar(50),phone varchar(15),city varchar(50),account_type varchar(20));
create table accounts(account_no bigint,customer_id int,balance decimal(12,2),account_status varchar(20));
create table transactions(transaction_id int,account_no bigint,transaction_type varchar(20),amount decimal(12,2),transaction_date datetime,branch varchar(50));
create table branches(branch_id int,branch_name varchar(50),city varchar(50));



alter table customers add primary key (customer_id);
alter table accounts add primary key (account_no);
alter table transactions add primary key (transaction_id);
alter table branches add primary key (branch_id);

alter table transactions add index idx_transaction_account (account_no);

alter table accounts add constraint fk_accounts_customer foreign key(customer_id) references customers(customer_id);
alter table transactions add constraint fk_transactions_account foreign key(account_no) references accounts(account_no);




alter table accounts
add constraint chk_balance check (balance >= 0);
alter table transactions
add constraint chk_amount check (amount > 0);
alter table customers
add constraint uq_phone unique (phone);
alter table branches
add constraint uq_branch_name unique (branch_name);




create index idx_customer_city on customers(city);
create index idx_account_customer on accounts(customer_id);
create index idx_transaction_date on transactions(transaction_date);
create index idx_transaction_account on transactions(account_no);
create index idx_transaction_type on transactions(transaction_type);

insert into customers values
(1,'Rahul','9876543210','Hyderabad','Savings'),
(2,'Chandrika','9876543211','Chennai','Savings'),
(3,'Ibrahim','9876543212','Bangalore','Current'),
(4,'Gokul','9876543213','Mumbai','Savings'),
(5,'Jigeesha','9876543214','Delhi','Savings'),
(6,'Sonika','9876543215','Pune','Current'),
(7,'Ajay','9876543216','Vijayawada','Savings'),
(8,'Akshaya','9876543217','Jaipur','Savings'),
(9,'Harry','9876543218','Kolkata','Current'),
(10,'Tarak','9876543219','Kochi','Savings');

insert into accounts values
(100001,1,150000,'Active'),
(100002,2,80000,'Active'),
(100003,3,250000,'Active'),
(100004,4,50000,'Active'),
(100005,5,320000,'Active'),
(100006,6,120000,'Active'),
(100007,7,75000,'Active'),
(100008,8,450000,'Active'),
(100009,9,90000,'Active'),
(100010,10,180000,'Active');


insert into branches values
(1,'Main Branch','Hyderabad'),
(2,'Central Branch','Chennai'),
(3,'MG Road Branch','Bangalore'),
(4,'Andheri Branch','Mumbai'),
(5,'Connaught Branch','Delhi'),
(6,'Camp Branch','Pune'),
(7,'Benz Circle Branch','Vijayawada'),
(8,'MI Road Branch','Jaipur'),
(9,'Park Street Branch','Kolkata'),
(10,'Marine Branch','Kochi');

insert into transactions values
(1,100001,'Deposit',50000,'2026-01-10 10:15:00','Main Branch'),
(2,100001,'Withdrawal',20000,'2026-01-15 12:30:00','Main Branch'),
(3,100002,'Deposit',80000,'2026-02-05 09:45:00','Central Branch'),
(4,100003,'Deposit',150000,'2026-02-10 11:20:00','MG Road Branch'),
(5,100003,'Withdrawal',30000,'2026-02-18 14:10:00','MG Road Branch'),
(6,100004,'Withdrawal',10000,'2026-03-01 13:00:00','Andheri Branch'),
(7,100005,'Deposit',200000,'2026-03-12 10:30:00','Connaught Branch'),
(8,100005,'Withdrawal',50000,'2026-03-20 15:45:00','Connaught Branch'),
(9,100006,'Deposit',70000,'2026-04-05 09:15:00','Camp Branch'),
(10,100006,'Withdrawal',25000,'2026-04-15 16:20:00','Camp Branch'),
(11,100007,'Deposit',40000,'2026-05-01 11:00:00','Benz Circle Branch'),
(12,100008,'Deposit',300000,'2026-05-10 10:45:00','MI Road Branch'),
(13,100008,'Withdrawal',100000,'2026-05-18 14:30:00','MI Road Branch'),
(14,100009,'Deposit',60000,'2026-06-02 12:10:00','Park Street Branch'),
(15,100010,'Withdrawal',30000,'2026-06-15 13:40:00','Marine Branch');

update accounts a
join transactions t
on a.account_no = t.account_no
set a.balance = a.balance + t.amount
where t.transaction_type = 'Deposit';

update accounts a
join transactions t
on a.account_no = t.account_no
set a.balance = a.balance - t.amount
where t.transaction_type = 'Withdrawal';

delete from transactions
where amount <= 0;



