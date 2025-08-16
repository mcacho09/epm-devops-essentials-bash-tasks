#!/bin/bash
echo "Starting..."
#assigning the given file, new file variable name, domain, and checking the file
csv_file="$1"
new_file="accounts_new.csv"
echo > $new_file
domain="@abc.com"
if [[ ! -r "$csv_file" ]]; then
    echo "Error: File '$1' is not readable."
    exit 1
fi

#control variable for header
header_control=0
while IFS=',' read -r id location_id name title email department; do
if [ $header_control -eq 0 ]; then
#for header only
    if [ ! -f "$new_file" ]; then
       echo "$id,$location_id,$name,$title,$email,$department" > $new_file
    else
       rm $new_file
       echo "$id,$location_id,$name,$title,$email,$department" > $new_file
    fi
    header_control=2
else 
    if [ $header_control -eq 2 ] && [[ -n "$id" ]]; then    
    #for records only, taking the first char from the name , taking the last name for the email,  converting name to lowercase for search 
        nameTmp=( ${name:0:1} )
        last_name=$(echo "$name" | cut -d' ' -f2 )
        lowcname="${name,,}"  
        #to search the name for ocurrences
        ocurrences=$(grep -o -i -w "$lowcname" "$csv_file" | wc -l)        
       
        # if more than one occurrence , then add column 2 to the email
        if [ $ocurrences -gt 1 ]; then   
        #if more than one found .. add the location_id to the email address         
            emailtmp="${nameTmp,,}${last_name,,}${location_id}${domain}"                                
        else               
            emailtmp="${nameTmp,,}${last_name,,}${domain}"  
            if [ -f "$new_file" ]; then
                emailocurrences=$(grep -o -i -w "$emailtmp" "$new_file" | wc -l) 
                #checking if the email exists add the location_id to the email address
                if [ $emailocurrences -ge 1 ]; then               
                    emailtmp="${nameTmp,,}${last_name,,}${location_id}${domain}"
                fi
            fi   
                  
        fi 
        #wrie the record in the new file        
        upcname=$(echo "$name" | sed -r 's/\<./\U&/g')
        upctitle=$(echo "$title" | sed -r 's/\<./\U&/g')
        upcdepartment=$(echo "$department" | sed -r 's/\<./\U&/g')
        #upcname="${name[@]^}"
        #$(echo "$name" |sed -E 's/(_|-)([a-zA-Z])/\U\2/g')        
        echo "$id,$location_id,$upcname,$upctitle,$emailtmp,$upcdepartment" >> $new_file
    fi  
    header_control=2
fi    
done < "$csv_file"
echo "Completed..."