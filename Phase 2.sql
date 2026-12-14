USE FurnitureProjectDATABASE;
GO

INSERT INTO clients (Name, Phone, Email, Client_Address)
VALUES ('Sondos Sobhy', '01229115093', 'Sondos@gmail.com', '8 street xx ');

INSERT INTO clients (Name, Phone, Email, Client_Address)
VALUES ('Mai', '01278701898', 'ss123@gmail.com', '9 street Hel/wan');

INSERT INTO clients (Name, Phone, Email, Client_Address)
VALUES ('Salwa', '01278851898', 'ss1298783@gmail.com', '9 street Wraqq');

INSERT INTO clients (Name, Phone, Email, Client_Address)
VALUES
    ('Sara',   '01249789452',  'Sara@gmail.com',    '4 street El_Nile'),
    ('Maria',  '011457895546', 'Maria11@gmail.com', '11 street El_Nasr'),
    ('Mary',   '015794575147', 'Mary888@gmail.com', '16 street Ramdan'),
    ('Yousef', '01099887766',  'Yousef@gmail.com',  '20 street Maadi');

--Delete from clients

UPDATE clients SET Name = 'Sondos' WHERE ID = 17;
UPDATE clients SET Client_Address = '18 street Gize' WHERE Phone = '01278851898';
UPDATE clients SET Name = 'Soha' WHERE Phone = '01278701898';

DELETE FROM clients WHERE Name = 'Sondos';
DELETE FROM clients WHERE Client_Address = '9 street Helwan';
--delete from clients ;delete all table

--truncate table clients--Error:has forengen key

--Alias
SELECT cl.Name, cl.Email, cl.Phone FROM clients AS cl;

--or
SELECT * FROM clients WHERE Name LIKE 's%' OR Name LIKE '%y';

--like
SELECT * FROM clients WHERE Phone LIKE '015%';

--Order by desc
SELECT * FROM clients ORDER BY Name DESC;

--Order by asc
SELECT * FROM clients ORDER BY Phone ASC;

--Count
SELECT COUNT(*) FROM clients;

--Group by
SELECT ID, COUNT(*) AS NumberOfClients FROM clients GROUP BY ID;

SELECT * FROM clients;
GO

--View
CREATE VIEW dbo.NameAndPhoneClients AS
SELECT Name, Phone FROM clients;
GO

SELECT * FROM dbo.NameAndPhoneClients;
GO


IF OBJECT_ID('dbo.Designers', 'U') IS NULL
BEGIN
    CREATE TABLE Designers (
        ID             INT IDENTITY(1,1),
        DesignerName   NVARCHAR(50) NOT NULL,
        phone          NVARCHAR(20),
        Email          NVARCHAR(50),
        Specialization NVARCHAR(50),
        CONSTRAINT UQ_Designer_Email          UNIQUE (Email),
        CONSTRAINT PK_designer                PRIMARY KEY (ID),
        CONSTRAINT UQ_Designer_Phone          UNIQUE (phone),
        CONSTRAINT CK_Designer_Specialization CHECK (Specialization IN ('Interior Design', 'Lighting', 'Furniture', 'Landscape'))
    );
END
GO

INSERT INTO Designers (DesignerName, phone, Email, Specialization)
VALUES
    ('Ahmed Hassan',  '01234578881', 'Ahmedhassan@gmail.com',  'Interior Design'),
    ('Ali Sobhy',     '01198754670', 'Alisobhy@gmail.com',     'Lighting'),
    ('Omar Ashraf',   '01090885764', 'Omarashraf@gmail.com',   'Interior Design'),
    ('Ezzat Yasser',  '01239295676', 'Ezzatyasser@gmail.com',  'Furniture'),
    ('Magdy Hany',    '01551789071', 'Magdyhany@gmail.com',    'Landscape'),
    ('Temp Designer', '01551789999', 'tempdesigner@gmail.com', 'Lighting');

UPDATE Designers
SET phone = '01214569783', Specialization = 'Furniture'
WHERE Email = 'Omarashraf@gmail.com';

UPDATE Designers
SET phone = '01122546475'
WHERE DesignerName = 'Ezzat Yasser';

SELECT ID, DesignerName, Specialization, Email
FROM Designers
ORDER BY DesignerName ASC;

SELECT ID, DesignerName, phone, Specialization
FROM Designers
ORDER BY ID DESC;

