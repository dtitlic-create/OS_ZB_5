#! /bin/bash
dozvole=$1
putanja=$2
if [[ $# -ne 2 ]];then 
	echo "Nisu upisana tocno 2 argumenta"
	exit 1
fi

izracunaj() {
    local vrijednost=0
    [[ ${1:0:1} == "r" ]] && vrijednost=$((vrijednost + 4))
    [[ ${1:1:1} == "w" ]] && vrijednost=$((vrijednost + 2))
    [[ ${1:2:1} == "x" ]] && vrijednost=$((vrijednost + 1))
    echo $vrijednost
}

vlasnik=$(izracunaj "${dozvole:0:3}")
grupa=$(izracunaj "${dozvole:3:3}")
ostali=$(izracunaj "${dozvole:6:3}")

oktal="${vlasnik}${grupa}${ostali}"

chmod "$oktal" "$putanja"
echo "Primijenjene dozvole $oktal na $putanja"
