#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=number_guess --no-align --tuples-only -c"

echo "Enter your username:"
read USERNAME

# Check if username exists in db, and get # of games played, and fewest guesses
USERNAME_RESULT=$($PSQL "SELECT username, COUNT(*) AS games_played , MIN(number_guesses) AS best_game FROM users LEFT JOIN games USING(user_id) WHERE username = '$USERNAME' group by username")

# If username was found in the db, split columns into variables
if [ $USERNAME_RESULT ]
then
  echo $USERNAME_RESULT | while IFS="|" read USERNAME GAMES_PLAYED BEST_GAME
  do
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  done
else
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  NEW_USER=$($PSQL "INSERT INTO users (username) VALUES ('$USERNAME')")
fi

# Get user_id now that old and new users have one
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
RANDOM_NUMBER=$(( $RANDOM % 1000 + 1 ))
GUESS_COUNT=0

echo "Guess the secret number between 1 and 1000:"

# Keep check GUESS until it equals random number
while [[ $GUESS != $RANDOM_NUMBER ]]
do
  read GUESS
  
  # If guess is not a number
  if [[ ! $GUESS =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
  elif [[ $GUESS = $RANDOM_NUMBER ]]; then
    ((GUESS_COUNT++))
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $RANDOM_NUMBER. Nice job!"
    # Add player's winning game to the db
    NEW_GAME=$($PSQL "INSERT INTO games (user_id, number_guesses) VALUES ($USER_ID, $GUESS_COUNT)")
  elif [[ $GUESS > $RANDOM_NUMBER ]]; then
    ((GUESS_COUNT++))
    echo "It's lower than that, guess again:"
  elif [[ $GUESS < $RANDOM_NUMBER ]]; then
    ((GUESS_COUNT++))
    echo "It's higher than that, guess again:"
  fi
done
