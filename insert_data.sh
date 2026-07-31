#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

echo $($PSQL "TRUNCATE games, teams")

cat games.csv | while IFS="," read -r YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $WINNER != "winner" || $OPPONENT != "opponent" ]]
  then
WINNER_NAME=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
OPPONENT_NAME=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

if [[ -z $WINNER_NAME ]]
then
  INSERT_WINNER_NAME=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
fi

if [[ -z $OPPONENT_NAME ]]
then  
  INSERT_OPPONENT_NAME=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
fi
fi

if [[ $YEAR != "year" || $ROUND != "round" || $WINNER_GOALS != "winner_goals" || $OPPONENT_GOALS != "opponent_goals" ]]
then
WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
GAME_ID=$($PSQL "SELECT game_id FROM games WHERE round='$ROUND' AND year='$YEAR' AND winner_id='$WINNER_ID' AND opponent_id='$OPPONENT_ID'")

if [[ -z $GAME_ID ]]
then
  INSERT_INTO_GAMES=$($PSQL "INSERT INTO games(year, round, winner_goals, opponent_goals, winner_id, opponent_id) VALUES('$YEAR', '$ROUND', '$WINNER_GOALS', '$OPPONENT_GOALS', '$WINNER_ID', '$OPPONENT_ID')")
fi
fi

done
