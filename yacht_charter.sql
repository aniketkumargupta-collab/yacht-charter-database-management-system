CREATE DATABASE IF NOT EXISTS yacht_charter;

USE yacht_charter;

-- 1. Customers
CREATE TABLE IF NOT EXISTS Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Nationality VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Phone VARCHAR(25) NOT NULL,
    IDNumber VARCHAR(40) UNIQUE
);

-- 2. Ports
CREATE TABLE IF NOT EXISTS Port (
    PortID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(25),
    Email VARCHAR(100),
    DockingPlaces INT NOT NULL
);

-- 3. Yachts
CREATE TABLE IF NOT EXISTS Yacht (
    YachtID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50),
    Model VARCHAR(50),
    HomePortID INT NOT NULL,
    Berths INT NOT NULL,
    DailyHireCost DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (HomePortID) REFERENCES Port(PortID)
);

-- 4. Charters
-- YachtID can be NULL until a yacht is selected.
CREATE TABLE IF NOT EXISTS Charter (
    CharterID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    YachtID INT NULL,
    StartDate DATE NOT NULL,
    DurationDays INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (YachtID) REFERENCES Yacht(YachtID)
);

-- 5. Visits
CREATE TABLE IF NOT EXISTS Visit (
    VisitID INT PRIMARY KEY AUTO_INCREMENT,
    CharterID INT NOT NULL,
    PortID INT NOT NULL,
    ExpectedArrival DATE NOT NULL,
    durstion_of_Stay INT NOT NULL,
    FOREIGN KEY (CharterID) REFERENCES Charter(CharterID),
    FOREIGN KEY (PortID) REFERENCES Port(PortID)
);

-- 6. Yacht Unavailability
CREATE TABLE IF NOT EXISTS YachtUnavailability (
    UnavailabilityID INT PRIMARY KEY AUTO_INCREMENT,
    YachtID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Reason VARCHAR(100) DEFAULT 'Maintenance',
    FOREIGN KEY (YachtID) REFERENCES Yacht(YachtID)
);

-- 1. CUSTOMER (9 rows)
INSERT INTO Customer (CustomerID, Name, Nationality, Email, Phone, IDNumber) VALUES
(1, 'Jean Harlow', 'German', 'jeanh99@gmail.com', '5866419887654', 'D13-R20'),
(2, 'Marilyn Monroe', 'French', 'marilyn@hotmail.com', '88487618356732', 'D17-022'),
(3, 'Bette Davis', 'American', 'bette.davis@ulster.ac.uk', '41728003', 'D13-101'),
(4, 'Cary Grant', 'British', 'bigcary@yahoo.com', '44417654321', 'D13-203'),
(5, 'Humphrey Bogart', 'American', 'bogieh@gmail.com', '7782751839', 'D13-42'),
(6, 'William Holden', 'Irish', 'billyho66@yahoo.com', '38198322843', 'D13-306'),
(7, 'Katharine Hepburn', 'Irish', 'kath_hep29@hotmail.com', '447880708090', 'D14-38'),
(8, 'John Wayne', 'South African', 'john.wayne@ulster.ac.uk', '2890112233', 'D13-R93'),
(9, 'Ingrid Bergman', 'Swedish', 'IngridB@hotmail.com', '2890123456', 'D13-51');

-- 2. PORT (27 rows)
INSERT INTO Port (PortID, Name, Phone, Email, DockingPlaces) VALUES
(1, 'Genoa', '+3984774025', 'genoa667@genoaadmin.co.it', 160),
(2, 'Kusadasi', '+9045204295', 'Kusadasi_harbour@hotmail.co.tr', 96),
(3, 'Barcelona', '+34(0)8892436767', 'harbourmaster@barcelona_marina.com', 211),
(4, 'Marmaris', '+90(0)62228138', '', 69),
(5, 'Perpignan', '+3373600125', '', 88),
(6, 'Paphos', '+35788301000', 'paphosmariana@cyprusports.cy', 47),
(7, 'Monaco', '0037788356302', 'mariana@monacoport.mc', 104),
(8, 'Denia', '+90229453883', 'denia_port@denia_port.com', 31),
(9, 'St Tropez', '', 'master@sttropezmarina.fr', 239),
(10, 'Cartagena', '+34(0)62045005', '', 21),
(11, 'Palma', '+3494955320', '', 74),
(12, 'Marseiles', '+3330026016', 'marseiles_port@france_ports.fr', 92),
(13, 'Malaga', '+3430336117', 'harbour_master@malagaport.com', 198),
(14, 'Heraklion', '', 'herp@heraklioncity.co.gr', 85),
(15, 'Athens', '+3014936640', 'paays7@athensport.gr', 106),
(16, 'Valencia', '+3483884002', '', 74),
(17, 'Izmir', '009062602105', '', 93),
(18, 'Cagliari', '+3963660326', 'ettwu7@gmail.com', 40),
(19, 'Naples', '+3990583686', '', 132),
(20, 'Palermo', '+3922746104', 'ggaft4@visitpalermo.co.it', 57),
(21, 'Bodrum', '+9099264831', '', 89),
(22, 'Lisbon', '0035144700212', '', 79),
(23, 'Magaluf', '', 'maghar@maghar.com', 88),
(24, 'Cadiz', '+34(0)18128403', '', 90),
(25, 'Montpelier', '+33(0)51411947', '', 79),
(26, 'Cannes', '+3366295633', 'cannes.marina@yahoo.com', 148),
(27, 'Tangier', '+21245936724', 'tan778@tangierport.com', 63);

