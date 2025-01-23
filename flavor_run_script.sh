#!/bin/sh

echo "Running Firebase config script for ${CONFIGURATION}"

if [[ "${CONFIGURATION}" == *"Staging"* ]]; then
    # Staging
    cp "${PROJECT_DIR}/config/staging/GoogleService-Info.plist" \
        "${BUILT_PRODUCTS_DIR}/${PRODUCT_NAME}.app/GoogleService-Info.plist"
    echo "Using Staging GoogleService-Info.plist"
else
    # Prod (default)
    cp "${PROJECT_DIR}/config/prod/GoogleService-Info.plist" \
        "${BUILT_PRODUCTS_DIR}/${PRODUCT_NAME}.app/GoogleService-Info.plist"
    echo "Using Prod GoogleService-Info.plist"
fi
