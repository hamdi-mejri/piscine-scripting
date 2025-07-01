def clean_list(shopping_list):
    if not shopping_list:
        return []
    
    # Vérifie la présence de "milk" (insensible à la casse et aux espaces)
    if not any(item.strip().lower() == "milk" for item in shopping_list):
        shopping_list.append("milk")
    
    for i in range(len(shopping_list)):
        shopping_list[i] = shopping_list[i].strip()
        shopping_list[i] = shopping_list[i].capitalize()
        shopping_list[i] = f"{i+1}/ {shopping_list[i]}"
    
    return shopping_list

   
       
  