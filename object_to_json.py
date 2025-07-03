import json

class User:
    def __init__(self, username='user', email='something@mail.com'):
        self.username = username
        self.email = email

    def __eq__(self, other):
        if isinstance(other, User):
            return self.username == other.username and self.email == other.email
        return False

def create_new_user(data: dict) -> User:
    # Vérifie la validité du dict (présence de 'username' et 'email')
    if isinstance(data, dict) and 'username' in data and 'email' in data:
        return User(username=data['username'], email=data['email'])
    else:
        return User()  # utilisateur par défaut

def user_to_json(user: User) -> str:
    # Transforme l'objet User en dict pour la sérialisation JSON
    user_dict = {
        'username': user.username,
        'email': user.email
    }
    # Retourne la chaîne JSON
    return json.dumps(user_dict)
