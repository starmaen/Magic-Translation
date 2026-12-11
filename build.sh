#!/usr/bin/env bash
# =============================================================
#  Magic Translation — build & sign
#  Usage:  ./build.sh [GEMINI_API_KEY]
# =============================================================
set -e
cd "$(dirname "$0")"
KEY="${1:-}"
TOOLS=tools
mkdir -p "$TOOLS"
if [ ! -f "$TOOLS/apktool.jar" ]; then
  echo "==> تحميل apktool..."
  curl -sL -o "$TOOLS/apktool.jar" \
    https://github.com/iBotPeaches/Apktool/releases/download/v2.9.3/apktool_2.9.3.jar
fi
if [ ! -f "$TOOLS/uber-apk-signer.jar" ]; then
  echo "==> تحميل uber-apk-signer..."
  curl -sL -o "$TOOLS/uber-apk-signer.jar" \
    https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar
fi
if [ -n "$KEY" ]; then
  echo "==> 1) حقن مفتاح Gemini..."
  python3 - "$KEY" <<'PYEOF'
import re, sys
key = sys.argv[1].strip()
p = 'apk/smali_classes2/com/mastermod/survey/GeminiChat.smali'
src = open(p, encoding='utf-8').read()
src, n = re.subn(r'(__PUT_YOUR_GEMINI_KEY_HERE__|AIza[A-Za-z0-9_\-]{10,}|AQ\.[A-Za-z0-9_\-]{20,})', key, src)
open(p, 'w', encoding='utf-8').write(src)
print(f'    injected into {n} place(s)')
PYEOF
fi
echo "==> 2) بناء APK..."
java -jar "$TOOLS/apktool.jar" b apk -o MagicTranslation-unsigned.apk -f 2>&1 | tail -1
echo "==> 3) التوقيع..."
java -jar "$TOOLS/uber-apk-signer.jar" -a MagicTranslation-unsigned.apk \
  --ks keystore/mastermod.keystore --ksAlias mastermod \
  --ksPass android123 --ksKeyPass android123 --overwrite 2>&1 | grep -E "sign success|verified" || true
mv -f MagicTranslation-unsigned.apk MagicTranslation-v4.apk
echo "==> ✅ Done: MagicTranslation-v4.apk"
ls -la MagicTranslation-v4.apk
