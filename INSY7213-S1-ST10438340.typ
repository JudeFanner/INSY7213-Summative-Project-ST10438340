#import "@preview/wordometer:0.1.5": word-count, total-words

#set page(
  paper: "a4",
  numbering: "1",
)
#set par(justify: true)
#set text(
  font: "Atkinson Hyperlegible Next",
  size: 11pt,
)
#show raw: set text(font: "Comic Code")

#show raw.where(block: false): box.with(
  fill: luma(240),
  inset: (x: 3pt, y: 0pt),
  outset: (y: 3pt),
  radius: 2pt,
)

#show raw.where(block: true): block.with(
  fill: luma(240),
  inset: 10pt,
  radius: 4pt,
)

#show: word-count.with(exclude: (heading, <no-wc>))
#let sub_name = "INSY7213"
#let assignment = "Summative Project"
#let auth_name = "Jude Fanner"
#let st_num = "ST10438340"

#align(center, text(30pt, font: "Cal Sans")[
  #sub_name \
  #assignment
]) <no-wc>

#grid(
  columns: (1fr, 1fr),
  align(center)[
    #auth_name
  ],
  align(center)[
    #st_num
  ]
) <no-wc>

#set align(left)
#show link: underline

#outline(
  title: "Table of Contents",
  depth: 2,
) <no-wc>

#pagebreak()
#set page(header: [
  #set text(size: 9pt, weight: 300)
  #sub_name | #assignment
  #h(1fr)
  ST10438340
])

#[
= Q1 - Creating Tables & Inserting Data

This is the SQL code to create the tables:
```sql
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
```
#pagebreak()

This is the SQL code to insert the data into the tables:
#show raw: set text(size: 8pt)
```sql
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
```
#pagebreak()

This is the screenshot of the tables being successfully created and data inserted:
#figure(
  image("images/create.png"),
  caption: "Tables being successfully created and data inserted"
)

#pagebreak()

= Q2 - Basic Query

This is the SQL code to query for bikes valued at more than R 1500:
#show raw: set text(size: 11pt)
```sql
SELECT 
    d.DONOR_ID,
    b.BIKE_TYPE,
    b.DESCRIPTION,
    d.VALUE
FROM 
    DONATION d
INNER JOIN 
    BIKE b ON d.BIKE_ID = b.BIKE_ID
WHERE 
    d.VALUE > 1500
ORDER BY 
    d.VALUE DESC;
```

This is the screenshot of the query results:
#figure(
  image("images/query_1.png"),
  caption: "Query results"
)

#pagebreak()

= Q3 - Calculations in PL/SQL

This is the PL/SQL block to calculate VAT and total price for road bikes:
#show raw: set text(size: 7.5pt)
```sql
DECLARE
    -- VAT rate const
    VAT_RATE CONSTANT NUMBER := 0.15;
    
    -- result variables
    v_description VARCHAR2(50);
    v_manufacturer VARCHAR2(50);
    v_bike_type VARCHAR2(50);
    v_value NUMBER;
    v_vat NUMBER;
    v_total NUMBER;
    
    -- formatted values
    v_value_formatted VARCHAR2(50);
    v_vat_formatted VARCHAR2(50);
    v_total_formatted VARCHAR2(50);

    v_increment NUMBER := 1;
    
    -- road bike cursor
    CURSOR c_road_bikes IS
        SELECT 
            b.DESCRIPTION,
            b.MANUFACTURER,
            b.BIKE_TYPE,
            d.VALUE
        FROM 
            DONATION d
        INNER JOIN 
            BIKE b ON d.BIKE_ID = b.BIKE_ID
        WHERE 
            b.BIKE_TYPE = 'Road Bike'
        ORDER BY 
            b.DESCRIPTION;
    
BEGIN
    -- open the cursor
    OPEN c_road_bikes;
    
    LOOP
        FETCH c_road_bikes INTO v_description, v_manufacturer, v_bike_type, v_value;
        EXIT WHEN c_road_bikes%NOTFOUND;
        
        -- calculate VAT
        v_vat := v_value * VAT_RATE;
        v_total := v_value + v_vat;
        
        -- format values
        v_value_formatted := TO_CHAR(v_value, 'FM999G999D00', 'NLS_NUMERIC_CHARACTERS=''. ''');
        v_vat_formatted := TO_CHAR(v_vat, 'FM999G999D00', 'NLS_NUMERIC_CHARACTERS=''. ''');
        v_total_formatted := TO_CHAR(v_total, 'FM999G999D00', 'NLS_NUMERIC_CHARACTERS=''. ''');
        
        -- output results
        DBMS_OUTPUT.PUT_LINE('BIKE ' || v_increment || ':');
        DBMS_OUTPUT.PUT_LINE(RPAD('BIKE DESCRIPTION: ', 20) || v_description);
        DBMS_OUTPUT.PUT_LINE(RPAD('BIKE MANUFACTURER: ', 20) || v_manufacturer);
        DBMS_OUTPUT.PUT_LINE(RPAD('BIKE TYPE: ', 20) || v_bike_type);
        DBMS_OUTPUT.PUT_LINE(RPAD('VALUE: ', 20) || 'R' || v_value_formatted);
        DBMS_OUTPUT.PUT_LINE(RPAD('VAT: ', 20) || 'R' || v_vat_formatted);
        DBMS_OUTPUT.PUT_LINE(RPAD('TOTAL AMNT: ', 20) || 'R' || v_total_formatted);
        DBMS_OUTPUT.PUT_LINE('');

        v_increment := v_increment + 1;
    END LOOP;
    
    CLOSE c_road_bikes;
END;
/
```
#pagebreak()

