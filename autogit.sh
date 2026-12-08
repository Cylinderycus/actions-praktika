#!/bin/bash

git status

answer=()
read -p "COUNTINUE ? y/n: " input
answer=$input

if [[ $answer == y ]]; then
	read -p "ENTER COMMIT MESSAGE: " commiting
	git add .
	git commit -m "$commiting"
	read -p "PROCEED PUSHING ? y/n:" cont
	if [[ $cont == y ]]; then
		git push:
		exit 0 
	else
		echo "ABORTING"
		exit 1
	fi

		
	git push 
	exit 0 
elif [[ $answer == n ]]; then 
	echo "ABORTING"
	exit 1

else
	echo "ARGUMENT INVALID"
	exit 2
fi

