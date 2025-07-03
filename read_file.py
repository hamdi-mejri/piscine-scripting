
#!/usr/bin/env python3

import json

def get_recipes(file_name):

    with open(file_name, 'r', encoding='utf-8') as f:
    
        data = json.load(f)

    recipes_dict = {
        recipe["title"]: {
            "ingredients": recipe["ingredients"],
            "people": recipe["people"]
        }
        for recipe in data
    }

    return recipes_dict