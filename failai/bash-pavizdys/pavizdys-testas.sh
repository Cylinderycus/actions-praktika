#!/bin/bash

source ./pavizdys.sh 


if [[ $? -eq 0 ]];then
	echo "pavizdys PASSED"
	exit 0
else 
	echo " test passed"
	exit 1
fi 

