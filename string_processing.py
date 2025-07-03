#!/usr/bin/env python3
import re



def tokenize(sentence):
    
    
   
    sentence = re.sub(r'[^a-zA-Z0-9]', ' ', sentence)

    Text=sentence.lower()
    words = Text.split()
    return words
    