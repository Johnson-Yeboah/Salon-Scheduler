#!/bin/bash

# Connection variable to your salon database
PSQL="psql --username=freecodecamp --dbname=salon --tuples-only -c"

echo -e "\n~~~~~ MY SALON ~~~~~\n"

MENU () {
  # If an error message is passed to the function, display it
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  echo "Welcome to My Salon, how can I help you?" 

  # 1. Fetch and display the services from the database
  AVAILABLE_SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id")
  echo "$AVAILABLE_SERVICES" | while read SERVICE_ID BAR NAME
  do
    echo "$SERVICE_ID) $NAME"
  done

  # 2. Prompt user for service input
  read SERVICE_ID_SELECTED

  # 3. Check if the selected service actually exists
  SERVICE_AVAILABLE=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")

  # 4. If it doesn't exist, send them back to the top of the menu
  if [[ -z $SERVICE_AVAILABLE ]]
  then
    MENU "I could not find that service. What would you like today?"
  else
    # 5. Get customer phone number
    echo -e "\nWhat's your phone number?"
    read CUSTOMER_PHONE

    # 6. Check if customer exists in the database
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")

    # 7. If customer doesn't exist, get their name and insert them
    if [[ -z $CUSTOMER_NAME ]]
    then
      echo -e "\nI don't have a record for that phone number, what's your name?"
      read CUSTOMER_NAME

      # Insert new customer into database
      INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
    fi

    # 8. Get the customer_id (needed for the appointments table)
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")

    # 9. Format strings to strip out leading/trailing spaces returned by PostgreSQL
    SERVICE_NAME_FORMATTED=$(echo $SERVICE_AVAILABLE | sed -E 's/^ *| *$//g')
    CUSTOMER_NAME_FORMATTED=$(echo $CUSTOMER_NAME | sed -E 's/^ *| *$//g')

    # 10. Prompt for service time
    echo -e "\nWhat time would you like your $SERVICE_NAME_FORMATTED, $CUSTOMER_NAME_FORMATTED?"
    read SERVICE_TIME

    # 11. Insert the appointment row into the database
    INSERT_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")

    # 12. Final confirmation output message required by the tests
    echo -e "\nI have put you down for a $SERVICE_NAME_FORMATTED at $SERVICE_TIME, $CUSTOMER_NAME_FORMATTED."
  fi
}

# Run the menu function
MENU