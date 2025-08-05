#!/bin/sh

# Path to the SwiftGen binary
SWIFTGEN="${PROJECT_DIR}/BuildTools/swiftgen/bin/swiftgen"

# Path to TotersUICore SwiftGen configuration file
CONFIG_FILE="${PROJECT_DIR}/Packages/TotersUICore/swiftgen.yml"

if [ -x "$SWIFTGEN" ]; then
    "$SWIFTGEN" --config "$CONFIG_FILE"
else
    echo "warning: SwiftGen not found at ${SWIFTGEN}. Please ensure it is installed."
fi