#!/usr/bin/env bash
# Sign the published unsigned hap with your own debug materials.
# The profile bundle name must be com.arter.zeehox.cast, and the profile must include this phone's UDID.
# Passwords are read from the environment and are not stored in this repository.
set -euo pipefail

IN=${1:?unsigned hap}
OUT=${2:?signed output hap}

: "${HAP_SIGN_TOOL:?path to hap-sign-tool.jar}"
: "${KEYSTORE:?path to your .p12}"
: "${ALIAS:?key alias in the keystore}"
: "${CERT:?debug certificate chain .cer}"
: "${PROFILE:?debug profile .p7b}"
: "${KEYSTORE_PWD:?keystore password}"
: "${KEY_PWD:?key password}"

java -jar "$HAP_SIGN_TOOL" sign-app \
  -keyAlias "$ALIAS" -signAlg SHA256withECDSA -mode localSign \
  -appCertFile "$CERT" \
  -profileFile "$PROFILE" \
  -inFile "$IN" \
  -outFile "$OUT" \
  -keystoreFile "$KEYSTORE" \
  -keyPwd "$KEY_PWD" -keystorePwd "$KEYSTORE_PWD" -signCode 1