SELECT COUNT(*) AS TotalDesigners
FROM Designers;

SELECT Specialization, COUNT(*) AS DesignersCount
FROM Designers
GROUP BY Specialization
ORDER BY DesignersCount DESC;

SELECT Specialization, COUNT(*) AS DesignersCount
FROM Designers
GROUP BY Specialization
HAVING COUNT(*) > 1
ORDER BY DesignersCount DESC;

DELETE FROM Designers
WHERE DesignerName = 'Temp Designer';

DELETE FROM Designers
WHERE DesignerName = 'Temp Designer' AND phone = '01551789999';
GO


--Data Updating

INSERT INTO Suppliers (Supplier_Name, Phone, Email, Supplier_Address)
VALUES
    ('Nile Wood Works',     '01112345678', 'sales@nilewood.eg',     'Nasr City, Cairo'),
    ('Delta Furniture Co',  '01212345678', 'contact@deltafurn.eg',  'Tanta, Gharbia'),
    ('Alex Foam & Fabric',  '01312345678', 'info@alexfoam.eg',      'Smouha, Alexandria'),
    ('Giza Metal Craft',    '01012345678', 'sales@gizametal.eg',    'Dokki, Giza'),
    ('Temp Test Supplier',  '01099990000', 'temp@testsupplier.eg',  'Helwan, Cairo'),
    ('Temp Test Supplier2', '01098990000', 'temp@testsupplier2.eg', 'Imbaba, Giza');

INSERT INTO Suppliers (Supplier_Name, Phone, Email, Supplier_Address)
VALUES
    ('Sinai Timber', '01512345678', 'orders@sinaitimber.eg', 'Maadi, Cairo');

UPDATE Suppliers
SET Phone = '01220144058',
    Supplier_Address = 'New Cairo, Cairo'
WHERE Supplier_Name = 'Nile Wood Works';

UPDATE Suppliers
SET Email = 'orders@deltaco.com',
    Phone = '01111512321'
WHERE Supplier_Name = 'Delta Furniture Co';

DELETE FROM Suppliers
WHERE Supplier_Name = 'Temp Test Supplier';

DELETE FROM Suppliers
WHERE Phone = '01098990000';

--Selecting

SELECT
    s.ID               AS [Suppliers ID],
    s.Supplier_Name    AS [Supplier Name],
    s.Phone            AS [Supplier Phone],
    s.Supplier_Address AS [Supplier Address]
FROM Suppliers AS s
WHERE s.Supplier_Address LIKE '%Cairo%'
   OR s.Supplier_Address LIKE '%Giza%'
ORDER BY s.Supplier_Name ASC;
GO


--Furniture

INSERT INTO furniture
VALUES ('Mahogny Wooden Table','Dining_Room',2999.00,50,1),
('Mahogny wood Chair','General',850.00 , 200 , 1 ),
('Birch wood Bed Frame King Size','Bedroom',25000.00,30,2),
('Birch wood Desk Drawer','Bedroom',2500.00,90,2),
('Dark wood sofa','Living_Room',8999.99,40,3),
('Dark wood Bookshelve', 'storage/shelving', 4592.00, 52, 3)
GO
SELECT * FROM furniture;

------------------

SELECT f.Furniture_Name FurName, f.Price as furPrice, f.SUPPLIER_ID AS supID
FROM furniture as f
WHERE f.Category IN ('Bedroom') AND f.Quantity >= 30
ORDER BY furPrice ASC
GO
SELECT f.Furniture_Name, f.Price
FROM furniture as f
WHERE f.Price > (SELECT AVG(Price) FROM furniture)
ORDER BY Price DESC
GO 
SELECT f.Furniture_Name, f.Category
FROM furniture as f
WHERE f.Quantity BETWEEN 50 AND 200 AND f.Furniture_Name LIKE ('%Mahogny%')
GO
---------------------------

