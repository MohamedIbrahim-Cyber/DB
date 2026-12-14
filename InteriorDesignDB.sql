USE MASTER;
GO
CREATE DATABASE FurnitureProjectDATABASE
 ON PRIMARY
	(
		NAME = Design_Primary,
		FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\Design_Primary.mdf',
		SIZE = 20 MB,
		MAXSIZE = 200MB,
		FILEGROWTH = 20%
	),
	FILEGROUP SecondaryFileGroup
	(
		NAME = Design_Secondary,
		FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\Design_Seconday.ndf',
		SIZE = 30MB,
		MAXSIZE = 150MB,
		FILEGROWTH = 30MB
	)
	LOG ON
	(
		NAME = First_Logs,
		FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\First_Logs.ldf',
		SIZE = 5MB,
		MAXSIZE = 50MB,
		FILEGROWTH = 10MB
	),
	(
		NAME = Second_Logs,
		FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\Second_Logs.ldf',
		SIZE = 5MB,
		MAXSIZE = 50MB,
		FILEGROWTH = 20MB
	);
	GO
USE FurnitureProjectDATABASE;
GO

	create table clients(
		ID int IDENTITY(1,1) CONSTRAINT PK_clients primary key,
		Name nvarchar(50) NOT NULL,
		Phone varchar(20) ,
		Email nvarchar(50) CONSTRAINT UQ_Client_Emails UNIQUE,
		Client_Address nvarchar(100) NOT NULL CONSTRAINT DF_Client_Address DEFAULT 'Unkown'
	);

create table project(
   id    int IDENTITY (1,1) CONSTRAINT PK_project PRIMARY KEY,
   name_project    nvarchar(50) not null,
   project_type  nvarchar(50) not null,
   startdate    date not null,
   end_date        date,
   Budget          decimal (15, 3) CONSTRAINT CK_Budget_Check CHECK (Budget > 0),
   project_status  nvarchar(50) CONSTRAINT DF_Project_Status DEFAULT 'Pending' CONSTRAINT CK_project_status CHECK (project_status IN ('Pending', 'In Progress', 'Completed', 'Cancelled')),
   client_id  int not null,
   constraint CK_enddate_const check(startdate<end_date),
   constraint FK_client_const foreign key (client_id) references clients(id)
);

CREATE TABLE quotes (
    id INT IDENTITY(1,1) CONSTRAINT PK_quotes PRIMARY KEY,
    quote_date DATE NOT NULL,
    valid_until DATE NOT NULL,
    quote_status NVARCHAR(50) NOT NULL CONSTRAINT DF_Quote_Status DEFAULT 'Pending'
        CONSTRAINT CK_quote_status CHECK (quote_status IN ('Pending', 'Approved', 'Rejected')),
    project_id INT NOT NULL,
    CONSTRAINT CK_quote_dates CHECK (quote_date < valid_until),
    CONSTRAINT FK_quotes_project FOREIGN KEY (project_id) REFERENCES project(id) ON DELETE CASCADE ON UPDATE CASCADE
);

	create table Designers(
        ID int IDENTITY (1,1),
        DesignerName nvarchar(50) not null,
        phone nvarchar(20),
        Email nvarchar(50),
        Specialization nvarchar (50),
        CONSTRAINT UQ_Designer_Email unique (Email),
        CONSTRAINT PK_designer primary key(ID),
        CONSTRAINT UQ_Designer_Phone unique (phone),
        CONSTRAINT CK_Designer_Specialization check(Specialization IN('Interior Design','Lighting','Furniture','Landscape'))
    );

	CREATE TABLE Suppliers
	(
		ID int IDENTITY (1,1) CONSTRAINT PK_Suppliers_ID PRIMARY KEY,
		Supplier_Name NVARCHAR(100) NOT NULL,
		Phone VARCHAR(20),
		Email NVARCHAR(50),
		Supplier_Address  NVARCHAR(100)
	);

	CREATE TABLE furniture (
		ID INT IDENTITY (1,1) NOT NULL CONSTRAINT PK_Furniture_ID PRIMARY KEY,
		Furniture_Name NVARCHAR (150) NOT NULL,
		Category NVARCHAR  (50) NOT NULL,
		Price DECIMAL (20, 2) NOT NULL CONSTRAINT CK_Price_Check CHECK (Price>0),
		Quantity INT NOT NULL CONSTRAINT CK_Quantity CHECK (Quantity >=0),
		SUPPLIER_ID INT NOT NULL CONSTRAINT FK_furniture_Suppliers_CONST REFERENCES Suppliers(ID) ON DELETE CASCADE ON UPDATE CASCADE
	);
	CREATE TABLE project_designer
	(
		project_id int NOT NULL,
		designer_id int NOT NULL,
		CONSTRAINT PK_project_designer PRIMARY KEY(project_id,designer_id),
		CONSTRAINT FK1_project_id_const FOREIGN KEY(project_id) REFERENCES project(id),
		CONSTRAINT FK_designer_id_const FOREIGN KEY(designer_id) REFERENCES designers(ID)
	);

	CREATE TABLE project_furniture
	(
		project_id    INT NOT NULL,
		furniture_id  INT NOT NULL,
		Quantity_Used INT NOT NULL DEFAULT 1,
		CONSTRAINT PK_project_furniture  PRIMARY KEY (project_id, furniture_id),
		CONSTRAINT FK2_project_id_const  FOREIGN KEY (project_id)   REFERENCES project(id),
		CONSTRAINT FK_furniture_id_const FOREIGN KEY (furniture_id) REFERENCES furniture(ID)
	);

