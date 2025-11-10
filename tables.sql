-- Drop tables if they exist
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE VOLUNTEER CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE DONOR CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE BIKE CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE DONATION CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

-- Create tables
CREATE TABLE VOLUNTEER (
    VOL_ID     VARCHAR2(10) PRIMARY KEY,
    VOL_FNAME  VARCHAR2(50) NOT NULL,
    VOL_SNAME  VARCHAR2(50) NOT NULL,
    CONTACT    VARCHAR2(20),
    ADDRESS    VARCHAR2(100),
    EMAIL      VARCHAR2(100)
);

CREATE TABLE DONOR (
    DONOR_ID     VARCHAR2(10) PRIMARY KEY,
    DONOR_FNAME  VARCHAR2(50) NOT NULL,
    DONOR_LNAME  VARCHAR2(50) NOT NULL,
    CONTACT_NO   VARCHAR2(20),
    EMAIL        VARCHAR2(100)
);

CREATE TABLE BIKE (
    BIKE_ID      VARCHAR2(10) PRIMARY KEY,
    DESCRIPTION  VARCHAR2(50) NOT NULL,
    BIKE_TYPE    VARCHAR2(50) NOT NULL,
    MANUFACTURER VARCHAR2(50) NOT NULL
);

CREATE TABLE DONATION (
    DONATION_ID   NUMBER PRIMARY KEY,
    DONOR_ID      VARCHAR2(10) NOT NULL,
    BIKE_ID       VARCHAR2(10) NOT NULL,
    VALUE         NUMBER NOT NULL,
    VOLUNTEER_ID  VARCHAR2(10) NOT NULL,
    DONATION_DATE DATE NOT NULL,
    CONSTRAINT FK_DONATION_DONOR FOREIGN KEY (DONOR_ID) REFERENCES DONOR(DONOR_ID),
    CONSTRAINT FK_DONATION_BIKE FOREIGN KEY (BIKE_ID) REFERENCES BIKE(BIKE_ID),
    CONSTRAINT FK_DONATION_VOLUNTEER FOREIGN KEY (VOLUNTEER_ID) REFERENCES VOLUNTEER(VOL_ID)
);

-- Insert the provided values
INSERT INTO VOLUNTEER (VOL_ID, VOL_FNAME, VOL_SNAME, CONTACT, ADDRESS, EMAIL) VALUES
    ('vol101', 'Kenny', 'Temba', '0677277521', '10 Sands Road', 'kennyt@bikerus.com'),
    ('vol102', 'Mamelodi', 'Marks', '0737377522', '20 Langes Street', 'mamelodim@bikerus.com'),
    ('vol103', 'Ada', 'Andrews', '0817117523', '31 Williams Street','adanyaan@bikerus.com'),
    ('vol104', 'Evans', 'Tambala', '0697215244', '1 Free Road', 'evanst@bikerus.com'),
    ('vol105', 'Xolani', 'Samson', '0727122255', '12 Main Road', 'xolanis@bikerus.com');

INSERT INTO DONOR (DONOR_ID, DONOR_FNAME, DONOR_LNAME, CONTACT_NO, EMAIL) VALUES
    ('DID11', 'Jeff', 'Wanya', '0827172250', 'wanyajeff@ymail.com'),
    ('DID12', 'Sthembeni', 'Pisho', '0837865670', 'sthepisho@ymail.com'),
    ('DID13', 'James', 'Temba', '0878978650', 'jimmy@ymail.com'),
    ('DID14', 'Luramo', 'Misi', '0826575650', 'luramom@ymail.com'),
    ('DID15', 'Abraham', 'Xolani', '0797656430', 'axolani@ymail.com'),
    ('DID16', 'Rumi', 'Jones', '0668899221', 'rjones@true.com'),
    ('DID17', 'Xolani', 'Redo', '0614553389', 'xredo@ymail.com'),
    ('DID18', 'Tenny', 'Stars', '0824228870', 'tenstars@true.com'),
    ('DID19', 'Tiny', 'Rambo', '0715554333', 'trambo@ymail.com'),
    ('DID20', 'Yannick', 'Leons', '0615554323', 'yleons@true.com');

INSERT INTO BIKE (BIKE_ID, DESCRIPTION, BIKE_TYPE, MANUFACTURER) VALUES
    ('B001', 'BMX AX1', 'Road Bike', 'BMX'),
    ('B002', 'Giant Domain 1', 'Road Bike', 'Giant'),
    ('B003', 'Ascent 26ln', 'Mountain Bike', 'Raleigh'),
    ('B004', 'Canyon 6X', 'Kids Bike', 'Canyon'),
    ('B005', 'Marvel', 'Gravel Road Bike', 'BMX'),
    ('B006', 'Mountain 21 Speed', 'Mountain Bike', 'BMX'),
    ('B007', 'Canyon Roadster', 'Road Bike', 'Canyon'),
    ('B008', 'Legion 101', 'Hybrid Bike', 'BMX'),
    ('B009', 'Madonna 9', 'Road Bike', 'Trek'),
    ('B010', 'Comp 2022', 'Mountain Bike', 'Trek'),
    ('B011', 'BMX AX15', 'Road Bike', 'BMX');

INSERT INTO DONATION (DONATION_ID, DONOR_ID, BIKE_ID, VALUE, VOLUNTEER_ID, DONATION_DATE) VALUES
    (1, 'DID11', 'B001', 1500, 'vol101', TO_DATE('1-May-23', 'DD-Mon-YY')),
    (2, 'DID12', 'B002', 2500, 'vol101', TO_DATE('3-May-23', 'DD-Mon-YY')),
    (3, 'DID13', 'B003', 1000, 'vol103', TO_DATE('3-May-23', 'DD-Mon-YY')),
    (4, 'DID14', 'B004', 1750, 'vol105', TO_DATE('5-May-23', 'DD-Mon-YY')),
    (5, 'DID15', 'B006', 2000, 'vol101', TO_DATE('7-May-23', 'DD-Mon-YY')),
    (6, 'DID16', 'B007', 1800, 'vol105', TO_DATE('9-May-23', 'DD-Mon-YY')),
    (7, 'DID17', 'B008', 1500, 'vol101', TO_DATE('15-May-23', 'DD-Mon-YY')),
    (8, 'DID18', 'B009', 1500, 'vol103', TO_DATE('19-May-23', 'DD-Mon-YY')),
    (9, 'DID12', 'B010', 2500, 'vol103', TO_DATE('25-May-23', 'DD-Mon-YY')),
    (10, 'DID20', 'B005', 3500, 'vol105', TO_DATE('5-May-23', 'DD-Mon-YY')),
    (11, 'DID19', 'B011', 2500, 'vol103', TO_DATE('30-May-23', 'DD-Mon-YY'));
