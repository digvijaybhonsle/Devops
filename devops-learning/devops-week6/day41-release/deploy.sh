#!/usr/bin/env bash

set -euo pipefail

VERSION="${1:?Usage: ./deploy.sh VERSION [ENVIRONMENT]}"
ENVIRONMENT="${2:-staging}"

case "$ENVIRONMENT" in
  staging|production)
    ;;
  *)
    echo "Invalid environment: $ENVIRONMENT"
    exit 1
    ;;
esac

case "$VERSION" in
  1.0.0|1.1.0)
    ;;
  *)
    echo "Version is not approved: $VERSION"
    exit 1
    ;;
esac

echo "Deploying $VERSION to $ENVIRONMENT"
