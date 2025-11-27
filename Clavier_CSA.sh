#!/bin/bash

FILE="$HOME/.config/hypr/input.conf"

# Vérifier l'existence du fichier
if [[ ! -f "$FILE" ]]; then
    echo "Erreur : fichier introuvable : $FILE"
    exit 1
fi

# Ne pas ajouter la ligne si elle existe déjà
if grep -q "^\s*kb_variant\s*=" "$FILE"; then
    echo "La ligne 'kb_variant' existe déjà, aucune action effectuée."
    exit 0
fi

# Insérer la ligne juste après 'kb_layout = ca'
sed -i '/^\s*kb_layout\s*=\s*ca\s*$/a\  kb_variant = multix' "$FILE"

echo "Ligne ajoutée avec succès."
