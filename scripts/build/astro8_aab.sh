#!/usr/bin/env bash
# Downloads the prebuilt Astro8 Android AAB from $ANDROID_AAB_URL (GitHub secret)
# and converts it into a universal APK installable on x86_64 Android emulators.
set -euo pipefail
: "${ANDROID_AAB_URL:?ANDROID_AAB_URL secret must be set}"

WORK="$RUNNER_TEMP/astro8-aab"
mkdir -p "$WORK"
curl -fsSL "$ANDROID_AAB_URL" -o "$WORK/app.aab"
curl -fsSL "https://github.com/google/bundletool/releases/download/1.17.2/bundletool-all-1.17.2.jar" -o "$WORK/bundletool.jar"

java -jar "$WORK/bundletool.jar" build-apks \
  --bundle="$WORK/app.aab" \
  --output="$WORK/app.apks" \
  --mode=universal

unzip -o -j "$WORK/app.apks" universal.apk -d "$PWD"
mv -f universal.apk astro8-universal.apk
ls -lh astro8-universal.apk
