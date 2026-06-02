#!/bin/bash

currentDirectory=$(pwd)

inputInventory=""

echo "insert the name of the host: "
read inputInventory

if [ -z "$inputInventory" ]; then

	echo "name is empty"

else

	mkdir $currentDirectory/inventories/$inputInventory
	touch $currentDirectory/inventories/$inputInventory/inventory.ini
fi