I used TO_CHAR to format the numbers with the 'FM999G999D00' format model which does the following:
- FM: Fill Mode: suppresses leading/trailing zeros and blanks
- 999: Digit placeholders (thousands)
- G: Group separator (thousands separator)
- D: Decimal separator
- 00: Two decimal places (always shown)

I also used RPAD() to keep the output aligned as it is in the provided example.

This is the screenshot of the PL/SQL block output:
#figure(
  image("images/vat.png", width: 65%),
  caption: "VAT and total price for road bikes"
)

#pagebreak()

= Q4 - Creating a View

This is the SQL code to create the view:
#show raw: set text(size: 7.5pt)
```sql
CREATE VIEW vwBikeRUs AS
SELECT 
    d.DONOR_FNAME || ' ' || d.DONOR_LNAME AS DONOR_NAME,
    d.CONTACT_NO AS DONOR_CONTACT,
    b.BIKE_TYPE,
    don.DONATION_DATE
FROM 
    DONATION don
INNER JOIN 
    DONOR d ON don.DONOR_ID = d.DONOR_ID
INNER JOIN 
    BIKE b ON don.BIKE_ID = b.BIKE_ID
WHERE 
    don.VOLUNTEER_ID = 'vol105'
ORDER BY 
    don.DONATION_DATE;

/*
JUSTIFICATION FOR USING VIEWS IN DATABASE SYSTEMS

views provide significant benefits to database users and organizations. The following justification explains why views are essential database objects, particularly for the BikeRUs outlet:

BENEFIT 1: SIMPLER QUERIES
views combine multiple complex queries into a simple table that can be queried in a simple manner like any other table. Instead of needing to write complex JOIN statements with multiple tables, a user can just query the view, which is easier to understand for non technical people.

BENEFIT 2: DATA SECURITY
views can be a layer of security that restricts access to sensitive data, providing only the information that is needed for a specific purpose. Admins can grant SELECT permissions on views to provide granular accss to users with lower priveleged access, while still allowing them to perform their necessary tasks.
*/
```

This is the screenshot of the view being successfully created:
#figure(
  image("images/view.png", width: 65%),
)

#pagebreak()

Some examples of queries that can be run on the view:
```sql
SELECT * FROM vwBikeRUs;
```
#figure(
  image("images/vq1.png", width: 65%),
)

```sql
SELECT *
FROM vwBikeRUs
WHERE BIKE_TYPE = 'Road Bike';
```
#figure(
  image("images/vq2.png", width: 65%),
)

#pagebreak()

