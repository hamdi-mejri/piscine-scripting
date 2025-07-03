import json

class User:
    def __init__(self, username='user', email='something@mail.com'):
        self.username = username
        self.email = email

    # Pour que la comparaison (==) fonctionne dans les tests
    def __eq__(self, other):
        if not isinstance(other, User):
            return False
        return self.username == other.username and self.email == other.email

def create_new_user(json_str):
    try:
        data = json.loads(json_str)
    except json.JSONDecodeError:
        return User()  # Par défaut si JSON invalide

    if isinstance(data, dict) and 'username' in data and 'email' in data:
        return User(username=data['username'], email=data['email'])
    else:
        return User()  # Par défaut si dict invalide

def user_to_json(user):
    return json.dumps({"username": user.username, "email": user.email})
