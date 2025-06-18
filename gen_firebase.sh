#!/bin/bash

# Staging
flutterfire configure \
  --yes \
  --project=tradelenda-app \
  --android-package-name=com.tradelenda.app.staging \
  --ios-bundle-id=com.tradelenda.ios.staging \
  --ios-build-config="Debug-Staging" \
  --out=lib/src/configs/firebase/firebase_options_staging.dart \
  --android-out=android/app/src/staging/google-services.json \
  --ios-out=ios/config/staging/GoogleService-Info.plist \
  --platforms=android,ios
  # --project=tradelenda--staging \

# Production
flutterfire configure \
  --yes \
  --project=tradelenda-app \
  --android-package-name=com.tradelenda.app \
  --ios-bundle-id=com.tradelenda.ios \
  --ios-build-config="Debug-Prod" \
  --out=lib/src/configs/firebase/firebase_options_prod.dart \
  --android-out=android/app/src/prod/google-services.json \
  --ios-out=ios/config/prod/GoogleService-Info.plist \
  --platforms=android,ios