= Q5 - Creating a Procedure
This is the SQL code to create and run the prodecure to 
#show raw: set text(size: 6.5pt)
```sql
-- spDonorDetails procedure
-- purpose: display donor and volunteer details + donation date for a specific bike ID
-- input parameter: p_bike_id - Bike ID to search

CREATE OR REPLACE PROCEDURE spDonorDetails(p_bike_id IN VARCHAR2) AS
    -- variable declarations
    v_donor_name VARCHAR2(100);
    v_donor_contact VARCHAR2(20);
    v_volunteer_fname VARCHAR2(50);
    v_donation_date DATE;
    v_bike_description VARCHAR2(50);
    v_donation_date_formatted VARCHAR2(20);
    
BEGIN
    -- select statement to retrieve required information
    SELECT 
        d.DONOR_FNAME || ' ' || d.DONOR_LNAME AS DONOR_NAME,
        d.CONTACT_NO AS DONOR_CONTACT,
        v.VOL_FNAME AS VOLUNTEER_FNAME,
        don.DONATION_DATE AS DONATION_DATE,
        b.DESCRIPTION AS BIKE_DESCRIPTION
    INTO 
        v_donor_name,
        v_donor_contact,
        v_volunteer_fname,
        v_donation_date,
        v_bike_description
    FROM 
        DONATION don
    INNER JOIN 
        DONOR d ON don.DONOR_ID = d.DONOR_ID
    INNER JOIN 
        BIKE b ON don.BIKE_ID = b.BIKE_ID
    INNER JOIN 
        VOLUNTEER v ON don.VOLUNTEER_ID = v.VOL_ID
    WHERE 
        don.BIKE_ID = p_bike_id;
    
    -- format donation date
    v_donation_date_formatted := TO_CHAR(v_donation_date, 'DD/MON/YY');
    
    -- display results
    DBMS_OUTPUT.PUT_LINE('ATTENTION: ' || v_donor_name || 
                     ' (' || v_donor_contact || ')' || 
                     ' assisted by: ' || v_volunteer_fname || 
                     ' donated the ' || v_bike_description || 
                     ' on the ' || v_donation_date_formatted);
    
EXCEPTION WHEN NO_DATA_FOUND THEN
    -- handle exception when no data found for given bike ID
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: No donation record found for Bike ID: ' || p_bike_id);
        -- handle any other exceptions
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: An unexpected error occurred: ' || SQLERRM);
        DBMS_OUTPUT.PUT_LINE('SQLCODE: ' || SQLCODE);
END;
/

-- enable dbms_output
SET SERVEROUTPUT ON;

BEGIN
    -- call procedure with bike ID 'B004'
    spDonorDetails('B004');
EXCEPTION
    -- exception handling
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Failed to execute procedure spDonorDetails');
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/
```
#pagebreak()

This is the screenshot of the procedure being successfully executed:

#figure(
  image("images/p1.png", width: 100%),
)

#pagebreak()

= Q6 - Volunteer Performance Report Function

This is a PL/SQL function to calculate volunteer performance:

