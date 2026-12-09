#!/bin/bash

if [[ -f "../../README.md" ]]; then
	echo "aplankalas yra" 
	exit 1
else 
	echo "aplank nera"
	exit 0
fi
