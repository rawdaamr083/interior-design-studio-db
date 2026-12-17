/*design database*/
create database design_studio
on primary(
name='design_studio',
filename='C:\Users\user\OneDrive\Desktop\Data Base\MSSQL17.MSSQLSERVER\MSSQL\DATA\design_studio.mdf',
maxsize=100mb,
size=10mb,
filegrowth=5%
),
(
name='design_studio_sec1',
filename='C:\Users\user\OneDrive\Desktop\Data Base\MSSQL17.MSSQLSERVER\MSSQL\DATA\design_studio_sec1.ndf',
maxsize=100mb,
size=10mb,
filegrowth=5%


)
log on(
name='design_studio_log',
filename='C:\Users\user\OneDrive\Desktop\Data Base\MSSQL17.MSSQLSERVER\MSSQL\DATA\design_studio_log.ldf',
maxsize=120mb,
size=10mb,
filegrowth=7%
),
(
name='design_studio_log2',
filename='C:\Users\user\OneDrive\Desktop\Data Base\MSSQL17.MSSQLSERVER\MSSQL\DATA\design_studio_log2.ldf',
maxsize=120mb,
size=10mb,
filegrowth=7%
)
/*tables*/
/*client*/
use design_studio
create table clients(
ID int primary key  IDENTITY (1,1),
Name nvarchar(50) NOT NULL,
Phone nvarchar(15) CONSTRAINT id_clit3 unique not null ,
Email nvarchar(50) CONSTRAINT id_clit2 unique  not null ,
Address nvarchar(100)
)
/*--------------------------*/
/*designer*/
create table Designers(
Id int  CONSTRAINT id_designer primary key  IDENTITY (1,1),
DesignerName nvarchar(50) not null,
phone nvarchar(50) CONSTRAINT id_const3 unique  not null,
Email nvarchar(50) CONSTRAINT em_connst unique not null,
Specialization nvarchar (50) CONSTRAINT special_const check(Specialization IN ('Interior Design',
'Lighting',
'Furniture',
'Landscape'))
)
/*---------------------*/
/*supplier*/
create table supplier(
ID int primary key IDENTITY (1,1) ,
Name nvarchar(50) NOT NULL,
Phone nvarchar(15) CONSTRAINT id_supp1 unique not null ,
Email nvarchar(50) CONSTRAINT id_supp2 unique  not null ,
Address nvarchar(100)
)
/*----------------------*/
/*project*/
create table projects(
   id    int primary key IDENTITY (1,1) ,
   name_project    nvarchar  not null ,
   project_type  nvarchar not null,
   startdate    date  not null,
   end_date        date not null,
   Budget          int   not null,
   project_status  nvarchar(15)   constraint const_pr  default ('run'),
/*foreign key*/
client_id  int  constraint client_const  references clients(id) not null,
  constraint enddate_const check(startdate<end_date  )
)
/*---------------------*/
/*furniture*/
CREATE TABLE furniture (
 ID INT PRIMARY KEY IDENTITY (1,1) ,
Name_ VARCHAR (100) NOT NULL,
Category VARCHAR (30) NOT NULL,
Price DECIMAL (20, 2) NOT NULL CHECK (Price>0),
Quantity INT NOT NULL CHECK (Quantity >=0),
SUPPLIER_ID INT REFERENCES supplier (ID) NOT NULL
) 
/*--------------------------*/
/*quotes*/
create table quotes(
ID int primary key  IDENTITY (1,1),
Date_  date  not null,
valid_unit nvarchar(15) constraint const_qu1 default(' still offer'),
quotes_stauts nvarchar(15) constraint const_qu2 default(' run'),
/*fk*/
project_id  int constraint const_quot1 references projects(id)  not null
)
/*-------------------------*/
/*project_designer*/
CREATE TABLE project_designer
(
    project_id int  not null,
    designer_id int  not null,
    CONSTRAINT FK1_project_id_const FOREIGN KEY(project_id) REFERENCES projects(ID),
    CONSTRAINT FK_designer_id_const FOREIGN KEY(designer_id) REFERENCES designers(ID),
    CONSTRAINT PK_project_designer PRIMARY KEY(project_id,designer_id)
    
);
/*-----------------------------------------*/
/*project_furniture*/

CREATE TABLE project_furniture
(
   project_id int  not null,
   furniture_id int  not null,
   CONSTRAINT PK_project_furniture PRIMARY KEY(project_id,furniture_id),
   CONSTRAINT FK2_project_id_const FOREIGN KEY(project_id) REFERENCES projects(ID),
   CONSTRAINT FK_furniture_id_const FOREIGN KEY(furniture_id) REFERENCES furniture(ID) 
);
/*------------------------------*/

select physical_name from sys.database_files