#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"

MAIN_MENU(){
  # If main menu is called with a message, then display the message
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  echo "~~~~~ MY SALON ~~~~~"

  echo -e "\nWelcome to My Salon, how can I help you?\n"

  echo "1) cut"
  echo "2) color"
  echo "3) perm"
  echo "4) style"
  echo "5) trim"

  read SERVICE_ID_SELECTED

# if service # is 1-5, go to the customer service function
# else repeat the menu with message
  case $SERVICE_ID_SELECTED in
    1|2|3|4|5) CUSTOMER_SERVICE ;;
    *) MAIN_MENU "I could not find that service. What would you like today?" ;;
  esac
}

CUSTOMER_SERVICE(){
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE
  
  # Check the db for the customer's unique phone number
  GET_PHONE=$($PSQL "SELECT phone FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  if [[ -z $GET_PHONE ]]
  then
    # Customer wasn't found, add to the db
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    INSERT_CUSTOMER=$($PSQL "INSERT INTO customers (phone, name) VALUES ('$CUSTOMER_PHONE','$CUSTOMER_NAME')")
  fi

  # CUSTOMER_NAME variable is out of scope
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  CUSTOMER_NAME_FORMAT=$(echo $CUSTOMER_NAME | sed -E 's/^ *//')
  # Set up an appointment for the customer
  echo -e "\nWhat time would you like your cut, $CUSTOMER_NAME_FORMAT?"
  read SERVICE_TIME
  # Now that customer is in the db, get customer's id from the db
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  # Insert the customer's appointment into the db
  INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments (customer_id, service_id, time) VALUES ($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
  # Get service name to display the appointment infomation
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = '$SERVICE_ID_SELECTED'")
  SERVICE_NAME_FORMAT=$(echo $SERVICE_NAME | sed 's/ |//g')
  echo -e "\nI have put you down for a $SERVICE_NAME_FORMAT at $SERVICE_TIME, $CUSTOMER_NAME_FORMAT.\n"
}

MAIN_MENU
