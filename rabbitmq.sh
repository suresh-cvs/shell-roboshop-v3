source ./common.sh

checkroot


cp rabbitmq.repo /etc/yum.repos.d/rabbitmq.repo
validate $? "Adding RabbitMQ repo"

dnf install erlang rabbitmq-server -y &>> $logs_file
validate $? "Installing RabbitMQ server"

systemctl enable rabbitmq-server &>> $logs_file
systemctl start rabbitmq-server &>> $logs_file
validate $? "Enable and Starting RabbitMQ server"

sudo rabbitmqctl list_users | grep -qw  "roboshop"
if [ $? -ne 0 ]; then
rabbitmqctl add_user roboshop roboshop123 &>> $logs_file
validate $? "Creating RabbitMQ user for Roboshop"
else
echo -e "$(timestamp) [INFO] RabbitMQ user for Roboshop already exists..${Y}SKIPPING${N}" | tee -a $logs_file
fi
rabbitmqctl set_permissions -p / roboshop ".*" ".*" ".*" &>> $logs_file
validate $? "Setting permissions forRabbitMQ user for Roboshop"

totaltime