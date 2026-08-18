show databases;
USE schooldb;

SHOW TABLES;

CREATE TABLE IF NOT EXISTS details(s_name VARCHAR(50) NOT NULL, address VARCHAR(50));

SELECT * FROM details;
INSERT INTO details VALUES('Akash','pune'),('Pratik','Mumbai');
INSERT INTO details VALUES(NULL,NULL);  #'s_name' cannot be null BECAUSE WE SET NAME AS A NOT NULL.
INSERT INTO details VALUES('Jidnya',NULL); # IT'S WORKING

ALTER TABLE details
ADD COLUMN users VARCHAR(50) UNIQUE;

UPDATE details
SET users = 'Akash2005@gmail.com'
WHERE s_name = 'Akash';

UPDATE details
SET users = 'Pratik21@gmail.com'
WHERE s_name = 'Pratik';

UPDATE details
SET users = 'Jid27@gmail.com'
WHERE s_name = 'Jidnya';

ALTER TABLE details
ADD COLUMN dept_id INT auto_increment primary key;

ALTER TABLE details
ADD COLUMN cur_status VARCHAR(50) DEFAULT 'Pending';

select * from details;

CREATE TABLE IF NOT EXISTS more_details
(dept_id INT, FOREIGN KEY(dept_id) REFERENCES details(dept_id),dept VARCHAR(50));

SELECT * FROM more_details;

INSERT INTO more_details VALUES(1,'Maths'),(2,'English');

CREATE TABLE IF NOT EXISTS Trails
(id INT, FOREIGN KEY(id) REFERENCES details(dept_id),dept VARCHAR(50));

SELECT * FROM Trails;

DROP TABLE Trails;
/*
Another way to create foreign key
ALTER TABLE more_details
ADD constraint dept_id
FOREIGN KEY(dept_id)
REFERENCES details(dept_id);
*/