-- 3. YACHT (8 rows)
INSERT INTO Yacht (YachtID, Name, Type, Model, HomePortID, Berths, DailyHireCost) VALUES
(1, 'Serendipity', 'Monohull', 'Catalina 350', 1, 9, 2995.92),
(2, 'Second Wind', 'Catamaran', 'MacGregor 26X', 2, 8, 1063.45),
(3, 'Mad Hatter', 'Monohull', 'Jeanneau 42 DS', 3, 4, 869.45),
(4, 'Serenity', 'Powered', 'Ranger 28', 1, 11, 2294.00),
(5, 'Windsong', 'Catamaran', 'MacGregor 26X', 8, 7, 1352.90),
(6, 'Orion', 'Powered', 'Ranger 28', 4, 9, 2309.56),
(7, 'Wind Dancer', 'Monohull', 'Jeanneau 42 DS', 3, 4, 892.40),
(8, 'Escape', 'Monohull', 'Beneteau 373', 2, 10, 3016.34);

-- 4. CHARTER (20 rows)
INSERT INTO Charter (CharterID, CustomerID, YachtID, StartDate, DurationDays) VALUES
(1, 1, 1, '2018-06-17', 7),
(2, 2, 2, '2018-06-24', 36),
(3, 3, 3, '2018-06-25', 7),
(4, 4, 1, '2018-06-30', 18),
(5, 5, 4, '2018-07-02', 14),
(6, 5, 3, '2018-07-05', 21),
(7, 6, 5, '2018-07-06', 10),
(8, 1, 6, '2018-07-11', 14),
(9, 3, 7, '2018-07-12', 7),
(10, 1, 1, '2018-07-22', 10),
(11, 7, 4, '2018-07-23', 21),
(12, 6, 5, '2018-07-29', 35),
(13, 3, 6, '2018-07-30', 10),
(14, 8, 3, '2018-08-05', 14),
(15, 2, 7, '2018-08-10', 10),
(16, 4, 4, '2018-08-18', 7),
(17, 9, 7, '2018-08-23', 7),
(18, 9, 8, '2018-08-25', 14),
(19, 7, 7, '2018-09-06', 15),
(20, 4, 5, '2018-09-06', 21);

