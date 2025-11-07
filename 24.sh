#Евстягин Никита Дмитриевич 11-208 №24
#Текст условия:
#Написать shell-процедуру, которая:
#1) в заданном первым параметром каталоге находит все простые файлы, в которых содержатся заданные вторым и третьим параметрами символьные строки;
#2) в найденных файлах удаляет все повторяющиеся строки; выводит на экран имена всех полученных файлов.

#!/bin/bash

# Проверка на наличие трех параметров
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <directory> <string1> <string2>"
    exit 1
fi

directory=$1
string1=$2
string2=$3

# Проверка существования каталога
if [ ! -d "$directory" ]; then
    echo "Error: Directory '$directory' does not exist."
    exit 1
fi

# Поиск файлов, содержащие string1
found_files_with_string1=$(grep -rl "$string1" "$directory")

# Проверка, что найдены файлы, содержащие string1
if [ -z "$found_files_with_string1" ]; then
    echo "Нет файлов содержащие '$string1'."
    exit 0
fi

# Поиск файлов, содержащие string2
found_files=""
for file in $found_files_with_string1; do
    if grep -q "$string2" "$file"; then
        found_files="$found_files $file"
    fi
done


# Проверка, что файлы найдены
if [ -z "$found_files" ]; then
    echo "Нет файлов содержащие '$string1' и '$string2'."
    exit 0
fi

# Удаление повторяющихся строк в найденных файлах и вывод их имен
for file in $found_files; do
    # Создание временного файла для хранения уникальных строк
    tmp_file="${file}.tmp"
    
    # Удаление дубликатов с сохранением порядка строк
    cat -n "$file" | sort -k 2 -u | sort -k 1 | cut -f2- > "$tmp_file"
    
    # Замена оригинального файла временным файлом
    mv "$tmp_file" "$file"
    
    echo "$file"
done