#show raw: set text(size: 4.5pt)
```sql
-- VOLUNTEER PERFORMANCE REPORT FUNCTION
--
-- calculates and displays volunteer performance metrics based on donations processed
--
-- this function helps BikeRUs management evaluate volunteer contributions and recognize top 
-- performers for their fundraising efforts
-- 
-- input: p_volunteer_id - volunteer ID to calculate performance for
-- 
-- return: performance rating (VARCHAR2) - 'Excellent', 'Good', 'Average', or 'Needs Improvement'
-- based on total donations processed and total value handled

CREATE OR REPLACE FUNCTION fnVolunteerPerformance(p_volunteer_id IN VARCHAR2)
RETURN VARCHAR2
IS
    -- constants for formatting - it got annoying to adjust these values so i made them constants
    c_label_width CONSTANT NUMBER := 28;
    c_separator_length CONSTANT NUMBER := 40;
    c_separator_char CONSTANT VARCHAR2(1) := '-';
    c_subseparator_char CONSTANT VARCHAR2(1) := ' ';
    
    -- variable declarations for performance metrics
    v_volunteer_name VARCHAR2(100);
    v_total_donations NUMBER := 0;
    v_total_value NUMBER := 0;
    v_avg_donation_value NUMBER := 0;
    v_performance_rating VARCHAR2(20);
    
    -- formatted values
    v_total_value_formatted VARCHAR2(50);
    v_avg_donation_value_formatted VARCHAR2(50);
    
BEGIN
    -- retrieve volunteer name and calculate performance metrics
    -- this query collects all the donations for the specified volunteer ID
    SELECT 
        v.VOL_FNAME || ' ' || v.VOL_SNAME AS VOLUNTEER_NAME,
        COUNT(d.DONATION_ID) AS TOTAL_DONATIONS,
        NVL(SUM(d.VALUE), 0) AS TOTAL_VALUE,
        NVL(AVG(d.VALUE), 0) AS AVG_VALUE
    INTO 
        v_volunteer_name,
        v_total_donations,
        v_total_value,
        v_avg_donation_value
    FROM 
        VOLUNTEER v
    LEFT JOIN 
        DONATION d ON v.VOL_ID = d.VOLUNTEER_ID
    WHERE 
        v.VOL_ID = p_volunteer_id
    GROUP BY 
        v.VOL_ID, v.VOL_FNAME, v.VOL_SNAME;
    
    -- calculate performance rating
    -- rating system considers both number of donations and total value
    IF v_total_donations >= 3 AND v_total_value >= 5000 THEN
        v_performance_rating := 'Excellent';
    ELSIF v_total_donations >= 2 AND v_total_value >= 3000 THEN
        v_performance_rating := 'Good';
    ELSIF v_total_donations >= 1 AND v_total_value >= 1500 THEN
        v_performance_rating := 'Growing';
    ELSE
        v_performance_rating := 'New Contributor';
    END IF;
    
    -- format values
    v_total_value_formatted := TO_CHAR(v_total_value, 'FM999G999D00', 'NLS_NUMERIC_CHARACTERS=''. ''');
    v_avg_donation_value_formatted := TO_CHAR(v_avg_donation_value, 'FM999G999D00', 'NLS_NUMERIC_CHARACTERS=''. ''');
    
    -- display performance report
    DBMS_OUTPUT.PUT_LINE(RPAD(c_separator_char, c_separator_length, c_separator_char));
    DBMS_OUTPUT.PUT_LINE('VOLUNTEER PERFORMANCE REPORT');
    DBMS_OUTPUT.PUT_LINE(RPAD(c_separator_char, c_separator_length, c_separator_char));
    DBMS_OUTPUT.PUT_LINE(RPAD('VOLUNTEER ID:', c_label_width) || p_volunteer_id);
    DBMS_OUTPUT.PUT_LINE(RPAD('VOLUNTEER NAME:', c_label_width) || v_volunteer_name);
    DBMS_OUTPUT.PUT_LINE(RPAD(c_separator_char, c_separator_length, c_separator_char));
    DBMS_OUTPUT.PUT_LINE('PERFORMANCE METRICS:');
    DBMS_OUTPUT.PUT_LINE(RPAD('Total Donations Processed:', c_label_width) || v_total_donations);
    DBMS_OUTPUT.PUT_LINE(RPAD('Total Value Handled:', c_label_width) || 'R' || v_total_value_formatted);
    DBMS_OUTPUT.PUT_LINE(RPAD('Average Donation Value:', c_label_width) || 'R' || v_avg_donation_value_formatted);
    DBMS_OUTPUT.PUT_LINE(RPAD(c_separator_char, c_separator_length, c_separator_char));
    DBMS_OUTPUT.PUT_LINE(RPAD('PERFORMANCE RATING:', c_label_width) || v_performance_rating);
    DBMS_OUTPUT.PUT_LINE(RPAD(c_separator_char, c_separator_length, c_separator_char));
    
    -- return the performance rating
    RETURN v_performance_rating;
    
EXCEPTION
    -- handle case when volunteer ID does not exist
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Volunteer ID "' || p_volunteer_id || '" not found in the database');
        DBMS_OUTPUT.PUT_LINE('Please verify the volunteer ID and try again');
        RETURN 'ERROR: Volunteer Not Found';
    -- handle any other unexpected exceptions
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: An unexpected error occurred while calculating volunteer performance');
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
        DBMS_OUTPUT.PUT_LINE('SQLCODE: ' || SQLCODE);
        RETURN 'ERROR: Calculation Failed';
END;
/

```
#set text(color.luma(120), size: 8pt)
Apologies for the small font size -- it was hard to fit this all on one page.
#set text(color.luma(0), size: 11pt)


#pagebreak()

#show raw: set text(size: 6pt)
```sql
-- test case 1: volunteer with multiple donations
DECLARE
    v_result VARCHAR2(20);
BEGIN
    v_result := fnVolunteerPerformance('vol101');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Failed to execute function fnVolunteerPerformance for vol101');
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/

```

#figure(
  image("images/fn1.png", width: 45%),
)

```sql
-- test case 2: volunteer with no donations
DECLARE
    v_result VARCHAR2(20);
BEGIN
    v_result := fnVolunteerPerformance('vol102');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Failed to execute function fnVolunteerPerformance for vol102');
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/
```

#figure(
  image("images/fn2.png", width: 50%),
)

#pagebreak()