SELECT * FROM furniture;
SELECT f.Furniture_Name, f.Price, S.Supplier_Name
FROM furniture AS f
INNER JOIN Suppliers as S ON
f.SUPPLIER_ID = S.ID
GO
SELECT f.Furniture_Name, f.Category, PF.project_id
FROM furniture AS f
LEFT JOIN project_furniture AS PF ON
f.ID = PF.furniture_id
GO
SELECT f.Furniture_Name, f.Quantity, S.Supplier_Name
FROM furniture AS f
RIGHT JOIN Suppliers as S ON
f.SUPPLIER_ID = S.ID
GO
SELECT f.Furniture_Name, f.Category, f.Price, PF.furniture_id, p.project_status
FROM furniture AS f
FULL OUTER JOIN project_furniture AS PF ON
f.ID = PF.furniture_id 
FULL OUTER JOIN project AS p ON
PF.project_id = p.id
GO
--------------------
SELECT 
    Category,
    COUNT(*)      AS TotalItems,
    SUM(Quantity) AS TotalStock,
    AVG(Price)    AS AvgPrice,
    MAX(Price)    AS HighestPrice,
    MIN(Price)    AS LowestPrice
FROM furniture
GROUP BY Category
HAVING AVG(Price) > 1000;
-----------------------------
GO
CREATE VIEW vw_expensiveFurn AS
SELECT Furniture_Name, Price
FROM furniture
WHERE Price > 10000
GO
CREATE VIEW vw_SupsNFurns AS
SELECT Furniture_Name, Price
FROM furniture
LEFT JOIN Suppliers AS s ON
furniture.SUPPLIER_ID = s.ID
GO
SELECT * FROM vw_SupsNFurns
WHERE Price > 1000
GO
SELECT * FROM vw_expensiveFurn;
DROP VIEW vw_expensiveFurn
GO


INSERT INTO project (name_project, project_type, startdate, end_date, Budget, project_status, client_id)
VALUES
    ('Villa Living Room Redesign', 'Interior Design', '2026-01-10', '2026-03-10', 150000.000, 'Completed',   1),
    ('Office Lighting Upgrade',    'Lighting',        '2026-02-01', '2026-04-15',  85000.500, 'In Progress', 2),
    ('Apartment Furnishing',       'Furniture',       '2026-03-05', '2026-06-01', 120000.000, 'In Progress', 3),
    ('Garden Landscape Design',    'Landscape',       '2026-04-01', '2026-07-20', 200000.750, 'Pending',     3),
    ('Hotel Lobby Renovation',     'Interior Design', '2026-05-10', '2026-09-30', 500000.000, 'Pending',     5),
    ('Restaurant Decor',           'Interior Design', '2026-06-01', '2026-08-15',  95000.250, 'Cancelled',   6),
    ('Showroom Lighting',          'Lighting',        '2026-07-01', '2026-10-01',  60000.000, 'Completed',   7);
GO


--Insert
INSERT INTO quotes (quote_date, valid_until, quote_status, project_ID)
VALUES
    ('2026-11-01', '2026-11-20', 'Approved', 1),
    ('2026-11-05', '2026-11-25', 'Pending',  2),
    ('2026-11-10', '2026-12-01', 'Pending',  3),
    ('2026-11-15', '2026-12-05', 'Approved', 4),
    ('2026-11-18', '2026-12-10', 'Rejected', 5),
    ('2026-11-20', '2026-12-15', 'Rejected', 2);

INSERT INTO quotes (quote_date, valid_until, quote_status, project_ID)
VALUES
    ('2026-11-20', '2026-11-30', 'Approved', 5);

--Update
UPDATE quotes
SET quote_status = 'Approved'
WHERE project_id = 2 AND quote_status = 'Pending';

DELETE FROM quotes
WHERE id = 6 AND quote_status = 'Rejected';

SELECT * INTO quotes_backup FROM quotes;
TRUNCATE TABLE quotes_backup;
DROP TABLE quotes_backup;

--Select
SELECT
    q.id           AS [Quote ID],
    q.project_id   AS [Project ID],
    q.quote_date   AS [Issued On],
    q.valid_until  AS [Expires On],
    q.quote_status AS [Status]
FROM quotes AS q
WHERE q.quote_date BETWEEN '2026-11-01' AND '2026-11-30'
  AND q.quote_status IN ('Approved', 'Pending')
ORDER BY q.valid_until DESC;

SELECT
    q.id           AS [Quote ID],
    q.quote_status AS [Status],
    q.quote_date   AS [Issued On]
FROM quotes AS q
WHERE q.quote_status <> 'Rejected'
ORDER BY q.quote_date ASC;

SELECT
    p.id           AS [Project ID],
    p.name_project AS [Project Name],
    p.Budget
