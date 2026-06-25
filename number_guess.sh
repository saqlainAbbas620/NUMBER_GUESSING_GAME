#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:" # Fixed text typo here
read USERNAME

USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")

if [[ -z $USER_ID ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME');")
  # Fetch the newly generated ID so the final insert statement works
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")
else
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID;")
  BEST_GAME=$($PSQL "SELECT MIN(no_trials) FROM games WHERE user_id=$USER_ID;")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

RANDOM_NO=$(( RANDOM % 1000 + 1 ))
NO_TRIAL=0
echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS_NO
  
  if [[ ! $GUESS_NO =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else
    # Only increment the trial counter if it is a valid integer
    (( NO_TRIAL++ ))

    if (( GUESS_NO == RANDOM_NO ))
    then
      echo "You guessed it in $NO_TRIAL tries. The secret number was $RANDOM_NO. Nice job!"
      INSERT_GAME=$($PSQL "INSERT INTO games (no_trials, user_id) VALUES($NO_TRIAL, $USER_ID);")
      exit
    elif (( GUESS_NO < RANDOM_NO ))
    then
      echo "It's higher than that, guess again:"
    else
      echo "It's lower than that, guess again:"
    fi
  fi
done