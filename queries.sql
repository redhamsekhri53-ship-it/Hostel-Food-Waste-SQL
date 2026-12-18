-- Phase 2
CREATE DATABASE IF NOT EXISTS hostel_food_waste_final;
USE hostel_food_waste_final;
CREATE TABLE Hostel (
    Hostel_ID INT PRIMARY KEY,
    Hostel_Name VARCHAR(100) NOT NULL,
    Block_Name VARCHAR(50),
    Location VARCHAR(100),
    Capacity INT CHECK (Capacity > 0),
    Warden_Name VARCHAR(100),
    Contact_Number VARCHAR(15),
    Hostel_Status VARCHAR(20)
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Room_Number VARCHAR(10),
    Hostel_ID INT NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Student_Status VARCHAR(20),
    FOREIGN KEY (Hostel_ID) REFERENCES Hostel(Hostel_ID)
);

CREATE TABLE Student_Phone (
    Student_ID INT,
    Phone_Number VARCHAR(15),
    PRIMARY KEY (Student_ID, Phone_Number),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
    ON DELETE CASCADE
);

CREATE TABLE Mess (
    Mess_ID INT PRIMARY KEY,
    Mess_Name VARCHAR(100) NOT NULL,
    Hostel_ID INT NOT NULL,
    Manager_Name VARCHAR(100),
    Contact_Number VARCHAR(15),
    Opening_Time TIME,
    Closing_Time TIME,
    Mess_Status VARCHAR(20),
    FOREIGN KEY (Hostel_ID) REFERENCES Hostel(Hostel_ID)
);

CREATE TABLE Meal_Session (
    Meal_ID INT PRIMARY KEY,
    Mess_ID INT NOT NULL,
    Meal_Date DATE NOT NULL,
    Meal_Type VARCHAR(20) NOT NULL
    CHECK (Meal_Type IN ('BREAKFAST','LUNCH','SNACK','DINNER')),
    Planned_Servings INT CHECK (Planned_Servings >= 0),
    Actual_Servings INT CHECK (Actual_Servings >= 0),
    Start_Time TIME,
    End_Time TIME,
    Meal_Status VARCHAR(20),
    FOREIGN KEY (Mess_ID) REFERENCES Mess(Mess_ID)
);

CREATE TABLE Menu (
    Menu_ID INT PRIMARY KEY,
    Meal_ID INT NOT NULL UNIQUE,
    Menu_Date DATE NOT NULL,
    Meal_Type VARCHAR(20),
    Remarks VARCHAR(255),
    Menu_Status VARCHAR(20),
    FOREIGN KEY (Meal_ID) REFERENCES Meal_Session(Meal_ID)
);

CREATE TABLE Food_Item (
    Food_ID INT PRIMARY KEY,
    Food_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Unit VARCHAR(20) NOT NULL,
    Standard_Portion DECIMAL(10,2) CHECK (Standard_Portion > 0),
    Shelf_Life_Days INT CHECK (Shelf_Life_Days >= 0),
    Food_Status VARCHAR(20)
);

CREATE TABLE Menu_Food_Item (
    Menu_ID INT,
    Food_ID INT,
    Planned_Portion DECIMAL(10,2) NOT NULL CHECK (Planned_Portion > 0),
    Serving_Order INT,
    Menu_Remark VARCHAR(255),
    PRIMARY KEY (Menu_ID, Food_ID),
    FOREIGN KEY (Menu_ID) REFERENCES Menu(Menu_ID) ON DELETE CASCADE,
    FOREIGN KEY (Food_ID) REFERENCES Food_Item(Food_ID)
);

