import json

class User:
    def __init__(self, username="default", email="default@email.com"):
        self.username = username
        self.email = email

def create_new_user(user_dict):
    if isinstance(user_dict, dict) and 'username' in user_dict and 'email' in user_dict:
        return User(username=user_dict['username'], email=user_dict['email'])
    return User()

def user_to_json(user):
    if not isinstance(user, User):
        raise ValueError("Input must be a User object")
    user_dict = {'username': user.username, 'email': user.email}
    return json.dumps(user_dict)