FROM project AS p
WHERE p.id IN (
    SELECT q.project_id
    FROM quotes AS q
    WHERE q.quote_status = 'Approved'
)
ORDER BY p.Budget DESC;

--Joins

SELECT
    c.Name         AS [Client Name],
    p.name_project AS [Project Name],
    q.id           AS [Quote ID],
    q.quote_status AS [Quote Status],
    q.valid_until  AS [Valid Until]
FROM clients AS c
INNER JOIN project AS p ON p.client_id = c.ID
INNER JOIN quotes  AS q ON q.project_id = p.id
ORDER BY q.valid_until ASC;

SELECT
    q.id           AS [Quote ID],
    q.quote_status AS [Status],
    p.name_project AS [Project Name]
FROM quotes AS q
RIGHT JOIN project AS p ON p.id = q.project_id
ORDER BY p.id ASC;

--Grouping

SELECT
    q.quote_status AS [Quote Status],
    COUNT(*)       AS [Total Quotes]
FROM quotes AS q
GROUP BY q.quote_status
HAVING COUNT(*) > 1
ORDER BY [Total Quotes] DESC;
GO

--View

CREATE VIEW ActiveQuotes AS
SELECT
    id           AS QuoteID,
    project_id   AS ProjectID,
    quote_date   AS QuoteDate,
    valid_until  AS ValidUntil,
    quote_status AS QuoteStatus
FROM quotes
WHERE quote_status <> 'Rejected';
GO

SELECT * FROM ActiveQuotes ORDER BY ValidUntil ASC;

DROP VIEW ActiveQuotes;
GO


/* multi row insert*/
INSERT INTO project_furniture (project_id, furniture_id, Quantity_used)
VALUES (1,1,3), (1,2,1), (2,5,2), (2,4,3), (3,1,2), (4,3,1), (5,2,4);

INSERT INTO project_designer (project_id, designer_id)
VALUES (1,1), (1,4), (2,3), (2,2), (3,2), (4,3), (5,5);

/*UPDATE*/
UPDATE project_furniture
SET furniture_id = 4, Quantity_Used = 2 WHERE project_id = 3 AND furniture_id = 1;
UPDATE project_furniture
SET furniture_id = 1, Quantity_Used = 3 WHERE project_id = 5 AND furniture_id = 2;

UPDATE project_designer
SET designer_id = 1 WHERE project_id = 3 AND designer_id = 2;
UPDATE project_designer
SET designer_id = 4 WHERE project_id = 4 AND designer_id = 3;

/*DELETE*/
DELETE FROM project_furniture WHERE project_id = 2 AND furniture_id = 4;
DELETE FROM project_furniture WHERE project_id = 1 AND furniture_id = 2;

DELETE FROM project_designer WHERE project_id = 2 AND designer_id = 2;
DELETE FROM project_designer WHERE project_id = 5 AND designer_id = 5;

/*TRUNCATE*/
SELECT * INTO project_designer_copy FROM project_designer;
TRUNCATE TABLE project_designer_copy;
DROP TABLE project_designer_copy;
GO
/*
SELECT * FROM project_furniture;
SELECT * FROM project_designer;
GO
*/

/*WHERE (AND + BETWEEN) & ORDER BY ASC*/
SELECT project_id, furniture_id, Quantity_Used
FROM project_furniture
WHERE project_id BETWEEN 1 AND 4
  AND Quantity_Used > 1
ORDER BY project_id ASC;

/*INNER JOIN & ALIASES*/
SELECT p.name_project, f.Furniture_Name, pf.Quantity_Used
FROM project_furniture AS pf
INNER JOIN project   AS p ON pf.project_id = p.id
INNER JOIN furniture AS f ON pf.furniture_id = f.ID;

/*FULL OUTER JOIN*/
SELECT DesignerName, project_id
FROM Designers
FULL OUTER JOIN project_designer ON Designers.ID = project_designer.designer_id;
GO

/*COUNT,SUM,AVG,MAX,MIN+GROUP BY*/
SELECT
    project_id,
    COUNT(*)                  AS Items_Count,
    SUM(Quantity_Used)        AS Total_Quantity,
    SUM(Quantity_Used * Price) AS Total_Price,
    AVG(Price)                AS Avg_Price,
    MAX(Price)                AS Max_Price,
    MIN(Price)                AS Min_Price
FROM project_furniture
INNER JOIN furniture ON furniture_id = ID
GROUP BY project_id;

