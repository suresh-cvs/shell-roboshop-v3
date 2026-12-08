#!/bin/bash

user_id=$(id -u)
logs_folder="/var/log/roboshop"
logs_file="${logs_folder}/${0}.log"
domain_name="devopssuresh.shop"
script_dir=$(dirname "$(realpath "$0")")

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

timestamp(){
    date "+%F %T"
}

checkroot(){
if [ $user_id -ne 0 ]; then
echo "Run the script as root user, Please run the script as root user....."
exit 1
fi
}

mkdir -p $logs_folder

echo "$(timestamp) [INFO] ====Script started execution====" | tee -a $logs_file

validate(){
    if [ $1 -ne 0 ]; then
    echo -e "$(timestamp) [ERROR] ${2}..${R}FAILED${N}" | tee -a $logs_file
    exit 1
    else
    echo -e "$(timestamp) [INFO] ${2}..${G}SUCCESS${N}" | tee -a $logs_file
    fi
}

totaltime(){
echo "====Script started execution at $(timestamp)" | tee -a $logs_file
echo "$(timestamp) [INFO] Script Completed execution" | tee -a $logs_file
}
