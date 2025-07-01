def clean_list(shopping_list):
    
  for  i in range(len(shopping_list)):
    
      shopping_list[i]=shopping_list[i].strip()
      shopping_list[i]=shopping_list[i].capitalize()
      shopping_list[i]=str(i+1)+"/ "+shopping_list[i]
    
  
  if not shopping_list:
      return []
  elif "milk" not in shopping_list:
      shopping_list.insert(len(shopping_list), "milk") 
  
  return shopping_list
    


    

   
       
  