-- initial insert of user 
insert into users (username, firstName, lastName, age) values ('jdoe', 'John', 'Doe', 35);

-- additional user entries
INSERT INTO users (username, firstName, lastName, age)
VALUES
 ('asmith', 'Alice', 'Smith', 20),
 ('bdoe', 'Bob', 'Doe', 33),
 ('cjohnson', 'Charlie', 'Johnson', 41),
 ('dlee', 'David', 'Lee', 19),
 ('ejones', 'Eve', 'Jones', 30),
 ('fkim', 'Frank', 'Kim', 15),
 ('gwhite', 'Grace', 'White', 22),
 ('hwang', 'Henry', 'Wang', 19),
 ('ijones', 'Ivy', 'Jones', 50),
 ('jdoe', 'John', 'Doe', 65),
 ('klee', 'Kevin', 'Lee', 62),
 ('lchen', 'Linda', 'Chen', 24),
 ('mlee', 'Michael', 'Lee', 29),
 ('nkim', 'Nancy', 'Kim', 18),
 ('ojohnson', 'Oscar', 'Johnson', 40),
 ('pchen', 'Peter', 'Chen', 55),
 ('qwang', 'Quincy', 'Wang', 28),
 ('rjones', 'Rachel', 'Jones', 37),
 ('slee', 'Sam', 'Lee', 21),
 ('tkim', 'Tina', 'Kim', 26);
 
 -- retrieve all data from users table
 select * from users;
 
 -- find 'jdoe' and update first and last name to 'Jane Doe'
 update users set firstName = 'Jane', lastName = 'Doe' where username = 'jdoe';
 
 -- delete any users with the username 'jdoe' (2 entries)
 delete from users where username = 'jdoe';
 
 -- select only first name and last name of any user entry with the last name 'Doe'
 select firstName, lastName from users where lastName = 'Doe';
 
 -- select all user entries
 select * from users;
 
 -- select all user entries where the last name is 'Doe' AND the first name is 'John'
 select * from users where lastName = 'Doe' and firstName = 'John';
 
 -- select all user entries where the last name is 'Doe' OR the first name is 'John'
 select * from users where lastName = 'Doe' or firstName = 'John';
 
 -- select all user entries with the last name 'Doe' EXCEPT for any with the first name 'John'
 select * from user where lastName = 'Doe' and not firstName = 'John';
 
 -- select all user entries where the last name is 'Doe' and the first name is EITHER 'John' or 'Jane'
 select * from users where lastName = 'Doe' and (firstName = 'John' or firstName = 'Jane');
 
 -- see all firstName listed under alias first, and all lastName listed under alias last from users
 select firstName as first, lastName as last from users;
 
 -- retrieve age data, add 10 years, and show in a new column under ageIn10Years from users
 select username, age + 10 as ageIn10Years from users;
 
 -- retrieve firstName and lastName data and format it into one fullName column as 'firstName lastName'
 select concat(firstName, ' ', lastName) as fullName from users;
 
 -- organize all user entries by age in descending order
 select * from users order by age desc;
 
 -- organize all user entries in ascending order by lastName and ascending order in firstName
 select * from users order by lastName asc, firstName asc;
 
 -- show only the first five entries from users
 select * from users limit 5;
 
 -- show entries 6-10 from users
 select * from users limit 5 offset 5;
 
 -- select all user entries and organize them in ascending order. Only show entries 21-30
 select * from users order by lastName asc limit 10 offset 20;