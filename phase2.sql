use FurnitureProjectDATABASE
/*part1=> modifing*/
--table clients
insert into clients (name, phone, email,Client_Address )
values
('ahmed',   '01065301706', 'ahmed@mail.com',   '46 nasr street in madinty'),
('sara',    '01123456789', 'sara@mail.com',    '12 tahrir street in cairo'),
('mona',    '01234567890', 'mona@mail.com',    '8 el haram street in giza'),
('youssef', '01098765432', 'youssef@mail.com', '25 el nile street in maadi'),
('omar',    '01587654321', 'omar@mail.com',    '5 mostafa kamel street in alexandria'),
('nour',    '01011223344', 'nour@mail.com',    '30 el gomhoria street in mansoura'),
('hassan',  '01199887766', 'hassan@mail.com',  '17 el horreya street in tanta');
--============================================================================
--table designer
insert into Designers (DesignerName, phone, Email, Specialization)
values
('rawda',   '0106598636',  'rawda@mail.com',   'Interior Design'),
('sara',    '01123456789', 'sara@mail.com',    'Lighting'),
('mona',    '01234567890', 'mona@mail.com',    'Furniture'),
('youssef', '01098765432', 'youssef@mail.com', 'Landscape'),
('omar',    '01587654321', 'omar@mail.com',    'Interior Design'),
('nour',    '01011223344', 'nour@mail.com',    'Lighting'),
('hassan',  '01199887766', 'hassan@mail.com',  'Furniture');
--==============================================================================
--table suplier
insert into Suppliers (Supplier_Name, Phone, Email, Supplier_Address)
values
('Nile Furniture Co',     '01011112222', 'info@nilefurniture.com',   '10 el nasr street, cairo'),
('Delta Wood Supplies',   '01122223333', 'sales@deltawood.com',      '25 el gomhoria street, mansoura'),
('Alex Lighting House',   '01233334444', 'contact@alexlighting.com', '7 el corniche street, alexandria'),
('Giza Home Interiors',   '01544445555', 'hello@gizahome.com',       '18 el haram street, giza'),
('Madinty Decor',         '01055556666', 'support@madintydecor.com', '3 central avenue, madinty'),
('Tanta Metal Works',     '01166667777', 'orders@tantametal.com',    '12 el horreya street, tanta'),
('Maadi Garden Supplies', '01277778888', 'garden@maadisupply.com',   '40 road 9, maadi')
--===========================================================================================
--table furnitue
insert into furniture (Furniture_Name, Category, Price, Quantity, SUPPLIER_ID)
values
('Oak Dining Table',      'Tables',    4500.00, 10, 1),
('Leather Sofa 3-Seater', 'Sofas',     8200.50,  5, 2),
('Modern Floor Lamp',     'Lighting',   950.00, 25, 2),
('Wooden Wardrobe',       'Storage',   6700.00,  8, 4),
('Velvet Armchair',       'Chairs',    2300.75, 15, 4),
('Steel Bookshelf',       'Storage',   1800.00, 12, 6),
('Garden Bench',          'Outdoor',   1250.00, 20, 7)

--===========================================================================================
--table project
insert into project (name_project, project_type, startdate, end_date, Budget, project_status, client_id)
values
('Villa Living Room Redesign', 'Interior Design', '2026-01-10', '2026-03-10', 150000.000, 'Completed',   1),
('Office Lighting Upgrade',   'Lighting',         '2026-02-01', '2026-04-15',  85000.500, 'In Progress', 2),
('Apartment Furnishing',      'Furniture',        '2026-03-05', '2026-06-01', 120000.000, 'In Progress', 3),
('Garden Landscape Design',   'Landscape',        '2026-04-01', '2026-07-20', 200000.750, 'Pending',     3),
('Hotel Lobby Renovation',    'Interior Design',  '2026-05-10', '2026-09-30', 500000.000, 'Pending',     5),
('Restaurant Decor',          'Interior Design',  '2026-06-01', '2026-08-15',  95000.250, 'Cancelled',   6),
('Showroom Lighting',         'Lighting',         '2026-07-01', '2026-10-01',  60000.000, 'Completed',   7)

--===========================================================================================
--table quotes

insert into quotes (quote_date, valid_until, quote_status, project_id)
values
('2025-12-20', '2026-01-05', 'Approved', 1),
('2026-01-15', '2026-02-01', 'Approved', 2),
('2026-02-20', '2026-03-05', 'Approved', 3),
('2026-03-15', '2026-04-01', 'Pending',  4),
('2026-04-25', '2026-05-10', 'Pending',  5),
('2026-05-15', '2026-06-01', 'Rejected', 6),
('2026-06-10', '2026-07-01', 'Approved', 7),
('2026-05-10', '2026-08-01', 'Rejected', 7);

