#!/bin/bash


function show_usage()
{
    printf "$0 : \n [-h : Help] \n [-V : verrouiller compte utilisateur] \n [-v : Auteurs && Version ] \n [-d : deverrouiller compte utilisateur] \n [-M : Modifier repertoire Utilisateur] \n [-m : Menu textuelle] \n [-g : Menu Graphique] \n" 1>&2; exit 1;
}

function verrouiller()
{
    echo "Donner le nom de l'utilisateur a verrouiller :"
    read -r user
    echo "$user" >> liste_user_v.txt
    sudo passwd -l "$user"
}


function deverrouiller()
{
    echo "Donner le nom de l'utilisateur a deverrouiller :"
    read -r user
    grep -vxF -- "$user" liste_user_v.txt > temp.txt
    
    mv temp.txt liste_user_v.txt

    sudo passwd -u "$user"
}




function modifier()
{
    echo "Donner le nom de l'utilisateur a modifier le repertoire :"
    read -r user
    echo "Donner le nouveau repertoire de l'utilisateur:"
    read -r dir
    sudo usermod -m -d "$dir" "$user"
}


function verrouiller_g()
{
    
        user=$(dialog --clear \
                --title "Verrouiller" \
                --inputbox "Entrer le nom de l'utilisateur :" 8 40 \
                2>&1 1>&3)
        
        

        echo "$user" >> liste_user_v.txt
        sudo passwd -l "$user"

        dialog --title "Verrouiller " \
                    --no-collapse \
                    --msgbox "l'utilisateur $user est verrouillé" 20 150

                    if [[ $? -eq $DIALOG_OK ]]; then
                    menu_graphique
                    fi
}

function deverrouiller_g()
{
    
    user=$(dialog --clear \
                --title "Deverroulier" \
                --inputbox "Entrer le nom de l'utilisateur :" 8 40 \
                2>&1 1>&3)

    grep -vxF -- "$user" liste_user_v.txt > temp.txt
    
    mv temp.txt liste_user_v.txt

    sudo passwd -u "$user"


    dialog --title "Deverrouiller " \
                --no-collapse \
                --msgbox "l'utilisateur $user est deverrouillé" 20 150

                if [[ $? -eq $DIALOG_OK ]]; then
                menu_graphique
                fi
}

function modifier_g()
{
    user=$(dialog --clear \
                --title "Modifier" \
                --inputbox "Entrer le nom de l'utilisateur :" 8 40 \
                2>&1 1>&3)

    rep=$(dialog --clear \
                --title "Repertoire" \
                --inputbox "Entrer le nom nouvelle repertoire pour l'utilisateur $user :" 8 40 \
                2>&1 1>&3)

    sudo usermod -m -d "$rep" "$user"

    dialog --title "Modifier " \
                --no-collapse \
                --msgbox "le repertoire personel de $user est maintenant $rep " 20 150

                if [[ $? -eq $DIALOG_OK ]]; then
                menu_graphique
                fi
}