# This should only be called from start-server.sh and init-deploy.sh

echo "- Setting Sentry DSN for public files"

if [ -n "${SENTRY_DSN_STATUS_KEYMAN_COM+x}" ]; then
  echo "export const keymanStatusSentryDsn: string = '${SENTRY_DSN_STATUS_KEYMAN_COM}';" > ./public/src/KeymanStatusSentryDsn.ts
else
  echo "export const keymanStatusSentryDsn: string = null; // disabled" > ./public/src/KeymanStatusSentryDsn.ts
fi