```sql
-- test case 3: volunteer with high-value donations
DECLARE
    v_result VARCHAR2(20);
BEGIN
    v_result := fnVolunteerPerformance('vol105');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Failed to execute function fnVolunteerPerformance for vol105');
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/
```

#figure(
  image("images/fn3.png", width: 50%),
)

```sql
-- test case 4: invalid volunteer ID
DECLARE
    v_result VARCHAR2(20);
BEGIN
    v_result := fnVolunteerPerformance('vol999');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Failed to execute function fnVolunteerPerformance for vol999');
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/
```

#figure(
  image("images/fn4.png"),
)

#pagebreak()

= Q7 - Bike Rating Report

This is the PL/SQL code to generate a bike rating report:

```sql
-- BIKE RATING REPORT
-- purpose: display bike information with star rating based on donation value
-- rating system: 0-1500: *, 1500-3000: **, >3000: ***
DECLARE
    -- cursor to retrieve bike information and total donation values
    CURSOR bike_cursor IS
        SELECT
            B.BIKE_ID,
            B.BIKE_TYPE,
            B.MANUFACTURER,
            SUM(DON.VALUE) AS BIKE_VALUE
        FROM
            BIKE B
        INNER JOIN
            DONATION DON ON B.BIKE_ID = DON.BIKE_ID
        GROUP BY
            B.BIKE_ID, B.BIKE_TYPE, B.MANUFACTURER
        ORDER BY
            B.BIKE_ID;
    
    -- variable to store cursor record
    v_bike_record bike_cursor%ROWTYPE;
    -- variable to store the status rating
    v_status VARCHAR2(10);
BEGIN
    -- open the cursor
    OPEN bike_cursor;
    
    -- loop through all bike records
    LOOP
        FETCH bike_cursor INTO v_bike_record;
        EXIT WHEN bike_cursor%NOTFOUND;
        
        -- determine status using IF statement based on bike value
        IF v_bike_record.BIKE_VALUE > 3000 THEN
            v_status := '* * *';
        ELSIF v_bike_record.BIKE_VALUE > 1500 THEN
            v_status := '* *';
        ELSE
            v_status := '*';
        END IF;
        
        -- display the bike information in the required format
        DBMS_OUTPUT.PUT_LINE(RPAD('BIKE ID:', 19) || v_bike_record.BIKE_ID);
        DBMS_OUTPUT.PUT_LINE(RPAD('BIKE TYPE:', 19) || v_bike_record.BIKE_TYPE);
        DBMS_OUTPUT.PUT_LINE(RPAD('BIKE MANUFACTURER:', 19) || v_bike_record.MANUFACTURER);
        DBMS_OUTPUT.PUT_LINE(RPAD('BIKE VALUE:', 19) || 'R' || v_bike_record.BIKE_VALUE);
        DBMS_OUTPUT.PUT_LINE(RPAD('STATUS:', 19) || v_status);
        DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
        
    END LOOP;
    
    -- close the cursor
    CLOSE bike_cursor;
    
EXCEPTION
    -- handle any exceptions that may occur
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: An error occurred while generating the bike rating report');
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
        -- close the cursor even if there is an error
        IF bike_cursor%ISOPEN THEN
            CLOSE bike_cursor;
        END IF;
END;
/
```
#pagebreak()

#show raw: set text(size: 10pt)
I used additional output alignment formatting using `RPAD()` that was not shown in the example to keep the results aligned and consistent with my other work.

This is the screenshot of the PL/SQL block output:
#figure(
  image("images/bike_rating.png", width: 60%),
)
There were additional bikes outputted, but my display is not tall enough to fit them all in the screenshot. Hopefully this is enough to show that the code is functioning correctly.

#pagebreak()

= Q8 - CASE statements
To use a `CASE` statement instead of an IF statement in the bike rating report, this IF statement block:

```sql
-- determine status using IF statement based on bike value
IF v_bike_record.BIKE_VALUE > 3000 THEN
    v_status := '* * *';
ELSIF v_bike_record.BIKE_VALUE > 1500 THEN
    v_status := '* *';
ELSE
    v_status := '*';
END IF;
```

would be replaced with this `CASE` statement block:

```sql
-- determine status using CASE statement based on bike value
v_status := CASE 
    WHEN v_bike_record.BIKE_VALUE > 3000 THEN '* * *'
    WHEN v_bike_record.BIKE_VALUE > 1500 THEN '* *'
    ELSE '*'
END;
```
The rest of the code would remain identical.

