#!/bin/bash

# Database connection
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Generate random number between 1 and 1000
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

# Get username
echo "Enter your username:"
read USERNAME

# Check if user exists
USER_INFO=$($PSQL "SELECT user_id, games_played, best_game FROM users WHERE username='$USERNAME'")

if [[ -z $USER_INFO ]]; then
    # New user
    echo "Welcome, $USERNAME! It looks like this is your first time here."
    # Insert new user
    INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
    USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
    GAMES_PLAYED=0
    BEST_GAME=""
else
    # Existing user
    IFS='|' read USER_ID GAMES_PLAYED BEST_GAME <<< "$USER_INFO"
    # Check if BEST_GAME is NULL or empty
    if [[ -z "$BEST_GAME" ]]; then
        echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took  guesses."
    else
        echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
    fi
fi

# Initialize guess counter
NUMBER_OF_GUESSES=0

# Start guessing game
echo "Guess the secret number between 1 and 1000:"

while true; do
    read GUESS
    
    # Check if input is an integer
    if [[ ! $GUESS =~ ^[0-9]+$ ]]; then
        echo "That is not an integer, guess again:"
        continue
    fi
    
    # Increment guess counter
    ((NUMBER_OF_GUESSES++))
    
    # Compare guess to secret number
    if [[ $GUESS -eq $SECRET_NUMBER ]]; then
        echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
        break
    elif [[ $GUESS -gt $SECRET_NUMBER ]]; then
        echo "It's lower than that, guess again:"
    else
        echo "It's higher than that, guess again:"
    fi
done

# Update user statistics
if [[ $USER_ID ]]; then
    # Update games played
    UPDATE_GAMES=$($PSQL "UPDATE users SET games_played = games_played + 1 WHERE user_id=$USER_ID")
    
    # Update best game if this is the first game or if current guesses are better
    if [[ -z "$BEST_GAME" ]]; then
        UPDATE_BEST=$($PSQL "UPDATE users SET best_game = $NUMBER_OF_GUESSES WHERE user_id=$USER_ID")
    elif [[ $NUMBER_OF_GUESSES -lt $BEST_GAME ]]; then
        UPDATE_BEST=$($PSQL "UPDATE users SET best_game = $NUMBER_OF_GUESSES WHERE user_id=$USER_ID")
    fi
    
    # Insert game record
    INSERT_GAME=$($PSQL "INSERT INTO games(user_id, guesses, secret_number) VALUES($USER_ID, $NUMBER_OF_GUESSES, $SECRET_NUMBER)")
fi