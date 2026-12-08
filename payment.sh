app_name=payment
source ./common.sh
checkroot

app_setup
python_setup
systemd_setup

restart
totaltime