#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align --tuples-only -c"

# Alter columns
$PSQL "ALTER TABLE properties RENAME COLUMN weight TO atomic_mass"
$PSQL "ALTER TABLE properties RENAME COLUMN melting_point TO melting_point_celsius"
$PSQL "ALTER TABLE properties RENAME COLUMN boiling_point TO boiling_point_celsius"
$PSQL "ALTER TABLE properties ALTER COLUMN atomic_mass TYPE REAL"

# Create types table
$PSQL "CREATE TABLE types(type_id INT, type VARCHAR(20) NOT NULL)"
$PSQL "ALTER TABLE types ADD PRIMARY KEY(type_id)"
$PSQL "INSERT INTO types (type_id, type) VALUES (1, 'nonmetal')"
$PSQL "INSERT INTO types (type_id, type) VALUES (2, 'metal')"
$PSQL "INSERT INTO types (type_id, type) VALUES (3, 'metalloid')"

# Add contraints
$PSQL "ALTER TABLE properties ALTER COLUMN melting_point_celsius SET NOT NULL"
$PSQL "ALTER TABLE properties ALTER COLUMN boiling_point_celsius SET NOT NULL"
$PSQL "ALTER TABLE elements ADD UNIQUE(symbol)"
$PSQL "ALTER TABLE elements ADD UNIQUE(name)"
$PSQL "ALTER TABLE elements ALTER COLUMN symbol SET NOT NULL"
$PSQL "ALTER TABLE elements ALTER COLUMN name SET NOT NULL"
$PSQL "ALTER TABLE properties ADD FOREIGN KEY(atomic_number) REFERENCES elements(atomic_number)"

# Add new elements
$PSQL "INSERT INTO elements(atomic_number, symbol, name) VALUES (9, 'F', 'Fluorine')"
$PSQL "INSERT INTO properties(atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius) VALUES (9, 'nonmetal', 18.998, -220, -188.1)"
$PSQL "INSERT INTO elements (atomic_number, symbol, name) VALUES (10, 'Ne', 'Neon')"
$PSQL "INSERT INTO properties(atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius) VALUES (10, 'nonmetal', 20.18, -248.6, -246.1)"

# Add type_id column in properties
$PSQL "ALTER TABLE properties ADD COLUMN type_id INT"
$PSQL "ALTER TABLE properties ADD FOREIGN KEY(type_id) REFERENCES types(type_id)"
$PSQL "UPDATE properties SET type_id = 1 WHERE type = 'nonmetal'"
$PSQL "UPDATE properties SET type_id = 2 WHERE type = 'metal'"
$PSQL "UPDATE properties SET type_id = 3 WHERE type = 'metalloid'"
$PSQL "ALTER TABLE properties ALTER COLUMN type_id SET NOT NULL"

# correct symbols
$PSQL "UPDATE elements SET symbol = 'He' WHERE atomic_number = 2"
$PSQL "UPDATE elements SET symbol = 'Li' WHERE atomic_number = 3"

$PSQL "DELETE FROM properties WHERE atomic_number = 1000"
$PSQL "DELETE FROM elements WHERE atomic_number = 1000"
$PSQL "ALTER TABLE properties DROP COLUMN type"
