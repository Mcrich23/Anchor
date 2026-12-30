#!/bin/sh
set -eu
cd "$(dirname "$0")/Anchor.swiftpm"
exec xcodebuild -scheme Anchor CODE_SIGN_ENTITLEMENTS="$PWD/../Anchor.entitlements" "$@"
