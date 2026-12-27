#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel

function compter_fichiers {
    local total=0
    for element in *
    do
        if [[ -f $element ]]
        then
            total=$((total + 1))
        fi
    done
    echo "$total"
}

reponse=$(compter_fichiers)
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while read -r -p "Votre réponse : " essai
do
    if [[ ! $essai =~ ^[0-9]+$ ]]
    then
        echo "Veuillez saisir un nombre entier positif."
    elif ((10#$essai < reponse))
    then
        echo "Trop bas, essayez encore."
    elif ((10#$essai > reponse))
    then
        echo "Trop haut, essayez encore."
    else
        echo "Félicitations, vous avez trouvé !"
        break
    fi
done
