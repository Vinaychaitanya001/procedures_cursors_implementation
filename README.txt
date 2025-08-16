SQL Stored Procedures and Cursors Lab (Lab 2)
This project contains solutions for the SQL Stored Procedures and Cursors lab assignment. It includes scripts to create the necessary tables and five stored procedures as required.

Git Repository
Link: [https://github.com/Vinaychaitanya001/procedures_cursors_implementation.git]

Execution Steps
To run and test the solutions, please follow these steps in MySQL Workbench or a similar MySQL client.

1. Database and Table Setup

First, run the contents of the setup.sql file (or copy the CREATE TABLE and INSERT statements from the assignment PDF). This will create the Shows, Subscribers, and WatchHistory tables and populate them with the initial sample data.

2. Create the Stored Procedures

Run the following .sql scripts one by one. It is best to run them in order.

q1.sql - Creates the ListAllSubscribers() procedure.

q2.sql - Creates the GetWatchHistoryBySubscriber() procedure.

q3.sql - Creates the AddSubscriberIfNotExists() procedure.

q4.sql - Creates the SendWatchTimeReport() procedure.

q5.sql - Creates the PrintAllWatchHistories() procedure.

3. How to Test the Procedures

Once the procedures are created, you can test them by using the CALL command in a new query window. Here are some examples:

SQL

-- Test for Q1
CALL ListAllSubscribers();

-- Test for Q2 (e.g., for subscriber with ID 1)
CALL GetWatchHistoryBySubscriber(1);

-- Test for Q3 (add a new subscriber, then one that already exists)
CALL AddSubscriberIfNotExists('John Doe');
CALL AddSubscriberIfNotExists('Emily Clark'); -- This one should do nothing

-- Test for Q4
CALL SendWatchTimeReport();

-- Test for Q5
CALL PrintAllWatchHistories();