CREATE TABLE Preparation (
    Preparation_ID INT PRIMARY KEY,
    Meal_ID INT NOT NULL,
    Food_ID INT NOT NULL,
    Quantity_Prepared DECIMAL(10,2) NOT NULL CHECK (Quantity_Prepared > 0),
    Preparation_Time DATETIME NOT NULL,
    Prepared_By VARCHAR(100),
    Batch_Number VARCHAR(20),
    FOREIGN KEY (Meal_ID) REFERENCES Meal_Session(Meal_ID),
    FOREIGN KEY (Food_ID) REFERENCES Food_Item(Food_ID)
);

CREATE TABLE Consumption (
    Consumption_ID INT PRIMARY KEY,
    Meal_ID INT NOT NULL,
    Food_ID INT NOT NULL,
    Quantity_Consumed DECIMAL(10,2) NOT NULL CHECK (Quantity_Consumed >= 0),
    Servings INT CHECK (Servings >= 0),
    Consumption_Recorded_At DATETIME NOT NULL,
    Consumption_Recorded_By VARCHAR(100),
    FOREIGN KEY (Meal_ID) REFERENCES Meal_Session(Meal_ID),
    FOREIGN KEY (Food_ID) REFERENCES Food_Item(Food_ID)
);

CREATE TABLE Waste_Record (
    Waste_ID INT PRIMARY KEY,
    Meal_ID INT NOT NULL,
    Food_ID INT NOT NULL,
    Waste_Type VARCHAR(50) NOT NULL
    CHECK (Waste_Type IN ('PREPARATION_WASTE','SERVING_WASTE','PLATE_WASTE')),
    Quantity_Wasted DECIMAL(10,2) NOT NULL CHECK (Quantity_Wasted > 0),
    Waste_Reason VARCHAR(255),
    Waste_Recorded_At DATETIME NOT NULL,
    Waste_Status VARCHAR(25),
    FOREIGN KEY (Meal_ID) REFERENCES Meal_Session(Meal_ID),
    FOREIGN KEY (Food_ID) REFERENCES Food_Item(Food_ID)
);

CREATE TABLE Waste_Collection (
    Waste_ID INT,
    Collection_No INT,
    Collection_Date DATETIME NOT NULL,
    Quantity_Collected DECIMAL(10,2) NOT NULL CHECK (Quantity_Collected > 0),
    Collected_By VARCHAR(100),
    Collection_Status VARCHAR(25) NOT NULL,
    PRIMARY KEY (Waste_ID, Collection_No),
    FOREIGN KEY (Waste_ID) REFERENCES Waste_Record(Waste_ID)
    ON DELETE CASCADE
);

CREATE TABLE Waste_Segregation (
    Segregation_ID INT PRIMARY KEY,
    Waste_ID INT NOT NULL,
    Collection_No INT NOT NULL,
    Waste_Category VARCHAR(50) NOT NULL,
    Quantity_Segregated DECIMAL(10,2) NOT NULL CHECK (Quantity_Segregated > 0),
    Segregated_At DATETIME NOT NULL,
    Segregated_By VARCHAR(100),
    Segregation_Status VARCHAR(25),
    FOREIGN KEY (Waste_ID, Collection_No)
    REFERENCES Waste_Collection(Waste_ID, Collection_No)
);

CREATE TABLE Disposal_Record (
    Disposal_ID INT PRIMARY KEY,
    Segregation_ID INT NOT NULL UNIQUE,
    Disposal_Method VARCHAR(100) NOT NULL,
    Disposal_Date DATETIME NOT NULL,
    Quantity_Disposed DECIMAL(10,2) NOT NULL CHECK (Quantity_Disposed > 0),
    Handled_By VARCHAR(100),
    Disposal_Status VARCHAR(25),
    FOREIGN KEY (Segregation_ID) REFERENCES Waste_Segregation(Segregation_ID)
);

SHOW TABLES;


-- Phase 3

INSERT INTO Hostel VALUES
(1,'Boys Hostel','A','Punjab',200,'Warden A','0000000000','Active');

INSERT INTO Student VALUES
(101,'Sample','Student','A101',1,'student@example.invalid','Active');

INSERT INTO Student_Phone VALUES
(101,'0000000001'),
(101,'0000000002');

