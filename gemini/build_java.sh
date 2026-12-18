#!/usr/bin/env bash
# =============================================================
#  Rebuild the Gemini/settings/login/lens classes from Java,
#  then copy the generated smali into apk/smali_classes2/.
#  NOTE: compiles against a modern android-all jar (API 33) so that
#  MediaProjection / ImageReader / PdfRenderer / SpeechRecognizer APIs are visible.
# =============================================================
set -e
cd "$(dirname "$0")"
mkdir -p tools classes dex_out smali_out
rm -rf classes/* dex_out/* smali_out/*
M=https://repo1.maven.org/maven2
get() { [ -f "tools/$2" ] || { echo "  تحميل $2..."; curl -fsSL -o "tools/$2" "$1"; }; }
get $M/org/robolectric/android-all/13-robolectric-9030017/android-all-13-robolectric-9030017.jar android-all.jar
get $M/com/squareup/okhttp3/okhttp/4.12.0/okhttp-4.12.0.jar okhttp.jar
get $M/com/squareup/okio/okio-jvm/3.6.0/okio-jvm-3.6.0.jar okio.jar
get $M/org/jetbrains/kotlin/kotlin-stdlib/1.9.22/kotlin-stdlib-1.9.22.jar kotlin-stdlib.jar
get $M/org/json/json/20231013/json-20231013.jar json.jar
get $M/org/smali/baksmali/2.5.2/baksmali-2.5.2.jar baksmali.jar
get https://storage.googleapis.com/r8-releases/raw/8.3.37/r8.jar d8.jar
echo "==> javac..."
javac -encoding UTF-8 -source 11 -target 11 -Xlint:-options \
  -cp "tools/android-all.jar:tools/okhttp.jar:tools/okio.jar:tools/kotlin-stdlib.jar:tools/json.jar" \
  -d classes *.java
echo "==> d8..."
java -cp tools/d8.jar com.android.tools.r8.D8 --min-api 26 \
  --lib tools/android-all.jar --lib tools/okhttp.jar --lib tools/okio.jar \
  --lib tools/kotlin-stdlib.jar --lib tools/json.jar \
  --output dex_out classes/com/mastermod/survey/*.class
echo "==> baksmali..."
java -cp tools/baksmali.jar org.jf.baksmali.Main d dex_out/classes.dex -o smali_out
cp -f smali_out/com/mastermod/survey/*.smali ../apk/smali_classes2/com/mastermod/survey/
echo "==> ✅ نُسخ $(ls smali_out/com/mastermod/survey/*.smali | wc -l) ملف smali إلى apk/smali_classes2"