`CASE` statements are generally more readable and easier to understand than IF statements when there are multiple conditions to check like in this case.

The resulting output is identical, here is a sample of the first few lines of the output:

#figure(
  image("images/case1.png", width: 40%),
)
#pagebreak()

= Q9 - Triggers

== 9.1 - Donation Deletion Prevention Trigger

This is the SQL code to create a trigger that prevents deletion from the DONATION table:
#show raw: set text(size: 7pt)
```sql
-- this trigger blocks any DELETE operations on the DONATION table
CREATE OR REPLACE TRIGGER trgPreventDonationDelete
BEFORE DELETE ON DONATION
FOR EACH ROW
BEGIN
    -- taise an exception to prevent the deletion
    RAISE_APPLICATION_ERROR(-20001, 'ERROR: Deletion from DONATION table is not allowed. Donation records must be preserved for audit and historical purposes.');
END;
/
```
#show raw: set text(size: 9.5pt)
This trigger uses a `BEFORE DELETE` event, which fires before any DELETE operation is executed on the DONATION table. The `FOR EACH ROW` clause ensures that the trigger fires for each row that would be deleted. When a deletion is attempted, the trigger raises a custom application error using `RAISE_APPLICATION_ERROR`, which prevents the deletion from occurring and displays an error message to the user.

This is the DELETE statement to test that the trigger works correctly:
#show raw: set text(size: 7pt)
```sql
-- test the trigger by attempting to delete a record
BEGIN
    DBMS_OUTPUT.PUT_LINE('Attempting to delete donation record with DONATION_ID = 1...');
    DELETE FROM DONATION WHERE DONATION_ID = 1;
    DBMS_OUTPUT.PUT_LINE('ERROR: This message should not appear if the trigger is working correctly.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Trigger successfully prevented deletion.');
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/
```

When this DELETE statement is executed, the trigger will intercept the operation and raise an error, preventing the deletion from occurring. The exception handler will catch the error and display confirmation that the trigger successfully prevented the deletion.

This is the screenshot of the trigger successfully preventing the deletion:

#figure(
  image("images/trigger1.png"),
)

#pagebreak()

== 9.2 - Bike Value Validation Trigger

This is the SQL code to create a trigger that validates the value of a donation:
#show raw: set text(size: 7pt)
```sql
-- this trigger validates that bike value is greater than 0 when updating DONATION table
CREATE OR REPLACE TRIGGER trgValidateBikeValue
BEFORE UPDATE OF VALUE ON DONATION
FOR EACH ROW
BEGIN
    -- check if the new value is valid (must be greater than 0)
    IF :NEW.VALUE <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'ERROR: Invalid bike value. Donation value must be greater than 0. Attempted value: ' || :NEW.VALUE);
    END IF;
END;
/
```
#show raw: set text(size: 9.5pt)
This trigger uses a `BEFORE UPDATE OF VALUE` event, which fires before any UPDATE operation that modifies the VALUE column in the DONATION table. The `FOR EACH ROW` clause ensures that the trigger fires for each row being updated. The trigger checks if the new value (`:NEW.VALUE`) is less than or equal to 0, and if so, raises a custom application error to prevent the invalid update.

This is the SQL code to test that the trigger works correctly when updating with an invalid value:
#show raw: set text(size: 6.7pt)
```sql
BEGIN
    DBMS_OUTPUT.PUT_LINE('Attempting to update donation with invalid value (0)...');
    UPDATE DONATION 
    SET VALUE = 0 
    WHERE DONATION_ID = 1;
    DBMS_OUTPUT.PUT_LINE('ERROR: This message should not appear if the trigger is working correctly.');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Trigger successfully prevented invalid update.');
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/
```
#show raw: set text(size: 9.5pt)
When this invalid UPDATE statement (with value 0) is executed, the trigger will intercept the operation and raise an error, preventing the invalid update from occurring.

This is the resulting output when the trigger successfully prevents the invalid update:

#figure(
  image("images/trigger2.png"),
)

#pagebreak()

Test case 2: update with valid value
#show raw: set text(size: 6.7pt)
```sql
BEGIN
    DBMS_OUTPUT.PUT_LINE('Attempting to update donation with valid value (2000)...');
    UPDATE DONATION 
    SET VALUE = 2000 
    WHERE DONATION_ID = 1;
    DBMS_OUTPUT.PUT_LINE('SUCCESS: Update completed successfully.');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Unexpected error occurred.');
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
        ROLLBACK;
END;
/
```

