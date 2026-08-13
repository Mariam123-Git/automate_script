#!/bin/bash

# Configuration
NUM_COMMITS=3
FILE_NAME="update_log.txt"

# Boucle pour générer les commits
for ((i=1; i<=NUM_COMMITS; i++))
do
    # Écriture de la date actuelle dans le fichier
    echo "Mise à jour automatique : $(date) (Commit $i)" >> $FILE_NAME
   
    # Ajout du fichier au commit
    git add $FILE_NAME
   
    # Création du commit
    git commit -m "docs: mise à jour automatique du tableau de bord [skip ci]"
done

# Envoi des commits vers GitHub
git push origin main

