
CREATE TABLE Language(Language_ID NUMBER(10),Language_Name VARCHAR2(50),Country VARCHAR2(50),State VARCHAR(50),PRIMARY KEY(Language_ID));

CREATE TABLE Film(Film_ID NUMBER(10),Title VARCHAR2(50),Date_of_Realease Date,Film_budget Number(10),Characters Number(20),Genre VARCHAR2(50),PRIMARY KEY(Film_ID));

CREATE TABLE Artists(Artist_ID Number(10),Contact_number Number(10),Film_ID Number(10),Primary Key(Artist_ID),Foreign Key(Film_ID)References Film(Film_ID));

CREATE TABLE Dubbing(Dub_ID Number(10),Film_ID Number(10),Language_ID Number(10),PRIMARY KEY(Film_ID,Language_ID),Foreign Key(Film_ID)References Film(Film_ID),Foreign Key(Language_ID)references Language(Language_ID));

CREATE TABLE DVD(Inventory_ID Number(10),Film_ID Number(10),Dvd_date Date,Primary Key(Inventory_ID),Foreign Key(Film_ID)References Film(Film_ID));

CREATE TABLE Store(Store_ID Number(10),Store_Name Varchar2(50),Address Varchar(255),City Varchar(255),State Varchar(255),Postal_Code varchar(255),Primary Key(Store_ID));

CREATE TABLE FilmRental(Rental_ID Number(10),Store_ID Number(10),Rent_date date,Primary key(Rental_id),Foreign key(Store_ID)References Store(Store_ID));

CREATE TABLE Customer(User_ID Number(10),Store_ID Number(10),Age Number(3),Email Varchar2(50),Phone_No Number(10),Primary Key(User_ID),Foreign Key(Store_ID)References Store(Store_ID));

CREATE TABLE Payment(Payment_ID Number(10),Rental_ID Number(10),User_ID number(10),Amount Number(10),Payment_date date,Primary key(Payment_ID),Foreign key(Rental_ID)References FilmRental(Rental_ID),Foreign Key(User_ID)References Customer(User_ID));

CREATE TABLE Actress(Artist_ID Number(10),Actress_Name varchar(50),Social_Media varchar(50),Contact_Num number(10),Primary Key(Artist_ID),Foreign Key(Artist_ID)References Artists(Artist_ID));

CREATE TABLE Actor(Artist_ID Number(10),Actor_Name varchar(50),Social_Media varchar(50),Contact_Num number(10),Awards number(10),Primary Key(Artist_ID),Foreign Key(Artist_ID)References Artists(Artist_ID));

CREATE TABLE Comedians(Artist_ID Number(10),Name varchar(50),Contact_Num number(10),Email varchar(50),Primary Key(Artist_ID),Foreign Key(Artist_ID)References Artists(Artist_ID));
