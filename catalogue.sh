source ./common.sh

checkroot

dnf module disable nodejs -y &>> $logs_file
dnf module enable nodejs:24 -y &>> $logs_file
dnf install nodejs -y &>> $logs_file
validate $? "Installing NodeJS Version $(node -v)"

id roboshop &>> $logs_file
if [ $? -ne 0 ]; then
useradd --system --home /app --shell /sbin/nologin --comment "roboshop system user" roboshop
validate $? "Creating Roboshop system user"
else
echo -e "System User roboshop already exists..${Y}SKIPPING${N}"
fi

rm -rf /app
validate $? "Removing existing app directory"

mkdir  -p /app
validate $? "Creating app directory"

curl -L -o /tmp/catalogue.zip https://raw.githubusercontent.com/daws-92s/roboshop-documentation/refs/heads/main/artifacts/catalogue-v4.zip &>> $logs_file
validate $? "Downloading catalogue zip file"

cd /app
unzip /tmp/catalogue.zip &>> $logs_file
validate $? "Extracting catalogue zip file"

npm install &>> $logs_file
validate $? "Installing NodeJS dependencies"

sed -i "s/DOMAIN_NAME/$domain_name/g" "$script_dir/catalogue.service"
cp "$script_dir/catalogue.service" /etc/systemd/system/catalogue.service

systemctl daemon-reload &>> $logs_file
systemctl enable catalogue &>> $logs_file
systemctl start catalogue &>> $logs_file
validate $? "Enable and Starting catalogue service"

cp $script_dir/mongo.repo /etc/yum.repos.d/mongo.repo

dnf install mongodb-mongosh -y &>> $logs_file
validate $? "Installing MongoDB Shell"

product_count=$(mongosh --host "mongodb.$domain_name" --quiet --eval 'db.getSiblingDB("catalogue").products.countDocuments()' 2>> $logs_file)
validate $? "Connecting to MongoDB"

echo "$domain_name"

if [ "$product_count" -eq 0 ]; then
mongosh --host "mongodb.$domain.name" </app/db/master-data.js &>> $logs_file
validate $? "Loading Products"
else
echo -e "$(timestamp) [INFO] Products data already exists in catalogue database..${Y}SKIPPING${N}"
fi

systemctl restart catalogue
validate $? "Restarting catalogue service"

totaltime

echo "$script_dir"