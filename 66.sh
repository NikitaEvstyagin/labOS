#Евстягин Никита Дмитриевич 11-208 №66
#Текст условия:
#Написать shell-процедуру, которая:
#1) вводит с терминала некоторое целое число;
#2) всем пользователям, работающим в данный момент в системе, посылает сообщение о среднем числе процессов у каждого пользователя;
#3) тем пользователям, у которых число процессов больше среднего, посылает второе сообщение с предупреждением, если число процессов у них отличается от среднего больше, чем заданное первым параметром число.


#!/bin/bash

# Проверка на наличие одного параметра
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <threshold>"
    exit 1
fi

threshold=$1

# Проверка, что параметр является целым числом
if ! [[ "$threshold" =~ ^[0-9]+$ ]]; then
    echo "Ошибка: введенные данные не соответствуют формату целого числа."
    exit 1
fi

# Получение списка пользователей, работающих в системе
users=$(who | cut -d' ' -f1 | sort | uniq)

# Подсчет числа процессов у каждого пользователя
declare -A user_process_count
for user in $users; do
    user_process_count[$user]=$(ps -u $user --no-headers | wc -l)
done

# Подсчет среднего числа процессов
sum=0
count=0
for user in ${!user_process_count[@]}; do
    sum=$((sum + user_process_count[$user]))
    count=$((count + 1))
done

average=$((sum / count))

# Отправка сообщений всем пользователям
for user in $users; do
    write $user <<< "Среднее количество процессов у пользователей: $average"

    user_processes=${user_process_count[$user]}
    diff=$((user_processes - average))
    if [ ${diff#-} -gt $threshold ]; then
        write $user <<< "Внимание: количество процессов ($user_processes) у вас отличается от среднего более чем на $threshold."
    fi

done

