#!bin/bash

echo 'Введите путь к файлу:'
read path
echo 'Введите номер строки:'
read line_number
echo 'Введите строку для замены:'
read new_text

cd ..

# количество строк в файле
max_len=$(wc -l < "$path")

# Проверка исключений: существование файла, корректный номер строки
if ! [ -f "$path" ];
then
    echo "файла не сушествует"
    exit 1
elif [ "$max_len" -lt "$line_number" ] || [ "$line_number" -le 0 ];
then
    echo "Некоректный номер строки"
    exit 1
fi

# Изменение txt файла
sed -i '' "${line_number}s/.*/$new_text/" "$path"

file_size=$(wc -c < "$path")
file_sha256=$(shasum -a 256 < "$path")
current_date=$(date +%Y-%m-%d)
current_time=$(date +%H:%M)
# Запись в логи
echo $( "$path - $file_size - $current_date $current_time - $file_sha256 sha256" ) >> papka1/files.log
