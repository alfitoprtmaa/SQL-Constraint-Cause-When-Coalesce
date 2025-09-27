-- 1. Create table practice and the column praciticeid integer, practice_field varchar(50) with both being not null
select * from practice p;

create table practice (
	practiceid integer not null,
	practice_field varchar(50) not null
);

drop table practice;

-- 2. Make the lastname field of employees table always have a value
alter table employees
alter column lastname set not null;

-- 3. Create table called pets and the column petid that is unique, name varchar(25) and mustn’t have null values.
create table pets (
	petid integer unique,
	name varchar(25) not null
)

select * from pets;

-- 4. Make the companyname field of shippers table is unique.
alter table shippers
add constraint companyname unique (companyname);

-- 5. create table called pets and the column petid that is primary key, name varchar(25) and mustn’t have null values.
create table pets (
	petid integer primary key,
	name varchar(25) not null
);

select * from pets p;

-- 6. Drop primary key for pets and re-create primary key
alter table pets
drop constraint pets_pkey;

alter table pets
add primary key (petid);


-- 7. Drop old pets table and Re-create table called pets and the column petid that is primary key, name varchar(25) and mustn’t have null values, customerid char(5) which can’t be null and a foreign key from customers table.
drop table pets;

create table pets (
	petid integer primary key,
	name varchar(25) not null,
	customerid varchar(5) not null,
	foreign key (customerid) references customers (customerid)
);

-- 8. Drop old pets table and Re-create table called pets and the column petid that is primary key, name varchar(25) and mustn’t have null values, customerid char(5) which can’t be null and a foreign key from customers table, weight integer which has to be greater than 0 and less than 200
drop table pets;

create table pets (
	petid integer primary key,
	name varchar(25) not null,
	customerid varchar(5) not null,
	weight integer constraint pets_weight check (weight > 0 and weight < 200),
	foreign key (customerid) references customers (customerid)
);