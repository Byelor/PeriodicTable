
#!/bin/bash
#program to take values from periodic table

PSQL="psql -U freecodecamp -d periodic_table -t --no-align -c"

function ERROR {
    echo "I could not find that element in the database."
}
if [[ ! -z $1 ]]
then
  declare ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME
  
  if [[ $1 =~ [0-9]+ ]]
  then
    SELECT_RESULT=$($PSQL "SELECT atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE atomic_number = $1;")
    if [[ -z $SELECT_RESULT ]]
    then
      ERROR
    else
      IFS="|" read ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME <<< "$SELECT_RESULT"
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    fi
  elif [[ $1 =~ ^[A-Z]([a-z])?$  ]]
  then
    SELECT_RESULT=$($PSQL "SELECT atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE symbol = '$1';")
    if [[ -z $SELECT_RESULT ]]
    then
      ERROR
    else 
      IFS="|" read ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME <<< "$SELECT_RESULT"
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    fi
  else
    SELECT_RESULT=$($PSQL "SELECT atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE name = '$1';")    
    if [[ -z $SELECT_RESULT ]]
    then
      ERROR
    else 
      IFS="|" read ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME <<< "$SELECT_RESULT"
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    fi
     

  fi

else
  echo "Please provide an element as an argument."
fi

