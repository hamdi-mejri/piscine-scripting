import json

def merge_two(first_dict):
    second_dict = {}

    while True:
        key = input("key: ")
        if key == "exit":
            break
        
        # demander la valeur et convertir en int
        try:
            value = int(input("value: "))
        except ValueError:
            print("Please enter a valid integer for value.")
            continue
        
        # ajouter la clé/valeur dans second_dict
        second_dict[key] = value
    
    # fusionner les deux dictionnaires : la seconde écrase la première en cas de doublon de clé
    merged = first_dict.copy()
    merged.update(second_dict)

    # retourner le JSON sérialisé
    return json.dumps(merged)

   