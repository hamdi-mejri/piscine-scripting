import json

class User:
    def __init__(self, username='user', email='something@mail.com'):
        self.username = username
        self.email = email

def create_new_user(json_str):
    try:
        data = json.loads(json_str)
    except json.JSONDecodeError:
        return None  # entrée invalide

    if isinstance(data, dict) and 'username' in data and 'email' in data:
        return User(username=data['username'], email=data['email'])
    else:
        return None  # entrée invalide

def user_to_json(user):
    if user is None:
        return "{}"
    else:
        # transforme l'objet User en dict puis en JSON
        return json.dumps({"username": user.username, "email": user.email})
