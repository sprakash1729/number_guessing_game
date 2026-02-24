#!/bin/bash


PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# 1. Ask for username
echo "Enter your username:"
read USERNAME

# 2. Check if user exists in the database
USER=$($PSQL "SELECT uid FROM users WHERE username='$USERNAME'")

# 3. Handle New vs. Returning User
if [[ -z $USER ]]
then
  # User not found -> Welcome new user
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  
  # Insert new user into database
  INSERT_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  
  # Get the new user_id
  USER=$($PSQL "SELECT uid FROM users WHERE username='$USERNAME'")
else
  # User found -> Get stats
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE uid=$USER")
  BEST_GAME=$($PSQL "SELECT MIN(rounds) FROM games WHERE uid=$USER")
  
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# 4. Generate Secret Number (1 to 1000)
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

# 5. Start the Game Loop
echo "Guess the secret number between 1 and 1000:"
NUMBER_OF_GUESSES=0
GUESS=0

# Loop until the guess matches the secret number
while [[ $GUESS -ne $SECRET_NUMBER ]]
do
  read GUESS

  # Validate input (must be an integer)
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else
    # Increment guess count (only for valid integers)
    ((NUMBER_OF_GUESSES++))

    # Check logic
    if [[ $GUESS -lt $SECRET_NUMBER ]]
    then
      echo "It's higher than that, guess again:"
    elif [[ $GUESS -gt $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
    fi
  fi
done

# 6. Winning Sequence
# Insert game result into database
INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(uid, rounds) VALUES($USER, $NUMBER_OF_GUESSES)")

# Print final winning message
echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

#completed
#adding refactor: commit
