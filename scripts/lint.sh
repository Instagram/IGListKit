#!/bin/bash
# Copyright (c) Meta Platforms, Inc. and affiliates.
#
# This source code is licensed under the MIT license found in the
# LICENSE file in the root directory of this source tree.

# Adds support for Apple Silicon brew directory
if test -d "/opt/homebrew/bin/"; then
  PATH="/opt/homebrew/bin/:${PATH}"
  export PATH
fi

# Make sure bash executes from the same directory as the script
cd "$(cd -P -- "$(dirname -- "$0")" && pwd -P)"

VERSION="0.50.3"
if command -v swiftlint >/dev/null; then
    FOUND=$(swiftlint version)
    swiftlint lint --config ../.swiftlint.yml
    lint_status=$?
else
    echo "
    Warning: SwiftLint not installed!
    You should download SwiftLint to verify your Swift code.
    Download from https://github.com/realm/SwiftLint,
    or brew install swiftlint.
    "
    exit 0
fi

if [ "$FOUND" != "$VERSION" ]; then
    echo "
    Warning: incorrect SwiftLint installed!
    Expected: $VERSION
    Found: $FOUND
    Download from https://github.com/realm/SwiftLint,
    or brew upgrade swiftlint.
    "
fi

exit "$lint_status"