INSERT INTO Mess VALUES
(10,'Hostel Mess',1,'Manager A','0000000003','07:00:00','22:00:00','Active');

INSERT INTO Meal_Session VALUES
(1001,10,'2026-10-10','BREAKFAST',100,80,'08:00:00','11:00:00','Completed');

INSERT INTO Menu VALUES
(3001,1001,'2026-10-10','BREAKFAST','Regular Menu','Active');

INSERT INTO Food_Item VALUES
(2001,'Vegetable Pulao','Main Course','kg',0.25,1,'Active');

INSERT INTO Menu_Food_Item VALUES
(3001,2001,0.25,1,'Fresh Food');

INSERT INTO Preparation VALUES
(4001,1001,2001,25,'2026-10-10 07:30:00','Mess Staff','B01');

INSERT INTO Consumption VALUES
(5001,1001,2001,20,80,'2026-10-10 11:00:00','Mess Staff');

INSERT INTO Waste_Record VALUES
(6001,1001,2001,'SERVING_WASTE',5,'Extra food left after serving',
'2026-10-10 11:30:00','Recorded');

INSERT INTO Waste_Collection VALUES
(6001,1,'2026-10-10 12:00:00',5,'Waste Staff','Completed');

INSERT INTO Waste_Segregation VALUES
(7001,6001,1,'Organic',5,'2026-10-10 12:15:00','Waste Staff','Completed');

INSERT INTO Disposal_Record VALUES
(8001,7001,'Composting','2026-10-10 16:00:00',5,'Compost Unit','Completed');

SELECT * FROM Hostel;
SELECT * FROM Student;
SELECT * FROM Student_Phone;
SELECT * FROM Mess;
SELECT * FROM Meal_Session;
SELECT * FROM Menu;
SELECT * FROM Food_Item;
SELECT * FROM Menu_Food_Item;
SELECT * FROM Preparation;
SELECT * FROM Consumption;
SELECT * FROM Waste_Record;
SELECT * FROM Waste_Collection;
SELECT * FROM Waste_Segregation;
SELECT * FROM Disposal_Record;

SHOW TABLES;

DESCRIBE Waste_Collection;

SHOW CREATE TABLE Waste_Segregation;

SELECT w.Waste_ID, m.Meal_Date, f.Food_Name,
       w.Quantity_Wasted, c.Quantity_Collected,
       s.Waste_Category, d.Disposal_Method
FROM Waste_Record w
JOIN Meal_Session m ON w.Meal_ID = m.Meal_ID
JOIN Food_Item f ON w.Food_ID = f.Food_ID
LEFT JOIN Waste_Collection c ON w.Waste_ID = c.Waste_ID
LEFT JOIN Waste_Segregation s ON c.Waste_ID = s.Waste_ID
AND c.Collection_No = s.Collection_No
LEFT JOIN Disposal_Record d ON s.Segregation_ID = d.Segregation_ID;

SELECT p.Preparation_ID, f.Food_Name, p.Quantity_Prepared,
       IFNULL(SUM(c.Quantity_Consumed),0) AS Quantity_Consumed,
       p.Quantity_Prepared - IFNULL(SUM(c.Quantity_Consumed),0)
       AS Unconsumed_Quantity
FROM Preparation p
JOIN Food_Item f ON p.Food_ID = f.Food_ID
LEFT JOIN Consumption c ON p.Meal_ID = c.Meal_ID
AND p.Food_ID = c.Food_ID
GROUP BY p.Preparation_ID, f.Food_Name, p.Quantity_Prepared;


-- Phase 4

DELIMITER $$

