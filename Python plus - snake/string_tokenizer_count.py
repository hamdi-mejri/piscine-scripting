import string

def tokenizer_counter(text):
    # Supprimer la ponctuation
    translator = str.maketrans('', '', string.punctuation)
    cleaned_text = text.translate(translator)

    # Convertir en minuscules
    cleaned_text = cleaned_text.lower()

    # Découper la chaîne en mots
    words = cleaned_text.split()

    # Compter les mots
    word_count = {}
    for word in words:
        word_count[word] = word_count.get(word, 0) + 1

    # Retourner le dictionnaire trié par ordre alphabétique
    return dict(sorted(word_count.items()))
