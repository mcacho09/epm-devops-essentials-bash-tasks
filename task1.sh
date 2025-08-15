#!/bin/bash
<<<<<<< HEAD
#file name variable
INPUT_FILE=$0

rm accounts_new.csv
domain="@abc.com"
while read -r col1, col2, col3,col4,col5; do
    
    #preparing the variables to Title format
    col3Tmp=( $col3 )
    col4Tmp=( $col4 )

    #control variable for similar names
    ocurrences=0
    ocurrences=grep -o "${str,,}" $0 | wc -l
    # if more than one occurrence , then add column 2 to the email
    if [ ocurrences -gt 1]
       email="${$col3:0:4,}${col4,,}${col2}${domain}"
    else   
       email="${$col3:0:4,}${col4,,}${domain}"
    fi 
    #write in the new file
    echo "$col1,$col2,${col3Tmp[@]^}],${col4Tmp[@]^}],$email," >> accounts_new.csv  

done < "$INPUT_FILE"
=======

echo "Hello World!"
>>>>>>> 70e52e72961ae1704da015ed690c99b8e2037a33
