#!/bin/bash

# Print the tag of the latest v2fly/v2ray-core release (e.g. v5.53.0).
# Uses gh so the request is authenticated (GITHUB_TOKEN in CI), and fails
# instead of printing an empty or "null" version when the API call goes wrong.

set -euo pipefail

VERSION=$(gh api repos/v2fly/v2ray-core/releases/latest --jq .tag_name)

if [[ ! "${VERSION}" =~ ^v[0-9]+(\.[0-9]+)+$ ]]; then
    echo "unexpected v2ray version: '${VERSION}'" >&2
    exit 1
fi

echo "${VERSION}"
