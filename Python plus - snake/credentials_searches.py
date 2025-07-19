#!/usr/bin/env python3



import json
import os

def credentials_search():
    keys_to_find = {"password", "secret"}
    found = {}

    # Vérifier si logs.json existe
    if not os.path.isfile("logs.json"):
        return

    # Lire et valider le fichier JSON
    try:
        with open("logs.json", "r", encoding="utf-8") as f:
            content = f.read()
            if not content.strip():
                return  # fichier vide
            data = json.loads(content)
    except (json.JSONDecodeError, FileNotFoundError):
        return

    # Fonction récursive pour parcourir les données
    def search_keys(obj):
        if isinstance(obj, dict):
            for key, value in obj.items():
                if key in keys_to_find and key not in found:
                    found[key] = value
                search_keys(value)
        elif isinstance(obj, list):
            for item in obj:
                search_keys(item)

    search_keys(data)

    # Écriture du fichier credentials.json si on a trouvé au moins un des deux
    if found:
        with open("credentials.json", "w", encoding="utf-8") as f:
            json.dump(found, f, indent=4)