CREATE PROCEDURE cursor_waste_report()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE id INT;
    DECLARE food VARCHAR(100);
    DECLARE qty DECIMAL(10,2);
    DECLARE wtype VARCHAR(50);
    DECLARE dt DATETIME;

    DECLARE cur CURSOR FOR
    SELECT w.Waste_ID, f.Food_Name, w.Quantity_Wasted,
           w.Waste_Type, w.Waste_Recorded_At
    FROM Waste_Record w
    JOIN Food_Item f ON w.Food_ID = f.Food_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    SELECT 'Database Error' AS Message;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO id, food, qty, wtype, dt;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT id AS Waste_ID, food AS Food_Name,
               qty AS Quantity_Wasted, wtype AS Waste_Type,
               dt AS Recorded_At;
    END LOOP;

    CLOSE cur;
END$$


CREATE PROCEDURE cursor_food_balance_report()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE id INT;
    DECLARE food VARCHAR(100);
    DECLARE prepared DECIMAL(10,2);
    DECLARE consumed DECIMAL(10,2);

    DECLARE cur CURSOR FOR
    SELECT p.Preparation_ID, f.Food_Name, p.Quantity_Prepared,
           IFNULL(SUM(c.Quantity_Consumed),0)
    FROM Preparation p
    JOIN Food_Item f ON p.Food_ID = f.Food_ID
    LEFT JOIN Consumption c ON p.Meal_ID = c.Meal_ID
    AND p.Food_ID = c.Food_ID
    GROUP BY p.Preparation_ID, f.Food_Name, p.Quantity_Prepared;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    SELECT 'Database Error' AS Message;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO id, food, prepared, consumed;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT id AS Preparation_ID, food AS Food_Name,
               prepared AS Quantity_Prepared,
               consumed AS Quantity_Consumed,
               prepared - consumed AS Unconsumed;
    END LOOP;

    CLOSE cur;
END$$


