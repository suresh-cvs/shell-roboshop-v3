app_name=catalogue

source ./common.sh
echo "$domain_name"
checkroot

app_setup

nodejs_setup

systemd_setup

cp $script_dir/mongo.repo /etc/yum.repos.d/mongo.repo

dnf install mongodb-mongosh -y &>> $logs_file
validate $? "Installing MongoDB Shell"

product_count=$(mongosh --host "mongodb.$domain_name" --quiet --eval 'db.getSiblingDB("catalogue").products.countDocuments()' 2>> $logs_file)
validate $? "Connecting to MongoDB"

if [ "$product_count" -eq 0 ]; then
mongosh --host "mongodb.$domain.name" </app/db/master-data.js &>> $logs_file
validate $? "Loading Products"
else
echo -e "$(timestamp) [INFO] Products data already exists in catalogue database..${Y}SKIPPING${N}"
fi

restart
totaltime

echo "$script_dir"