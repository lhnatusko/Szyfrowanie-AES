#!/bin/bash

INPUT_FILE="/tmp/test_file.txt"
ENCRYPTED_FILE="/tmp/test_file.aes"
DECRYPTED_FILE="/tmp/decrypted_file.txt"
PASSWORD="haslo"

mkdir -p "$(dirname "$INPUT_FILE")"
echo "To jest tajna wiadomosc, ktora chcemy zaszyfrowac." > "$INPUT_FILE"

echo "--- Szyfrowanie ---"
openssl enc -aes-256-cbc -salt -iter 10000 -in "$INPUT_FILE" -out "$ENCRYPTED_FILE" -pass pass:"$PASSWORD"

if [ $? -eq 0 ]; then
    echo "Plik '$INPUT_FILE' zaszyfrowano do '$ENCRYPTED_FILE'."
else
    echo "Blad podczas szyfrowania."
fi