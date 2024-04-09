#!/bin/bash 

# Identification du CPU
CPUNAME=$(lscpu | egrep "Nom de modèle :" | cut -f2 -d : | sed -e 's/^[ \t]*//')

# RAM
RAM=$(free -h | grep "Mem" | awk '{print $2}')

# SWAP
SWAP=$(free -h | grep "Échange" | awk '{print $2}')

# Distribution
DISTRIB=$(hostnamectl | grep "Operating System" | cut -f2 -d :)

# Carte graphique
GRAPHICCARD=$(lspci | grep VGA | cut -f3 -d :)




# OUTPUT
echo "CPU :" 		$CPUNAME
echo "RAM :" 		$RAM


free -h | grep "Échange" | awk '{print $2}'  &> /dev/null

if [ $? -eq 0 ]; then
    echo -e "\nSWAP\n"
    echo "SWAP :" 		$SWAP
else
    echo -e "\nPAS SWAP\n"
fi



echo "Desktop :"	$XDG_CURRENT_DESKTOP
echo "Distrib : "	$DISTRIB
echo "CG : "		$GRAPHICCARD