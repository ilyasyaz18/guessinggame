all: README.md

README.md: guessinggame.sh makefile
	echo "# Jeu de devinette en Bash" > README.md
	echo "" >> README.md
	echo "Date et heure d'exécution de make : $$(date)" >> README.md
	echo "" >> README.md
	echo "Nombre de lignes de code de guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md
