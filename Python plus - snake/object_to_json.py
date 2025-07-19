import json

class User:
    def __init__(self, username='user', email='something@mail.com'):
        self.username = username
        self.email = email

def create_new_user(registration_json) :
    try:
        data = json.loads(registration_json)
        if 'username' in data and 'email' in data:
            return User(data['username'], data['email'])
        else:
            return User()
    except json.JSONDecodeError:
        return User()


def user_to_json(user) :
    return json.dumps(user.__dict__)