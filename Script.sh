#!/bin/sh

#clean the data
perl -0777 -pe 's/\n(?!\d+,)/ /g' tmdb-movies.csv | \
perl -pe 's/\"(.*?)\"/ "\"" . ($1 =~ s!,!-!gr) . "\"" /ge' | \
sed -E ':a; s/,,/,placeholder,/g; ta; s/,$/,placeholder/' | \
tail -n +2 > clean-movies.csv
#Task 1
awk -F',' 'BEGIN {OFS=","} NR>1 {
    split($16, a, "/");
    $16 = sprintf("%s-%02d-%02d", $19, a[1], a[2]); 
    print $0
}' clean-movies.csv > temp.csv && mv temp.csv clean-movies.csv
sort -r -t "," -k 16 clean-movies.csv > task1.csv
cut -f 6,16 -d "," task1.csv > temp.csv
head temp.csv
echo
#Task 2
echo Movies with rating above 7.5:
csvgrep -c 4 -r "^(7\.[5-9]|[8-9]\.[0-9]|10)$" clean-movies.csv > task2.csv
cut -f 6,18 -d "," task2.csv > temp.csv
head temp.csv
echo
#Task 3
sort -n -t "," -k 5 clean-movies.csv > task3.csv
cut -f 5,6 -d "," task3.csv > temp.csv
echo Lowest revenue movie:
head -n 1 temp.csv
echo
echo Highest revenue movie:
tail -n 1 temp.csv
echo
#Task 4
echo Revenue summary of all movies:
cut -f 5 -d "," clean-movies.csv | paste -s -d "+" | bc
echo
#Task 5
echo Top 10 movies with the highest revenue:
sort -nr -t "," -k 5 clean-movies.csv | cut -d "," -f 5,6 | head
echo
#Task 6
echo The director with the most movies:
cut -f 9 -d "," clean-movies.csv | tr "|" "\n" | sort | uniq -c | sort -nr | head -n 3
echo
echo The actor/actress play in the most movies:
cut -f 7 -d "," clean-movies.csv | tr "|" "\n" | sort | uniq -c | sort -nr | head -n 3
echo
#Task 7
echo Movie genres summary overview:
cut -f 14 -d "," clean-movies.csv | tr "|" "\n" | sort | uniq -c | sort -nr