#show raw: set text(size: 9.5pt)

When this valid UPDATE statement (with value 2000) is executed, the trigger will allow the update to proceed successfully. The `ROLLBACK` statements ensure that test data changes are not permanently saved to the database.

This is the resulting output when the trigger successfully allows the valid update:
#figure(
  image("images/trigger3.png"),
)

] <no-wc>

#pagebreak()
#set page(header: [
  #set text(size: 9pt, weight: 300)
  #sub_name | #assignment | #total-words words
  #h(1fr)
  ST10438340
])

= Q10

=== Introduction

BikeRUs Outlet is a business which handles sensitive donor and volunteer data, such as phone numbers, email addresses, physical addresses, and financial donation records. As a business handling sensitive personal information, it is crucial to ensure the confidentiality, integrity and availability of this data while complying with the Protection of Personal Information Act (POPIA) in South Africa. This technical report will outline specific tools, platforms, and implementation strategies to ensure robust confidentiality, integrity and availability controls for data at the outlet, with practical code examples demonstrating their application.

=== Importance of Confidentiality

Confidentiality is the protection of sensitive information from unauthorized access or disclosure and is extremely critical for BikeRUs Outlet, as they deal with sensitive personal information belonging to both donors and volunteers. The DONOR table contains private contact details including phone numbers and email addresses, while the VOLUNTEER table stores similar personal information along with physical addresses. It is crucial to ensure that only authorized individuals have access to sensitive data, and that this data is not disclosed to unauthorized individuals. Failure to do so could result in serious privacy violations, identity theft, or misuse of personal information for malicious purposes such as phishing attacks or fraud. The DONATION table also stores sensitive financial information that must remain confidential. Competitors or malicious actors could exploit this data to understand donation patterns or target high value donors for fraud.

Beyond just protecting the privacy of the donors and volunteers, failure to ensure data confidentiality could also result in severe business consequences. BikeRUs Outlet relies on the trust of its donors and volunteers to continue operations. If this trust is compromised, it could lead to a loss of donors and volunteers, as well as reputational damages. Additionally, in South Africa, failure to comply with the POPIA could result in significant fines and criminal charges brought against the business. Implementing robust confidentiality controls is not merely a technical requirement but a fundamental business necessity to maintain stakeholder trust, ensure regulatory compliance, and protect the business's operational integrity.

=== Tools & Platforms

The first technological tool that will be used to ensure confidentiality is Oracle Transparent Data Encryption @tde. This tool encrypts data 'at rest' (stored on disk), protecting backup files and database tablespaces containing sensitive information. If an unauthorized individual gains physical access to database files or backups, TDE ensures that tables such as DONOR and VOLUNTEER remain encrypted and unreadable without the proper encryption keys. This protects against scenarios such as stolen backup media or unauthorized file-level access.

The second tool is Oracle Virtual Private Database @vpd. This tool implements row level security by restricting data access based on user context and roles. For BikeRUs Outlet, VPD policies can make sure that volunteer coordinators can only see donations that were processed by their assigned volunteers, while financial auditors are allowed to access all transaction records. For example, a VPD policy on the DONATION table could restrict a volunteer user to only view records where VOLUNTEER_ID matches their own ID. This prevents unauthorized access to other volunteers' performance data.

#pagebreak()

The following is an example usage of both TDE and VPD to ensure confidentiality:

#show raw: set text(size: 8.6pt)
```sql
-- TDE: encrypt sensitive tables after setup
ALTER TABLE DONOR ENCRYPT;
ALTER TABLE VOLUNTEER ENCRYPT;
-- the data is now encrypted on disk, protecting against unauthorized file access

-- VPD: create security policy function
CREATE OR REPLACE FUNCTION authorize_volunteer_access(
    schema_name VARCHAR2,
    table_name VARCHAR2
) RETURN VARCHAR2 IS
BEGIN
    -- restrict users to see only their own volunteer records
    RETURN 'VOLUNTEER_ID = SYS_CONTEXT(''USERENV'', ''SESSION_USER'')';
END;
/

-- apply VPD policy to DONATION table
BEGIN
    DBMS_RLS.ADD_POLICY(
        object_name => 'DONATION',
        policy_name => 'volunteer_access_policy',
        function_schema => 'BIKERUS_ADMIN',
        policy_function => 'authorize_volunteer_access',
        statement_types => 'SELECT, UPDATE'
    );
END;
/

-- grant role-based access
CREATE ROLE volunteer_user;
GRANT SELECT, UPDATE ON DONATION TO volunteer_user;
-- volunteer users can only see/update their own records due to VPD policy
```

