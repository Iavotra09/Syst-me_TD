#!/bin/bash

#CGI ne peut pas exécuter de commande en sudo donc on le fait via terminal
#sudo mkdir /var/www/html/listeDeb (accessible par http)
#sudo cp /var/cache/apt/archives/*.deb /var/www/html/listeDeb

echo -e "Content-type: text/html\n\n"
echo "<html>"
echo "<head><title>Téléchargement de paquet</title></head>"
echo "<body>" 
echo "<meta charset=\"UTF-8\">"
echo "<h1>Liste des paquets disponibles</h1>"
echo "<h2>Appuyez sur un paquet pour l'installer.</h2>"
echo "<ul>" #conserve la mise-en-forme originale d'un texte

ls /var/www/html/listeDeb | while read fichier; do
    echo "<li><a href=\"/listeDeb/$fichier\" download>$fichier</a></li>"
done

echo "</ul>"
echo "</body>"
echo "</html>"

#Installation: sudo dpkg -i paquet.deb
#Dépendances: sudo dpkg -i *.deb et sudo apt -f install