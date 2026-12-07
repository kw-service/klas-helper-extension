#!/usr/bin/env bash

set -euo pipefail

required_variables=(
  CLIENT_ID
  CLIENT_SECRET
  REFRESH_TOKEN
  PUBLISHER_ID
  EXTENSION_ID
  EXTENSION_ZIP
)

for variable_name in "${required_variables[@]}"; do
  if [[ -z "${!variable_name:-}" ]]; then
    echo "Required environment variable is missing: ${variable_name}" >&2
    exit 1
  fi
done

if [[ ! -f "${EXTENSION_ZIP}" ]]; then
  echo "Extension package does not exist: ${EXTENSION_ZIP}" >&2
  exit 1
fi

token_response="$({
  curl --fail-with-body --silent --show-error \
    --request POST \
    --data-urlencode "client_id=${CLIENT_ID}" \
    --data-urlencode "client_secret=${CLIENT_SECRET}" \
    --data-urlencode "refresh_token=${REFRESH_TOKEN}" \
    --data-urlencode "grant_type=refresh_token" \
    https://oauth2.googleapis.com/token
} 2>&1)" || {
  echo "Failed to obtain a Chrome Web Store access token." >&2
  echo "${token_response}" >&2
  exit 1
}

access_token="$(jq -er '.access_token' <<<"${token_response}")"
echo "::add-mask::${access_token}"

item_path="publishers/${PUBLISHER_ID}/items/${EXTENSION_ID}"
upload_url="https://chromewebstore.googleapis.com/upload/v2/${item_path}:upload"
status_url="https://chromewebstore.googleapis.com/v2/${item_path}:fetchStatus"
publish_url="https://chromewebstore.googleapis.com/v2/${item_path}:publish"

echo "Uploading ${EXTENSION_ZIP} to Chrome Web Store API v2..."
upload_response="$(curl --fail-with-body --silent --show-error \
  --request POST \
  --header "Authorization: Bearer ${access_token}" \
  --header "Content-Type: application/zip" \
  --upload-file "${EXTENSION_ZIP}" \
  "${upload_url}")"

upload_state="$(jq -r '.uploadState // empty' <<<"${upload_response}")"

case "${upload_state}" in
  SUCCEEDED|UPLOAD_SUCCEEDED)
    ;;
  IN_PROGRESS|UPLOAD_IN_PROGRESS)
    echo "Upload is being processed; waiting for completion..."
    for _ in {1..30}; do
      status_response="$(curl --fail-with-body --silent --show-error \
        --header "Authorization: Bearer ${access_token}" \
        "${status_url}")"
      upload_state="$(jq -r '.lastAsyncUploadState // empty' <<<"${status_response}")"

      case "${upload_state}" in
        SUCCEEDED|UPLOAD_SUCCEEDED)
          break
          ;;
        FAILED|UPLOAD_FAILED|NOT_FOUND)
          echo "Chrome Web Store upload failed with state: ${upload_state}" >&2
          exit 1
          ;;
      esac

      sleep 10
    done

    if [[ "${upload_state}" != "SUCCEEDED" && "${upload_state}" != "UPLOAD_SUCCEEDED" ]]; then
      echo "Timed out waiting for Chrome Web Store upload processing." >&2
      exit 1
    fi
    ;;
  *)
    echo "Unexpected Chrome Web Store upload response:" >&2
    jq . <<<"${upload_response}" >&2
    exit 1
    ;;
esac

echo "Submitting the uploaded extension for review..."
publish_response="$(curl --fail-with-body --silent --show-error \
  --request POST \
  --header "Authorization: Bearer ${access_token}" \
  --header "Content-Type: application/json" \
  --data '{"blockOnWarnings":true}' \
  "${publish_url}")"

submission_state="$(jq -er '.state' <<<"${publish_response}")"
echo "Chrome Web Store submission state: ${submission_state}"
