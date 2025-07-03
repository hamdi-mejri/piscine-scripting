import json

class User:
    username = 'user'
    email = 'something@mail.com'

def create_new_user(data: dict) -> User:
    # Vérifier que les clés 'username' et 'email' sont dans le dictionnaire
    if 'username' in data and 'email' in data:
        user = User()                # Créer un nouvel objet User
        user.username = data['username']  # Modifier l'attribut username
        user.email = data['email']        # Modifier l'attribut email
        return user
    else:
        # Retourner l'utilisateur par défaut
        return User()

def user_to_json(user: User) -> str:
    # Construire un dictionnaire à partir de l'objet User
    user_dict = {
        "username": user.username,
        "email": user.email
    }
    # Convertir ce dictionnaire en chaîne JSON
    return json.dumps(user_dict)
