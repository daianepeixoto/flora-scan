#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/home/antigravity/flora-scan-android"
SDK="/opt/android-sdk"
BT="$SDK/build-tools/35.0.0"
PLATFORM="$SDK/platforms/android-35/android.jar"
BUILD="$APP_DIR/build"
OUT_APK="/home/antigravity/flora-scan/FloraScan.apk"

rm -rf "$BUILD"
mkdir -p "$BUILD/gen" "$BUILD/obj" "$BUILD/res_compiled" "$BUILD/apk"

echo "[1/7] Compiling Android resources..."
"$BT/aapt2" compile --dir "$APP_DIR/res" -o "$BUILD/res_compiled.zip"

echo "[2/7] Linking resources & generating R.java..."
"$BT/aapt2" link \
  -I "$PLATFORM" \
  --manifest "$APP_DIR/AndroidManifest.xml" \
  --java "$BUILD/gen" \
  -A "$APP_DIR/assets" \
  -o "$BUILD/unsigned.apk" \
  "$BUILD/res_compiled.zip" \
  --auto-add-overlay

echo "[3/7] Compiling Java sources..."
javac --release 11 \
  -classpath "$PLATFORM" \
  -d "$BUILD/obj" \
  $(find "$APP_DIR/src" "$BUILD/gen" -name "*.java")

echo "[4/7] Converting bytecode to DEX..."
"$BT/d8" \
  --lib "$PLATFORM" \
  --min-api 24 \
  --output "$BUILD" \
  $(find "$BUILD/obj" -name "*.class")

echo "[5/7] Packaging classes.dex into APK..."
cp "$BUILD/unsigned.apk" "$BUILD/unaligned.apk"
(cd "$BUILD" && zip -u unaligned.apk classes.dex)

echo "[6/7] Aligning APK..."
"$BT/zipalign" -f -p 4 "$BUILD/unaligned.apk" "$BUILD/aligned.apk"

echo "[7/7] Signing APK..."
KS="$APP_DIR/florascan-debug.keystore"
if [ ! -f "$KS" ]; then
  keytool -genkeypair -v \
    -keystore "$KS" \
    -storepass android \
    -alias florascan \
    -keypass android \
    -keyalg RSA \
    -keysize 2048 \
    -validity 10000 \
    -dname "CN=FloraScan,O=FloraScan,C=BR" >/dev/null 2>&1
fi

"$BT/apksigner" sign \
  --ks "$KS" \
  --ks-pass pass:android \
  --key-pass pass:android \
  --out "$OUT_APK" \
  "$BUILD/aligned.apk"

echo "Verifying APK signature..."
"$BT/apksigner" verify --print-certs "$OUT_APK"
ls -lh "$OUT_APK"
echo "SUCCESS: $OUT_APK"
