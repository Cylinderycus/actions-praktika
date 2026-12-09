#!/bin/bash

if [[ -f "../../README.md" ]]; then
	echo "aplankalas yra" 
	exit 0
else 
	echo "aplank nera"
	exit 1
fi
