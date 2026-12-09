#! /bin/bash

cd "$(dirname "$(realpath "$0")")"

## config
SMTP_HOST="in-v3.mailjet.com"
SMTP_PORT="587"
SMTP_USER=""
SMTP_PASSWORD=""
ENCODING="quoted-printable"

SENDER=""
RECIPIENT=$1
REPLY_TO=""

SUBJECT=$2
BODY=$3
#echo "$BODY"
#exit
#BODY="test"


## send
BODY=`echo "$BODY" | iconv -t ISO-8859-15 -f UTF-8`
#echo "$BODY"
#exit;

cd "$(dirname "$(readlink -f "$0")")"

./smtp-cli --verbose \
--host="$SMTP_HOST" --port=$SMTP_PORT --text-encoding $ENCODING \
--enable-auth --user "$SMTP_USER" --pass "$SMTP_PASSWORD" \
--from "$SENDER" --to "$RECIPIENT" \
--subject "$SUBJECT" --body-plain "$BODY"

exit 0