--===========================================================================================
--project_designer
insert into project_designer (project_id, designer_id)
values
(1, 1),
(1, 5),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(7, 7);
--===========================================================================================
--project furniture
insert into project_furniture (project_id, furniture_id)
values
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(3, 5),
(4, 7),
(5, 6);
--============================================================================================
--2 update
update clients 
set  Phone='01005001126'
where Name='sara'
--=================================================
update Suppliers 
set  Supplier_Address='56 nasr street in madinty '
where  Supplier_Name='Madinty Decor'
--============================================================================================
--2 delete with where
delete from quotes 
where  quote_status='Rejected'
--=================================================
delete from Suppliers 
where  Supplier_Name='Madinty Decor'
--===========================================
-- 1) عمل نسخة من جدول quotes (بنفس البيانات، من غير constraints)
select * into quotes_copy from quotes;

-- 2) تأكدي إن النسخة فيها بيانات
select * from quotes_copy;

-- 3) truncate على النسخة
truncate table quotes_copy;

-- 4) تأكدي إنها فضيت
select * from quotes_copy;
/*--------------------------------------------------------*/
--part2
--3 allies
select name as[name of client],Phone as[phone of client]
from clients
--==========================================================
select quote_date as[qoute date],project_id as[state of project]
from quotes
where quote_status='Approved'
--===========================================================
select quote_date as[qoute date],project_id as[state of project]
from quotes
where quote_status='Approved'
--============================================================
--where
select  
Furniture_Name, Category,price
from furniture
where Quantity>5
order by price desc
--================================
select Furniture_Name as [furniture], Category, Price
from furniture
where Category in ('Storage','Lighting') and Price between 1000 and 7000
order by Price asc
--=====================================
select Name as [client name], Client_Address as [address]
from clients
where Name like 's%' or Client_Address like '%madinty%'
order by Name asc
--===========================================
select Budget,project_type,name_project
from project
where Budget <(select avg(Budget)from project)and Budget>1000
--===============================================
--part3 join
-- say  want to  gain project name  with client and designer
--join 3 tables
select name_project,project_type,project_status,Name as[ client name],Designers.DesignerName
from project
inner join clients
on project.client_id=clients.ID
inner join project_designer
on  project_designer.project_id=project.id
inner join Designers
on  Designers.id=project_designer.designer_id
--============================================
--say  want to give furniture name  with supplier
--inner join
select Furniture_Name,Supplier_Name
from furniture
inner join Suppliers
on furniture.SUPPLIER_ID=Suppliers.ID
--==========================================
--outer  left join
--say  want to give project  with quote  
select *  from project
select *  from quotes
select name_project,project_type,project.id as[pk],project_id as[fk],quote_status,quote_date
from project/*left*/
left outer join quotes/*right*/
on project.id=quotes.project_id
--==========================================
--outer  right join
--say  want to give  project price with client 
--name=>yousef doesnt have project so all data of its project with null
select project.Budget,project_type,clients.Name
from project
right outer join clients
on project.client_id=clients.ID
--==========================================
--full outer join
--say  want to give  furniture with supplier
--Alex Lighting House=>dont give me furniture so its null
select Furniture_Name,Supplier_Name
from furniture
full outer join Suppliers
on furniture.SUPPLIER_ID=Suppliers.ID
--==========================================
--part4
select  max(Budget) as [max budget in project] from project
select  avg(Budget) as [avg budget in project] from project
select  min(Budget) as [min budget in project] from project
select  sum(Budget) as [sum budget  in project] from project
--use having and group by and count
select count(*) as[no of states we have in projects of 1 of 3 state] ,quote_status
from quotes
group by quote_status 
having count(*) >0
order by [no of states we have in projects of 1 of 3 state] desc
--==========================================================
select count(Specialization)as[no of designers],'in' as [in],Specialization
from Designers
group by Specialization
having  count(Specialization)>1
order by  Specialization
--===============================================================
--part5 view
go
create view  no_of_desighners_in_specilzation
as
select count(Specialization)as[no of designers],'in' as [in],Specialization
from Designers
group by Specialization
having  count(Specialization)>1
go
--==========================
--use
select * from no_of_desighners_in_specilzation

--===========================
go
create view v1
as
select name_project,project_type,project_status,Name as[ client name],Designers.DesignerName
from project
inner join clients
on project.client_id=clients.ID
inner join project_designer
on  project_designer.project_id=project.id
inner join Designers
on  Designers.id=project_designer.designer_id
go
--=====================================
--=================use
select * from v1
--=============================
--finally drop one of them
drop view  v1
