#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only --no-align -c"

# Check for no cli arguments given
if [[ ! $1 ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

if [[ $1 =~ ^[0-9]+$ ]]
then
  # Get element with atomic_number cli argument
  GET_ELEMENT=$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE atomic_number=$1")
else
  # Get element with symbol OR name cli argument
  GET_ELEMENT=$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING (type_id) WHERE symbol='$1' OR name='$1'")
fi

# If element returned empty, it wasn't in the db
if [[ -z $GET_ELEMENT ]]
then
  echo "I could not find that element in the database."
else
  # Format element properties for output
  # Remove pipes and replace with spaces (sed), and split into an array (read)
  IFS=' ' read -a ELEMENT_INFO <<< "$(echo $GET_ELEMENT | sed -E 's/\|/ /g')"
  # Print out the element infomation by array index
  echo "The element with atomic number ${ELEMENT_INFO[1]} is ${ELEMENT_INFO[3]} (${ELEMENT_INFO[2]}). It's a ${ELEMENT_INFO[7]}, with a mass of ${ELEMENT_INFO[4]} amu. ${ELEMENT_INFO[3]} has a melting point of ${ELEMENT_INFO[5]} celsius and a boiling point of ${ELEMENT_INFO[6]} celsius."
  fi
