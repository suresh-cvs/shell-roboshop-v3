#!/bin/bash
source ./common.sh
checkroot

dnf module disable nginx -y &>> $logs_file
dnf module enable nginx:1.26 -y &>> $logs_file
dnf install nginx -y &>> $logs_file
validate $? "Installing Nginx"

systemctl enable nginx &>> $logs_file
systemctl start nginx &>> $logs_file
validate $? "Enable and Starting Nginx service"

rm -rf /usr/share/nginx/html/*
validate $? "Removing default Nginx html content"

curl -L -o /tmp/frontend.zip https://raw.githubusercontent.com/daws-92s/roboshop-documentation/refs/heads/main/artifacts/frontend-v4.zip
cd /usr/share/nginx/html &>> $logs_file
unzip /tmp/frontend.zip &>> $logs_file
validate $? "Downloading and Unzipping frontend zip file"

sed -i "s/DOMAIN_NAME/$domain_name/g" "$script_dir/roboshop.conf"
cp "$script_dir/roboshop.conf" /etc/nginx/default.d/roboshop.conf
validate $? "Copying roboshop config"

nginx -t &>> $logs_file
validate $? "Nginx configuration"

systemctl restart nginx
validate $? "Restarting Nginx service"

totaltime