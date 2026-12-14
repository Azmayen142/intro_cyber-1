#!/bin/bash

#This script creates multiple users based on an array of usernames.
#
# username array
usernames=("Tj" "Daneo" "Gia")

#create the users by looping through the array
for username in "${username[@]}"
do 
 sudo rm -rf "/home/$username"

 sudo userdel "$username"

 sudo useradd -m "$username"
done
#This script creates the homework and project directories
 sudo mkdir /home/Daneo/homework
 sudo mkdir /home/Tj/homework
 sudo mkdir /home/Gia/homework
 sudo mkdir /home/Daneo/projects
 sudo mkdir /home/Tj/projects
 sudo mkdir /home/Gia/projects
 # This script creates a file within the homework directory called homework1 that contains the line my Answers
 sudo touch /home/Daneo/homework/homework1
 echo "My answer" > /home/Tj/homework/homework1
 ln /home/Daneo/homeowork/homework1/home/Tj/homeowork/homework1
 ln -s /home/Daneo/homework/homework1/home/Gia/homework/homework1
 cat /home/Tj/homework/homework1
 cat /home/Gia/homework/homework1
 cat /home/Daneo/homework/homework1
 echo "succesfully created users"
 echo "succesfully creates file homework1"