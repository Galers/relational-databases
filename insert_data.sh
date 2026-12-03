#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

echo $($PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY")

TEAM_VALUES=""
GAME_VALUES=""

while IFS=',' read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != "year" ]]
  then
    TEAM_VALUES+="('$WINNER'),('$OPPONENT'),"
    GAME_VALUES+="($YEAR,'$ROUND','$WINNER','$OPPONENT',$WINNER_GOALS,$OPPONENT_GOALS),"
  fi
done < games.csv

echo $($PSQL "INSERT INTO teams(name)
  SELECT DISTINCT name FROM (VALUES ${TEAM_VALUES%,}) AS t(name)")

echo $($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
  SELECT v.year, v.round, w.team_id, o.team_id, v.wg, v.og
  FROM (VALUES ${GAME_VALUES%,}) AS v(year, round, winner, opponent, wg, og)
  JOIN teams w ON w.name = v.winner
  JOIN teams o ON o.name = v.opponent")