-- 5. VISIT (66 rows)
INSERT INTO Visit (VisitID, CharterID, PortID, ExpectedArrival, durstion_of_Stay) VALUES
(1, 1, 1, '2018-06-17', 0),
(2, 2, 2, '2018-06-24', 0),
(3, 3, 3, '2018-06-25', 0),
(4, 2, 4, '2018-06-27', 1),
(5, 3, 5, '2018-06-29', 1),
(6, 4, 1, '2018-06-30', 1),
(7, 5, 1, '2018-07-02', 1),
(8, 2, 6, '2018-07-04', 3),
(9, 4, 7, '2018-07-04', 2),
(10, 6, 3, '2018-07-05', 1),
(11, 7, 8, '2018-07-06', 0),
(12, 5, 9, '2018-07-07', 2),
(13, 7, 10, '2018-07-08', 1),
(14, 6, 11, '2018-07-09', 3),
(15, 4, 12, '2018-07-10', 1),
(16, 8, 4, '2018-07-11', 0),
(17, 7, 13, '2018-07-11', 3),
(18, 9, 3, '2018-07-12', 1),
(19, 2, 14, '2018-07-13', 1),
(20, 5, 7, '2018-07-13', 1),
(21, 4, 9, '2018-07-15', 1),
(22, 6, 10, '2018-07-16', 1),
(23, 8, 6, '2018-07-16', 2),
(24, 2, 15, '2018-07-19', 3),
(25, 8, 14, '2018-07-21', 1),
(26, 6, 16, '2018-07-22', 2),
(27, 10, 1, '2018-07-22', 1),
(28, 2, 17, '2018-07-23', 1),
(29, 11, 1, '2018-07-23', 0),
(30, 10, 18, '2018-07-26', 1),
(31, 11, 19, '2018-07-26', 1),
(32, 12, 8, '2018-07-29', 0),
(33, 13, 4, '2018-07-30', 0),
(34, 10, 19, '2018-07-30', 1),
(35, 11, 20, '2018-07-31', 1),
(36, 12, 13, '2018-08-02', 1),
(37, 13, 14, '2018-08-03', 1),
(38, 14, 3, '2018-08-05', 0),
(39, 11, 18, '2018-08-05', 2),
(40, 13, 21, '2018-08-06', 2),
(41, 12, 22, '2018-08-07', 4),
(42, 14, 10, '2018-08-10', 1),
(43, 11, 19, '2018-08-10', 1),
(44, 15, 3, '2018-08-10', 0),
(45, 15, 9, '2018-08-13', 1),
(46, 14, 23, '2018-08-15', 1),
(47, 12, 24, '2018-08-15', 1),
(48, 15, 25, '2018-08-17', 1),
(49, 16, 1, '2018-08-18', 0),
(50, 16, 26, '2018-08-22', 1),
(51, 12, 27, '2018-08-22', 2),
(52, 17, 3, '2018-08-23', 0),
(53, 18, 2, '2018-08-25', 0),
(54, 17, 25, '2018-08-27', 1),
(55, 12, 11, '2018-08-27', 1),
(56, 18, 15, '2018-08-29', 2),
(57, 18, 17, '2018-09-05', 1),
(58, 19, 3, '2018-09-06', 0),
(59, 20, 8, '2018-09-06', 1),
(60, 19, 23, '2018-09-08', 1),
(61, 19, 10, '2018-09-10', 2),
(62, 20, 3, '2018-09-12', 2),
(63, 19, 8, '2018-09-15', 1),
(64, 20, 25, '2018-09-17', 2),
(65, 19, 23, '2018-09-18', 1),
(66, 20, 23, '2018-09-23', 1);
 

 business scenarios  
 A) add data 
INSERT INTO Customer
(CustomerID, Name, Nationality, Email, Phone, IDNumber)
VALUES
(10, 'John Smith', 'British',
 'john@example.com', '07123456789', NULL);

INSERT INTO Charter
(CharterID, CustomerID, YachtID, StartDate, DurationDays)
VALUES
(21, 10, NULL, '2027-06-10', 7);


SELECT *
FROM Customer
WHERE CustomerID = 10;

SELECT *
FROM Charter
WHERE CharterID = 21;


B) calculate total yacht stays by port
-SELECT Port.Name AS PortName, SUM(Visit.duration_of_stay) AS TotalStayDays
FROM Visit
JOIN Port ON Visit.PortID = Port.PortID
JOIN Charter ON Visit.CharterID = Charter.CharterID
JOIN Yacht ON Charter.YachtID = Yacht.YachtID
WHERE Visit.ExpectedArrival BETWEEN '2018-06-01' AND '2018-09-30'
GROUP BY Port.Name;

C) find yacht visiting their homeport 
SELECT
    Yacht.Name AS YachtName,
    Port.Name AS HomePort,
    Visit.ExpectedArrival AS ArrivalDate,
    Visit.Duration_OF_Stay AS StayDays
FROM Yacht
JOIN Port ON Yacht.HomePortID = Port.PortID
JOIN Charter ON Yacht.YachtID = Charter.YachtID
JOIN Visit ON Charter.CharterID = Visit.CharterID
WHERE Visit.PortID = Yacht.HomePortID AND Visit.ExpectedArrival
BETWEEN '2018-06-01' AND '2018-09-30';

D) list the ports visited by customer
SELECT
    Customer.Name AS CustomerName,
    Port.Name AS PortName,
    Visit.ExpectedArrival AS ArrivalDate,
    Visit.Duration_OF_Stay AS StayDays
FROM Customer
JOIN Charter ON Customer.CustomerID = Charter.CustomerID
JOIN Visit ON Charter.CharterID = Visit.CharterID
JOIN Port ON Visit.PortID = Port.PortID
WHERE Customer.CustomerID = 1
ORDER BY Visit.ExpectedArrival;

E) show temporary yacht unavailability 
INSERT INTO YachtUnavailability
(UnavailabilityID, YachtID, StartDate, EndDate, Reason)
VALUES
(001, 1,'2018-10-01', '2018-10-10', 'Maintenance');

SELECT
    Yacht.YachtID,
    Yacht.Name AS YachtName,
    YachtUnavailability.StartDate,
    YachtUnavailability.EndDate,
    YachtUnavailability.Reason
FROM Yacht
JOIN YachtUnavailability
    ON Yacht.YachtID = YachtUnavailability.YachtID;