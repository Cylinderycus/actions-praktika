#!/bin/bash


git status

answer=()
read -p "COUNTINUE ? y/n: " input

answer=$input

echo $answer

if [[ $answer == y ]]; then
	read -p "ENTER COMMIT MESSAGE: " commiting
	git add .
	git commit -m "$commiting"
	git push 
	exit 0 
elif [[ $answer == n ]]; then 
	echo "ABORTING"
	exit 1

else
	echo "ARGUMENT INVALID"
	exit 2
fi

