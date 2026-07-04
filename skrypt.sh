#!/bin/bash

if [ "$1" == "--date" ]; then
    date
elif [ "$1" == "--logs" ]; then
    count=100
    if [ -n "$2" ] && [[ "$2" =~ ^[0-9]+$ ]]; then
        count=$2
    fi

    for ((i=1; i<=count; i++)); do
        filename="log${i}.txt"
        echo "Nazwa pliku: $filename" > "$filename"
        echo "Skrypt: $0" >> "$filename"
        echo "Data: $(date)" >> "$filename"
    done
elif [ "$1" == "--init" ]; then
    echo "inicjalizacja"
    # Pobieranie adresu URL aktualnego repozytorium
    REPO_URL=$(git remote get-url origin 2>/dev/null)
    if [ -n "$REPO_URL" ]; then
        git clone "$REPO_URL" .
    else
        echo "blad - nie znaleziono repozytorium"
    fi
    
    # Dodanie bieżącego katalogu do PATH w .bashrc (jeśli jeszcze go tam nie ma)
    CURRENT_DIR=$(pwd)
    if [[ ":$PATH:" != *":$CURRENT_DIR:"* ]]; then
        echo "export PATH=\$PATH:$CURRENT_DIR" >> ~/.bashrc
        echo "katalog $CURRENT_DIR dodany do PATH. Uruchom 'source ~/.bashrc', aby odświeżyć."
    fi
    echo "bład"
fi
elif [ "$1" == "--error" ] || [ "$1" == "-e" ]; then
    count=100
    if [ -n "$2" ] && [[ "$2" =~ ^[0-9]+$ ]]; then
        count=$2
    fi
    
    for ((i=1; i<=count; i++)); do
        mkdir -p "error${i}"
        filename="error${i}/error${i}.txt"
        
        echo "Nazwa pliku: error${i}.txt" > "$filename"
        echo "Skrypt: $0" >> "$filename"
        echo "Data: $(date)" >> "$filename"
    done
