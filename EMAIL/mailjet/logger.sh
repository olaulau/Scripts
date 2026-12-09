#! /bin/bash

## debug logging
LOGFILE="/tmp/mails.log"

#echo "" >> $LOGFILE
#echo " ------------------------------------------ " >> $LOGFILE
#echo "" >> $LOGFILE
#echo `date` >> $LOGFILE
#echo "$1" >> $LOGFILE
#echo "$2" >> $LOGFILE
#echo "$3" >> $LOGFILE
#exit

/usr/lib/zabbix/alertscripts/mailjet.sh "$1" "$2" "$3" >> $LOGFILE 2>&1

