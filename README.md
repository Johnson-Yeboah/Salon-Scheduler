## This repo is for a certification task on FreeCodeCamp. 

# CREATING THE DATABASE
___

* The *first* is the salon.sql file: This is a PostgreSQL database created in the Bash terminal. It has SQL queries like CREATE, JOINS, SELECT, DROP, ALTER, and INSERT.
* It also includes constraints such as UNIQUE, FOREIGN KEY, PRIMARY KEY, NULL, VARCHAR, etc.
* Three tables are created: services, appointments, and customers.
* Each of the tables has a primary key with the name of the table with "id" at the end, which is entered automatically with "SERIAL".
* The customer_id and service_id are both foreign keys to the appointments table, referencing the respective customers and services table primary keys

# RUNNING THE SCRIPT

___

* The *second* is the salon.sh, which contains bash scripting that is used to query the salon.sql database by a user.
  The user can try booking an appointment. If they enter the service number (service_id), the application asks them for their phone number.
* If the phone number of the user is not available in the database, they are then required to enter their name. The name of   the potential customer is then saved in the "customers" table.
* The customer is then asked for a time for the appointment. The appointment is saved in the "appointments" table with the service_id and the newly created customer_id.

# SAVING AND EXIT

___

The completion of saving the data into the database comes with a thank you message.

___
