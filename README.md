# 🌍 Magic Translation

تطبيق أندرويد: **كرة عائمة ذكية** للقراءة والترجمة عبر Google Gemini مباشرة (بدون خادم)، مع صفحة دخول، وترجمة جزئية بعدسة، وإخفاء الكرة على الأطراف كشريط أخضر.

## 📁 بنية المشروع

| المجلد | المحتوى |
|---|---|
| `apk/` | التطبيق المفكوك (apktool): `smali/` + `smali_classes2/` + `res/` + `AndroidManifest.xml` — **التعديل هنا** |
| `gemini/` | أكواد Java للطبقة الذكية (GeminiChat) + الإعدادات + الدخول + العدسة، وسكربت تصريفها |
| `keystore/` | توقيع التطبيق (mastermod) |
| `design/` | ملفات الأيقونة الأصلية (كرة أرضية + Magic Translation) |
| `.github/workflows/` | البناء التلقائي عبر GitHub Actions |
| `build.sh` | بناء وتوقيع APK بخطوة واحدة |

## 🏗️ البناء

### محليًا
```bash
./build.sh              # يستخدم المفتاح الموجود في الكود
./build.sh AIza...      # يحقن مفتاح Gemini جديد ثم يبني
```
المتطلبات: Java 11+ و python3 (تُحمَّل apktool + uber-apk-signer تلقائيًا).

### عبر GitHub Actions
1. ادفع أي تعديل إلى `main` — أو Actions → **Build APK** → Run workflow.
2. افتح تبويب **Actions** → آخر بناء → **Artifacts** → حمّل APK.
3. لتغيير المفتاح في CI: أضف Secret باسم `GEMINI_KEY` (Settings → Secrets and variables).

## 🔑 مفتاح Gemini
- من داخل التطبيق: ⚙️ الإعدادات → تغيير المفتاح + **اختبار الاتصال الحقيقي** (مؤشر أخضر/أحمر).
- أثناء البناء: `./build.sh <KEY>` (يُحقن في smali تلقائيًا).
- المفتاح الحالي محفوظ في: `apk/smali_classes2/com/mastermod/survey/GeminiChat.smali` (سطران).

## 🤖 النماذج
القائمة الرسمية الموثّقة في `gemini/GeminiChat.java` (15 نموذجًا).
التبديل: من الإعدادات (⚙️ تلقائي أو يدوي) أو بأوامر الشات: `/نماذج` — `/موديل رقم` — `/تلقائي`.

## 🔐 الدخول
صفحة الدخول: **Google (ربط تلقائي)** أو **بريد + رقم سري** أو **الدخول كضيف**.
الرقم السري الحالي: `maen@maen@1741965` — بدّله في `gemini/LoginGateActivity.java` (الثابت `SECRET`).

## ⚙️ تعديل الطبقة الذكية (Java)
```bash
cd gemini/
./build_java.sh     # javac → d8 → baksmali → نسخ smali إلى apk/
cd ..
./build.sh
```

## ⚠️ ملاحظات تقنية مهمة
- **لا تنقل** `apk/smali_classes2/androidx` أو `apk/smali_classes2/kotlin` إلى `apk/smali/` — dex1 ممتلئ عند حد 65,536 method_id وفشل البناء.
- الأصناف الجديدة تُضاف دائمًا إلى `apk/smali_classes2/com/mastermod/survey/`.
- التوقيع: `keystore/mastermod.keystore` (alias: `mastermod`) — نفس مفتاح التوقيع لكل النسخ (التحديث المباشر يعمل).
- التثبيت: تحديث مباشر فوق النسخ السابقة.

## 📄 الترخيص
مشروع شخصي — للاستخدام الخاص.
