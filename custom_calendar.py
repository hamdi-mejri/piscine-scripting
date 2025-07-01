calendar = {
    1: "Monday",
    2: "Tuesday",
    3: "Wednesday",
    4: "Thursday",
    5: "Friday",
    6: "Saturday",
    7: "Sunday"
}

def day_from_number(day_number):
    # On accepte 1 à 7 inclus
    return calendar.get(day_number)
    
def day_to_number(day):
    # On vérifie d’abord que le jour est bien dans les valeurs
    if day not in calendar.values():
        return None
    # Puis on inverse la recherche
    for num, name in calendar.items():
        if name == day:
            return num
