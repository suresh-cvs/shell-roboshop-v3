source ./common.sh

checkroot

dnf module enable mysql:8.4 -y &>> $logs_file
dnf install mysql-server -y &>> $logs_file
validate $? "Installing MySQL"

systemctl enable mysqld &>> $logs_file
systemctl start mysqld
validate $? "Enable and Starting MySQL"

mysql_secure_installation --set-root-pass RoboShop@1
validate $? "Setting MySQL root password"

totaltime