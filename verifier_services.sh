#!/bin/bash

for nom in frontend database
do
    if [ "$(docker inspect -f '{{.State.Running}}' "$nom" 2>/dev/null)" = "true" ]; then
        echo "[OK] Le conteneur $nom fonctionne normalement."
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') [ALERTE] Le conteneur $nom est arrete." >> /var/log/examen_alertes.log
    fi
done