CREATE PROCEDURE sp_meal_food_summary(
    IN mid INT,
    OUT prepared DECIMAL(10,2),
    OUT consumed DECIMAL(10,2),
    OUT remaining DECIMAL(10,2),
    OUT msg VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET prepared = NULL, consumed = NULL, remaining = NULL;
        SET msg = 'Database Error';
    END;

    IF NOT EXISTS (SELECT 1 FROM Meal_Session WHERE Meal_ID = mid) THEN
        SET prepared = 0, consumed = 0, remaining = 0;
        SET msg = 'Meal not found';
    ELSE
        SELECT IFNULL(SUM(Quantity_Prepared),0) INTO prepared
        FROM Preparation WHERE Meal_ID = mid;

        SELECT IFNULL(SUM(Quantity_Consumed),0) INTO consumed
        FROM Consumption WHERE Meal_ID = mid;

        SET remaining = prepared - consumed;
        SET msg = 'Success';
    END IF;
END$$


CREATE PROCEDURE sp_daily_waste_summary(
    IN dt DATE,
    OUT records INT,
    OUT wasted DECIMAL(10,2),
    OUT collected DECIMAL(10,2),
    OUT remaining DECIMAL(10,2),
    OUT msg VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET records = NULL, wasted = NULL;
        SET collected = NULL, remaining = NULL;
        SET msg = 'Database Error';
    END;

    IF dt IS NULL THEN
        SET records = 0, wasted = 0, collected = 0, remaining = 0;
        SET msg = 'Invalid Date';
    ELSE
        SELECT COUNT(*), IFNULL(SUM(Quantity_Wasted),0)
        INTO records, wasted
        FROM Waste_Record
        WHERE DATE(Waste_Recorded_At) = dt;

        SELECT IFNULL(SUM(c.Quantity_Collected),0) INTO collected
        FROM Waste_Collection c
        JOIN Waste_Record w ON c.Waste_ID = w.Waste_ID
        WHERE DATE(w.Waste_Recorded_At) = dt;

        SET remaining = wasted - collected;
        SET msg = 'Success';
    END IF;
END$$


CREATE FUNCTION fn_waste_percentage(
    wasted DECIMAL(10,2),
    prepared DECIMAL(10,2)
)
RETURNS DECIMAL(7,2)
DETERMINISTIC
NO SQL
BEGIN
    IF wasted IS NULL OR prepared IS NULL
       OR wasted < 0 OR prepared <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Quantity';
    END IF;

    RETURN wasted * 100 / prepared;
END$$


CREATE FUNCTION fn_collection_balance(wid INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE wasted DECIMAL(10,2);
    DECLARE collected DECIMAL(10,2);

    SELECT MAX(Quantity_Wasted) INTO wasted
    FROM Waste_Record WHERE Waste_ID = wid;

    IF wasted IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Waste ID';
    END IF;

    SELECT IFNULL(SUM(Quantity_Collected),0) INTO collected
    FROM Waste_Collection WHERE Waste_ID = wid;

    RETURN wasted - collected;
END$$


CREATE TRIGGER trg_validate_waste_before_insert
BEFORE INSERT ON Waste_Record
FOR EACH ROW
BEGIN
    IF NEW.Quantity_Wasted IS NULL OR NEW.Quantity_Wasted <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity wasted must be greater than zero';
    END IF;
END$$


CREATE TRIGGER trg_update_waste_status_after_collection
AFTER INSERT ON Waste_Collection
FOR EACH ROW
BEGIN
    DECLARE wasted DECIMAL(10,2);
    DECLARE collected DECIMAL(10,2);

    SELECT Quantity_Wasted INTO wasted
    FROM Waste_Record WHERE Waste_ID = NEW.Waste_ID;

    SELECT IFNULL(SUM(Quantity_Collected),0) INTO collected
    FROM Waste_Collection WHERE Waste_ID = NEW.Waste_ID;

    IF NEW.Quantity_Collected IS NULL OR NEW.Quantity_Collected <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Collection Quantity';

    ELSEIF collected > wasted THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Collection exceeds waste';

    ELSEIF collected = wasted THEN
        UPDATE Waste_Record SET Waste_Status = 'Collected'
        WHERE Waste_ID = NEW.Waste_ID;

    ELSE
        UPDATE Waste_Record SET Waste_Status = 'Partially Collected'
        WHERE Waste_ID = NEW.Waste_ID;
    END IF;
END$$

DELIMITER ;

CALL cursor_waste_report();

CALL cursor_food_balance_report();

CALL sp_meal_food_summary(1001,@p,@c,@r,@msg);

SELECT @p AS Prepared, @c AS Consumed,
       @r AS Remaining, @msg AS Message;

CALL sp_daily_waste_summary('2026-10-10',@n,@w,@c,@r,@msg);

SELECT @n AS Total_Records, @w AS Total_Wasted,
       @c AS Total_Collected, @r AS Remaining,
       @msg AS Message;

SELECT fn_waste_percentage(5,25) AS Waste_Percentage;

SELECT fn_collection_balance(6001) AS Uncollected_Quantity;

INSERT INTO Waste_Record VALUES
(6999,1001,2001,'SERVING_WASTE',2,'Test Record',NOW(),'Recorded');

SELECT * FROM Waste_Record WHERE Waste_ID = 6999;

INSERT INTO Waste_Collection VALUES
(6999,1,NOW(),1,'Waste Staff','Completed');

SELECT Waste_ID, Quantity_Wasted, Waste_Status
FROM Waste_Record WHERE Waste_ID = 6999;

INSERT INTO Waste_Collection VALUES
(6999,2,NOW(),1,'Waste Staff','Completed');

SELECT Waste_ID, Quantity_Wasted, Waste_Status
FROM Waste_Record WHERE Waste_ID = 6999;

SHOW TABLES;

SHOW PROCEDURE STATUS WHERE Db = 'hostel_food_waste_phase3';

SHOW FUNCTION STATUS WHERE Db = 'hostel_food_waste_phase3';

SHOW TRIGGERS FROM hostel_food_waste_phase3;
USE hostel_food_waste_final;
SHOW TABLES;