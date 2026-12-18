#!/usr/bin/env bash
# =============================================================
#  Rebuild the Gemini/settings/login/lens classes from Java,
#  then copy the generated smali into apk/smali_classes2/.
#  NOTE: compiles against a modern android-all jar so that
#  MediaProjection / ImageReader / PdfRenderer / SpeechRecognizer APIs are visible.
# =============================================================
set -e
cd "$(dirname "$0")"
mkdir -p tools classes dex_out smali_out
rm -rf classes/* dex_out/* smali_out/*
M=https://repo1.maven.org/maven2
get() { [ -s "tools/$2" ] || { echo "  تحميل $2..."; curl -fsSL -o "tools/$2" "$1"; }; }

# android-all: try several known versions until one downloads
if [ ! -s tools/android-all.jar ]; then
  for V in 13-robolectric-9030017 14-robolectric-10818077-i7 14-robolectric-10818077-i4 \
           12.1.0-robolectric-8229987 12-robolectric-7732740 11-robolectric-6757853; do
    echo "  محاولة android-all $V ..."
    if curl -fsSL -o tools/android-all.jar "$M/org/robolectric/android-all/$V/android-all-$V.jar" \
       && [ -s tools/android-all.jar ]; then
      echo "  ✔ android-all $V"; break
    fi
    rm -f tools/android-all.jar
  done
fi
[ -s tools/android-all.jar ] || { echo "❌ تعذّر تنزيل android-all"; exit 1; }

get $M/com/squareup/okhttp3/okhttp/4.12.0/okhttp-4.12.0.jar okhttp.jar
get $M/com/squareup/okio/okio-jvm/3.6.0/okio-jvm-3.6.0.jar okio.jar
get $M/org/jetbrains/kotlin/kotlin-stdlib/1.9.22/kotlin-stdlib-1.9.22.jar kotlin-stdlib.jar
get $M/org/json/json/20231013/json-20231013.jar json.jar
get https://storage.googleapis.com/r8-releases/raw/8.3.37/r8.jar d8.jar

# baksmali (the Maven jar is thin: it needs dexlib2 + util + jcommander + guava on the classpath)
get $M/org/smali/baksmali/2.5.2/baksmali-2.5.2.jar baksmali.jar
get $M/org/smali/dexlib2/2.5.2/dexlib2-2.5.2.jar dexlib2.jar
get $M/org/smali/util/2.5.2/util-2.5.2.jar smali-util.jar
get $M/com/beust/jcommander/1.64/jcommander-1.64.jar jcommander.jar
get $M/com/google/guava/guava/31.1-jre/guava-31.1-jre.jar guava.jar
get $M/com/google/guava/failureaccess/1.0.1/failureaccess-1.0.1.jar failureaccess.jar
get $M/com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.jar jsr305.jar
BAKSMALI_CP="tools/baksmali.jar:tools/dexlib2.jar:tools/smali-util.jar:tools/jcommander.jar:tools/guava.jar:tools/failureaccess.jar:tools/jsr305.jar"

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
java -cp "$BAKSMALI_CP" org.jf.baksmali.Main d dex_out/classes.dex -o smali_out
cp -f smali_out/com/mastermod/survey/*.smali ../apk/smali_classes2/com/mastermod/survey/
echo "==> ✅ نُسخ $(ls smali_out/com/mastermod/survey/*.smali | wc -l) ملف smali إلى apk/smali_classes2"
