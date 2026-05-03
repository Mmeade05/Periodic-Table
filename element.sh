#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align --tuples-only -c"


# Get atomic_number, symbol, and name for argument
if [[ $1 =~ [0-9]+ && $1 -le 10 && $1 -ge 1 ]];
 then 
  INPUT=$1
  GETID=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number = $INPUT")
  GETSYM=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $GETID")
  GETNAME=$($PSQL "SELECT name FROM elements  WHERE atomic_number = $GETID")
  GETMASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $GETID")
  GETMELT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $GETID")
  GETBOIL=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $GETID")
  TYPEID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number = $GETID")
  GETTYPE=$($PSQL "SELECT type FROM types WHERE type_id = $TYPEID")
  echo "The element with atomic number $GETID is $GETNAME ($GETSYM). It's a $GETTYPE, with a mass of $GETMASS amu. $GETNAME has a melting point of $GETMELT celsius and a boiling point of $GETBOIL celsius."

elif [[ $1 =~ ^[a-zA-Z]{1,2}$ ]]
  then
  INPUT=$1
  GETID=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$INPUT'")
    if [[ -z $GETID ]]
    then
    echo "I could not find that element in the database."
    else
    GETSYM=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $GETID")
    GETNAME=$($PSQL "SELECT name FROM elements  WHERE atomic_number = $GETID")
    GETMASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $GETID")
    GETMELT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $GETID")
    GETBOIL=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $GETID")
    TYPEID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number = $GETID")
    GETTYPE=$($PSQL "SELECT type FROM types WHERE type_id = $TYPEID")
    echo "The element with atomic number $GETID is $GETNAME ($GETSYM). It's a $GETTYPE, with a mass of $GETMASS amu. $GETNAME has a melting point of $GETMELT celsius and a boiling point of $GETBOIL celsius."
    fi

elif [[ $1 =~ [a-zA-Z+] ]]
  then
  INPUT=$1
  GETID=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$INPUT'")
    if [[ -z $GETID ]]
    then
    echo "I could not find that element in the database."
    else
    GETSYM=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $GETID")
    GETNAME=$($PSQL "SELECT name FROM elements  WHERE atomic_number = $GETID")
    GETMASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $GETID")
    GETMELT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $GETID")
    GETBOIL=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $GETID")
    TYPEID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number = $GETID")
    GETTYPE=$($PSQL "SELECT type FROM types WHERE type_id = $TYPEID")
    echo "The element with atomic number $GETID is $GETNAME ($GETSYM). It's a $GETTYPE, with a mass of $GETMASS amu. $GETNAME has a melting point of $GETMELT celsius and a boiling point of $GETBOIL celsius."
    fi
elif [[ -z $1 ]]
  then
  echo "Please provide an element as an argument."

else
  echo "I could not find that element in the database."
fi

