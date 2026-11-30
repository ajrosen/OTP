#!/bin/bash

# shellcheck disable=2154

export PATH=/bin:/usr/bin

KEY=$(sqlite3 "${OTP}" "select replace(otpauth,' ','%20') from totp where secret_key = '${1}'")

${QRENCODE} -o - "${KEY}" > "${alfred_workflow_cache}/qr.png"
echo -n "${alfred_workflow_cache}/qr.png"
