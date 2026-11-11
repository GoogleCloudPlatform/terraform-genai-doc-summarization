#!/bin/bash
# Copyright 2023 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
set -e

export PROJECT_ID="${PROJECT_ID:-velociraptor-16p1-test-15}"
export TF_PLAN_STORAGE_BUCKET="${TF_PLAN_STORAGE_BUCKET:-${PROJECT_ID}-tf}"
export TERRAFORM_IMAGE="${TERRAFORM_IMAGE:-hashicorp/terraform:1.9}"
export PREFIX="${PREFIX:-terraform/${PROJECT_ID}}"

DESTROY=""
operands=()
while (( ${#} > 0 )); do
  case "${1}" in
    ( '--destroy' | '-d' ) DESTROY='-destroy' ;;      # Handles --destroy
    ( '--' ) operands+=( "${@:2}" ); break ;;         # End of options
    ( '-'?* ) ;;                                      # Discard non-valid options
    ( * ) operands+=( "${1}" )                        # Handles operands
  esac
  shift
done

gcloud config set project "${PROJECT_ID}"
if [[ -n "${GCLOUD_AUTH_ACCOUNT:-}" ]]; then
  gcloud --quiet auth login "${GCLOUD_AUTH_ACCOUNT}" --no-launch-browser
fi
gcloud services enable cloudresourcemanager.googleapis.com

# Pass the short-lived OAuth token via an inherited environment variable Name
# (-e GOOGLE_OAUTH_ACCESS_TOKEN) rather than CLI arguments so the token never
# appears in process command-line listings.
GOOGLE_OAUTH_ACCESS_TOKEN="$(gcloud auth print-access-token)"
export GOOGLE_OAUTH_ACCESS_TOKEN
trap 'unset GOOGLE_OAUTH_ACCESS_TOKEN' EXIT

sudo --preserve-env=GOOGLE_OAUTH_ACCESS_TOKEN docker run \
  --rm \
  -w /app \
  -v "$(pwd)":/app \
  -e GOOGLE_OAUTH_ACCESS_TOKEN \
  "${TERRAFORM_IMAGE}" \
  init \
  -upgrade \
  -reconfigure \
  -backend-config="bucket=${TF_PLAN_STORAGE_BUCKET}" \
  -backend-config="prefix=${PREFIX}"

GOOGLE_OAUTH_ACCESS_TOKEN="$(gcloud auth print-access-token)"
export GOOGLE_OAUTH_ACCESS_TOKEN

apply_args=(
  apply
  --auto-approve
  -var "project_id=${PROJECT_ID}"
)
if [[ -n "${DESTROY}" ]]; then
  apply_args+=( "${DESTROY}" )
fi

sudo --preserve-env=GOOGLE_OAUTH_ACCESS_TOKEN docker run \
  --rm \
  -w /app \
  -v "$(pwd)":/app \
  -e GOOGLE_OAUTH_ACCESS_TOKEN \
  "${TERRAFORM_IMAGE}" \
  "${apply_args[@]}"
