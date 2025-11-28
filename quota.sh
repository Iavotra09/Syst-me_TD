#!/bin/bash

#Activation des quotas pour /home via terminal
sudo nano /etc/fstab  -->   /dev/sda1  /home  ext4  defaults,userquota   0  2
sudo mount -o remount /home
sudo quotacheck -cum /home
sudo quotaon /home
sudo edquota -u user  --> soft=500 et hard=700
sudo edquota -t       --> 7j et 7j

#Création des partions via terminal (s'ils n'existent pas)
sudo fdisk /dev/sdc           #Créaation
sudo mkfs.ext4 /dev/sdc1      #Système dse fichier
sudo mkdir /data              #Point de montage

sudo nano /etc/fstab  -->  /dev/sdc1  /data  ext4  defaults,userquota,grpquota   0  2
sudo mount -o remount /data
sudo quotacheck -cugm /data
sudo quotaon /data

#Script de vérification
admin="admin@adress.com"

repquota -u /home | tail -n +6 | while read user blocks soft hard grace _; do
    if[ "$soft"!= "-" ] && [ "blocks" -gt "$soft" ]; then
        echo "QVous avez dépassé le quota sur /home" | mail -s "Alerte quota" "$user"
        echo "L'utilisateur $user a dépassé le quota sur /home" | mail -s "Alerte quota" "$admin"
    fi
done

repquota -u /data | tail -n +6 | while read user blocks soft hard grace _; do
    if[ "$soft"!= "-" ] && [ "blocks" -gt "$soft" ]; then
        echo "Vous avez dépassé le quota sur /data" | mail -s "Alerte quota" "$user"
        echo "L'utilisateur $user a dépassé le quota sur /data" | mail -s "Alerte quota" "$admin"
    fi
done

sudo crontab -e --> 0 7 * * 1 ~/quota.sh  #exétion une fois par semaine à 7h par exemple