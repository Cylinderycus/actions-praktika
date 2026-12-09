name: failo-patikra
on: push

jobs:
  README_CHECK:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v6
      - run: ./failai/uzdotys/bash-pavizdys/pavizdys-testas.sh	DEPLOY:	
  