These implementations ensure that sensitive donor and volunteer information remains confidential, with encryption protecting data at rest and VPD policies enforcing granular access controls based on user roles and context.

=== Importance of Integrity

Data integrity keeps information accurate and trustworthy throughout its lifecycle. For BikeRUs Outlet, maintaining donation record integrity is critical for financial auditing, tax compliance, and POPIA requirements. Unauthorized modifications could trigger fraud allegations, and accurate historical data supports trend analysis, donor recognition, and performance evaluation.

Compromised data integrity severely damages credibility with donors and can cause financial discrepancies, audits, legal issues, or loss of charitable status. Corrupted data undermines business intelligence and decision making. Robust integrity controls make sure stakeholders can trust data accuracy, supporting operational efficiency and regulatory compliance.

=== Tools & Platforms

The first integrity mechanism is database triggers, implemented in Question 9. The `trgPreventDonationDelete` trigger blocks deletion operations on the DONATION table, preserving audit trails. The `trgValidateBikeValue` trigger ensures donation values exceed zero before updates, preventing invalid modifications.

The second mechanism uses database constraints and checksums. PRIMARY KEY constraints prevent duplicate entries, while FOREIGN KEY constraints maintain referential integrity across related tables. CHECK constraints validate data ranges and formats. Oracle's DBMS_CRYPTO package generates cryptographic checksums to detect unauthorized tampering with sensitive records.

This is an example usage of `DBMS_CRYPTO` in a function to generate a cryptographic checksum:

```sql
CREATE OR REPLACE FUNCTION generate_donation_checksum(
    p_donation_id NUMBER
) RETURN VARCHAR2 IS
    v_checksum VARCHAR2(64);
    v_data VARCHAR2(1000);
BEGIN
    -- concatenate critical fields
    SELECT DONOR_ID || BIKE_ID || VALUE || TO_CHAR(DONATION_DATE, 'YYYY-MM-DD')
    INTO v_data
    FROM DONATION
    WHERE DONATION_ID = p_donation_id;
    
    -- generate SHA-256 hash
    v_checksum := DBMS_CRYPTO.HASH(
        UTL_RAW.CAST_TO_RAW(v_data),
        DBMS_CRYPTO.HASH_SH256
    );
    
    RETURN RAWTOHEX(v_checksum);
END;
/
```
=== Conclusion

This report outlines a comprehensive strategy for protecting data confidentiality and integrity at BikeRUs Outlet. Confidentiality measures, including Oracle Transparent Data Encryption and Virtual Private Database policies, safeguard sensitive information from unauthorized access, keeping POPIA compliance and stakeholder trust intact. Integrity controls through triggers, constraints, audit tables, and cryptographic checksums guarantee accurate donation records for auditing and decision making.

These security measures require ongoing monitoring and periodic reviews to address evolving threats and regulations. Regular audits of access logs and integrity checks ensure controls remain effective. Combining encryption, access controls, validation, and audit trails equips BikeRUs Outlet with the tools to protect personal information while maintaining operational integrity and regulatory compliance.

#[ 
#pagebreak()
#set page(header: [
  #set text(size: 9pt, weight: 300)
  #sub_name | #assignment
  #h(1fr)
  ST10438340
])
#bibliography("references.yml", style: "harvard-cite-them-right", title:"References") 

#pagebreak()

= Appendix A - AI Usage Declaration
This document was prepared using the following tools and methodologies:

- *Typst:* I used Typst to write this paper (https://typst.app/docs/)
- *Development Environment:* I used an IDE that provides AI-driven in-text suggestions and real-time preview capabilities, enhancing productivity and formatting accuracy.
- *AI Assistance:* While I used various AI-powered tools for formatting, content suggestion, and editing assistance during the writing process, specific screenshots of AI chat interfaces or direct links to AI conversation logs are not available for submission, as the assistance was integrated through the IDE's suggestion system rather than through separate AI chat platforms which can provide links to specific chats.

All content in this submission is my original work, with AI tools used solely as productivity aids in the writing and editing process. All AI suggestions were manually reviewed, edited, and approved by me before submission, and I take full responsibility for the content of this document.
] <no-wc>