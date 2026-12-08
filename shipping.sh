app_name=shipping
source ./common.sh
checkroot

app_setup
java_setup
systemd_setup

restart
totaltime