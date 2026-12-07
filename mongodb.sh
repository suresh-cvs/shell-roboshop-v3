source ./ common.sh

checkroot

cp mongo.repo /etc/yum.repos.d/mongo.repo
validate $? "Adding MongoDB repo"

dnf install mongodb-org -y &>> $logs_file
validate $? "Installing MongoDB"

systemctl enable mongod &>> $logs_file
systemctl start mongod &>> $logs_file
validate $? "Enable and Starting MongoDB"

sed -i 's/127.0.0.1/0.0.0.0/' /etc/mongod.conf
validate $? "Updating Remote connection in MongoDB config file"

systemctl restart mongod &>> $logs_file
validate $? "Restarting MongoDB service"

totaltime

