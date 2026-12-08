#!/bin/bash


answer=()
git status
if [[ $(git status --porcelain) == -z ]]; then
	echo "EVERYTHING IS UP-TO DATE"
	exit 0
else
	read -p "COUNTINUE ? y/n: " input
fi
answer=$input

if [[ $answer == y ]]; then
	read -p "ENTER COMMIT MESSAGE: " commiting
	git add .
	git commit -m "$commiting"
	read -p "PROCEED PUSHING ? y/n:" cont
	if [[ $cont == y ]]; then
		git push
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

