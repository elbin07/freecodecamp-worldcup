#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
tail -n +2 games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS

do

  # insert teams
  CHECK_WINNER=$($PSQL "SELECT * FROM teams WHERE name='$WINNER';")
  if [[ -z $CHECK_WINNER ]]
  then
    INSERT_WINNER=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER');")
  fi

  CHECK_OPPONENT=$($PSQL "SELECT * FROM teams WHERE name='$OPPONENT';")
  if [[ -z $CHECK_OPPONENT ]]
  then
    INSERT_WINNER=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT');")
  fi

  # insert games
  WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER';")
  OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT';")

  INSERT_GAMES=$($PSQL "INSERT INTO games(year,round, winner_id, opponent_id, winner_goals, opponent_goals) 
            VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS);")
          
done