/*ROUP BY + HAVING*/
SELECT project_id, COUNT(designer_id) AS Designers_Count
FROM project_designer
GROUP BY project_id
HAVING COUNT(designer_id) > 1;
GO


--Joins

SELECT
    s.Supplier_Name  AS [Supplier Name],
    f.Furniture_Name AS [Furniture Item],
    f.Price
FROM Suppliers AS s
RIGHT JOIN furniture AS f ON f.SUPPLIER_ID = s.ID
ORDER BY s.Supplier_Name ASC;

SELECT
    s.Supplier_Name  AS [Supplier Name],
    f.Furniture_Name AS [Furniture Item],
    f.Category
FROM Suppliers AS s
FULL OUTER JOIN furniture AS f ON f.SUPPLIER_ID = s.ID
ORDER BY s.Supplier_Name ASC;

--aggregate functions

SELECT
    s.Supplier_Name AS [Supplier Name],
    COUNT(f.ID)     AS [Item Count],
    SUM(f.Quantity) AS [Total Stock],
    AVG(f.Price)    AS [Average Price],
    MAX(f.Price)    AS [Highest Price],
    MIN(f.Price)    AS [Lowest Price]
FROM Suppliers AS s
INNER JOIN furniture AS f ON f.SUPPLIER_ID = s.ID
GROUP BY s.Supplier_Name
HAVING COUNT(f.ID) >= 1
ORDER BY [Average Price] DESC;
GO

-- View (should use it in an empty query but oh well)

CREATE VIEW SupplierInventorySummery AS
SELECT
    s.ID                       AS SupplierID,
    s.Supplier_Name            AS SupplierName,
    COUNT(f.ID)                AS TotalItems,
    ISNULL(SUM(f.Quantity), 0) AS TotalUnitsInStock,
    ISNULL(AVG(f.Price), 0)    AS AvgItemPrice
FROM Suppliers AS s
LEFT JOIN furniture AS f ON f.SUPPLIER_ID = s.ID
GROUP BY s.ID, s.Supplier_Name;
GO

--To access the View:
SELECT * FROM SupplierInventorySummery ORDER BY TotalUnitsInStock DESC;
GO


--===========================================================================================
--part3 join
-- say  want to  gain project name  with client and designer
--join 3 tables
SELECT
    name_project,
    project_type,
    project_status,
    Name AS [ client name],
    Designers.DesignerName
FROM project
INNER JOIN clients          ON project.client_id = clients.ID
INNER JOIN project_designer ON project_designer.project_id = project.id
INNER JOIN Designers        ON Designers.ID = project_designer.designer_id;
--============================================
--say  want to give furniture name  with supplier
--inner join
SELECT Furniture_Name, Supplier_Name
FROM furniture
INNER JOIN Suppliers ON furniture.SUPPLIER_ID = Suppliers.ID;
--==========================================
--outer  left join
--say  want to give project  with quote
SELECT * FROM project;
SELECT * FROM quotes;
SELECT
    name_project,
    project_type,
    project.id AS [pk],
    project_id AS [fk],
    quote_status,
    quote_date
FROM project /*left*/
LEFT OUTER JOIN quotes /*right*/ ON project.id = quotes.project_id;
--==========================================
--outer  right join
--say  want to give  project price with client
--name=>yousef doesnt have project so all data of its project with null
SELECT project.Budget, project_type, clients.Name
FROM project
RIGHT OUTER JOIN clients ON project.client_id = clients.ID;
--==========================================
--full outer join
--say  want to give  furniture with supplier
--Alex Lighting House=>dont give me furniture so its null
SELECT Furniture_Name, Supplier_Name
FROM furniture
FULL OUTER JOIN Suppliers ON furniture.SUPPLIER_ID = Suppliers.ID;
--==========================================
--part4
SELECT MAX(Budget) AS [max budget in project] FROM project;
SELECT AVG(Budget) AS [avg budget in project] FROM project;
SELECT MIN(Budget) AS [min budget in project] FROM project;
SELECT SUM(Budget) AS [sum budget  in project] FROM project;
--use having and group by and count
SELECT
    COUNT(*) AS [no of states we have in projects of 1 of 3 state],
    quote_status
FROM quotes
GROUP BY quote_status
HAVING COUNT(*) > 0
ORDER BY [no of states we have in projects of 1 of 3 state] DESC;
GO
