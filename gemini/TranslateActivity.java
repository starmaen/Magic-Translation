package com.mastermod.survey;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.pdf.PdfRenderer;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.provider.OpenableColumns;
import android.speech.tts.TextToSpeech;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;

/**
 * Translate an image, a document (PDF / DOCX / TXT) or typed/pasted text.
 * Mode comes from EXTRA_MODE: "image" | "doc" | "text".
 * Every request goes through GeminiChat.start => automatic provider failover.
 */
public final class TranslateActivity extends Activity {

    static final String EXTRA_MODE = "mode";
    private static final int REQ_PICK = 4401;
    private static final int MAX_PDF_PAGES = 20;

    /** {display name, English name, BCP-47 code} */
    private static final String[][] LANGS = {
            {"العربية", "Arabic", "ar"}, {"English", "English", "en"},
            {"Español", "Spanish", "es"}, {"Français", "French", "fr"},
            {"Deutsch", "German", "de"}, {"Türkçe", "Turkish", "tr"},
            {"中文", "Chinese", "zh"}, {"日本語", "Japanese", "ja"},
            {"Русский", "Russian", "ru"}, {"فارسی", "Persian", "fa"},
    };

    private interface Done {
        void run(String text, Object err);
    }

    private String mode = "text";
    private Spinner lang;
    private TextView status;
    private TextView result;
    private EditText input;
    private TextToSpeech tts;
    private boolean ttsReady;
    private volatile boolean busy;
    private volatile String curTgt = "Arabic";
    private volatile String curCode = "ar";
    private final StringBuilder out = new StringBuilder();

    private int dp(float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                getResources().getDisplayMetrics());
    }

    private GradientDrawable bg(int color, float r) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(r));
        return d;
    }

    private Button btn(String t, int color) {
        Button b = new Button(this);
        b.setText(t);
        b.setAllCaps(false);
        b.setTextColor(Color.WHITE);
        b.setTextSize(12.5f);
        b.setBackground(bg(color, 12));
        b.setPadding(dp(6), dp(7), dp(6), dp(7));
        b.setMinHeight(0);
        b.setMinimumHeight(0);
        b.setMinWidth(0);
        b.setMinimumWidth(0);
        b.setIncludeFontPadding(false);
        return b;
    }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            GeminiChat.init(getApplicationContext());
        } catch (Throwable ignored) {
        }
        String m = getIntent().getStringExtra(EXTRA_MODE);
        mode = m == null ? "text" : m;

        tts = new TextToSpeech(this, new TextToSpeech.OnInitListener() {
            @Override
            public void onInit(int s) {
                ttsReady = (s == TextToSpeech.SUCCESS);
            }
        });

        try {
            getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        } catch (Throwable ignored) {
        }

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0B1220);
        root.setPadding(dp(12), dp(14), dp(12), dp(10));
        root.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        root.setFitsSystemWindows(true);

        TextView title = new TextView(this);
        title.setText("image".equals(mode) ? "🖼️ ترجمة صورة"
                : "doc".equals(mode) ? "📄 ترجمة وثيقة" : "✍️ الترجمة النصية");
        title.setTextColor(0xFF22C55E);
        title.setTextSize(18f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        root.addView(title);

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        TextView lbl = new TextView(this);
        lbl.setText("الترجمة إلى:  ");
        lbl.setTextColor(0xFFE2E8F0);
        lbl.setTextSize(12.5f);
        row.addView(lbl);
        lang = new Spinner(this);
        String[] names = new String[LANGS.length];
        for (int i = 0; i < LANGS.length; i++) {
            names[i] = LANGS[i][0];
        }
        lang.setAdapter(new ArrayAdapter<String>(this,
                android.R.layout.simple_spinner_dropdown_item, names));
        lang.setSelection(getSharedPreferences("magic_translation", 0).getInt("target_lang", 0));
        row.addView(lang);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rowLp.topMargin = dp(6);
        root.addView(row, rowLp);

        if ("text".equals(mode)) {
            input = new EditText(this);
            input.setHint("اكتب أو الصق النص هنا…");
            input.setHintTextColor(0xFF64748B);
            input.setTextColor(0xFFE2E8F0);
            input.setTextSize(14f);
            input.setMinLines(2);
            input.setMaxLines(4);
            input.setGravity(Gravity.TOP | Gravity.START);
            input.setBackground(bg(0xFF111A2E, 12));
            input.setPadding(dp(10), dp(8), dp(10), dp(8));
            LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ilp.topMargin = dp(8);
            root.addView(input, ilp);

            LinearLayout r2 = new LinearLayout(this);
            r2.setOrientation(LinearLayout.HORIZONTAL);
            Button paste = btn("📋 لصق", 0xFF334155);
            paste.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
                        ClipData cd = cm.getPrimaryClip();
                        if (cd != null && cd.getItemCount() > 0) {
                            input.setText(String.valueOf(cd.getItemAt(0).coerceToText(TranslateActivity.this)));
                        }
                    } catch (Throwable ignored) {
                    }
                }
            });
            Button go = btn("🌐 ترجمة", 0xFF16A34A);
            go.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    startText();
                }
            });
            r2.addView(paste, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 2f);
            glp.rightMargin = dp(8);
            r2.addView(go, glp);
            LinearLayout.LayoutParams r2lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            r2lp.topMargin = dp(6);
            root.addView(r2, r2lp);
        } else {
            Button pick = btn("image".equals(mode) ? "📂 اختيار صورة" : "📂 اختيار وثيقة (PDF / DOCX / TXT)",
                    0xFF16A34A);
            pick.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    pick();
                }
            });
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            plp.topMargin = dp(8);
            root.addView(pick, plp);
        }

        status = new TextView(this);
        status.setTextColor(0xFF86EFAC);
        status.setTextSize(11.5f);
        status.setMaxLines(2);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = dp(6);
        root.addView(status, slp);

        ScrollView sv = new ScrollView(this);
        sv.setBackground(bg(0xFF111A2E, 12));
        result = new TextView(this);
        result.setTextColor(0xFFE2E8F0);
        result.setTextSize(14.5f);
        result.setTextIsSelectable(true);
        result.setTextDirection(View.TEXT_DIRECTION_ANY_RTL);
        result.setGravity(Gravity.START);
        result.setPadding(dp(10), dp(8), dp(10), dp(8));
        sv.addView(result);
        LinearLayout.LayoutParams svlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        svlp.topMargin = dp(6);
        svlp.bottomMargin = dp(6);
        root.addView(sv, svlp);

        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        Button copy = btn("📋 نسخ", 0xFF334155);
        copy.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
                    cm.setPrimaryClip(ClipData.newPlainText("translation", out.toString()));
                    Toast.makeText(TranslateActivity.this, "✅ تم النسخ", Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {
                }
            }
        });
        Button speak = btn("🔊 نطق", 0xFF334155);
        speak.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                speak();
            }
        });
        Button share = btn("📤 مشاركة", 0xFF334155);
        share.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent i = new Intent(Intent.ACTION_SEND);
                i.setType("text/plain");
                i.putExtra(Intent.EXTRA_TEXT, out.toString());
                startActivity(Intent.createChooser(i, "مشاركة الترجمة"));
            }
        });
        LinearLayout.LayoutParams c1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        c1.rightMargin = dp(3);
        bar.addView(copy, c1);
        LinearLayout.LayoutParams c2 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        c2.rightMargin = dp(3);
        bar.addView(speak, c2);
        bar.addView(share, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.topMargin = dp(4);
        root.addView(bar, blp);

        setContentView(root);

        if (b == null && !"text".equals(mode)) {
            pick();
        }
    }

    @Override
    protected void onDestroy() {
        try {
            if (tts != null) {
                tts.shutdown();
            }
        } catch (Throwable ignored) {
        }
        super.onDestroy();
    }

    // ------------------------------------------------------------ helpers

    private void lockLanguage() {
        int p = lang.getSelectedItemPosition();
        if (p < 0) {
            p = 0;
        }
        curTgt = LANGS[p][1];
        curCode = LANGS[p][2];
        getSharedPreferences("magic_translation", 0).edit().putInt("target_lang", p).apply();
    }

    private void ui(Runnable r) {
        runOnUiThread(r);
    }

    private void setStatus(final String s) {
        ui(new Runnable() {
            @Override
            public void run() {
                status.setText(s);
            }
        });
    }

    private void append(final String s) {
        out.append(s);
        ui(new Runnable() {
            @Override
            public void run() {
                result.setText(out.toString());
            }
        });
    }

    private void clearOut() {
        out.setLength(0);
        ui(new Runnable() {
            @Override
            public void run() {
                result.setText("");
            }
        });
    }

    private static String errMsg(Object err) {
        String s = String.valueOf(err);
        if (s.contains("network")) {
            return "تعذّر الاتصال بالإنترنت";
        }
        if (s.contains("auth")) {
            return "المفتاح غير صالح — تحقق من المزود في الإعدادات";
        }
        if (s.contains("payment")) {
            return "الرصيد غير كافٍ في المزود";
        }
        if (s.contains("limit")) {
            return "تم تجاوز الحد — انتظر قليلًا";
        }
        if (s.contains("nokey")) {
            return "لا يوجد مزود مفعّل — اختر من الإعدادات ← المزودون";
        }
        return "حدث خطأ أثناء الترجمة";
    }

    private void callAI(String prompt, byte[] image, final Done done) {
        try {
            GeminiChat.start("fast", null, prompt, image, "",
                    new Function1<String, Unit>() {
                        @Override
                        public Unit invoke(String s) {
                            return Unit.INSTANCE;
                        }
                    },
                    new Function2<String, Object, Unit>() {
                        @Override
                        public Unit invoke(String text, Object err) {
                            done.run(text, err);
                            return Unit.INSTANCE;
                        }
                    });
        } catch (Throwable t) {
            done.run(null, t);
        }
    }

    private String imagePrompt() {
        return "هذه صورة تحتوي على نص. ترجم كل النص الظاهر فيها إلى لغة (" + curTgt
                + ") مع الحفاظ على ترتيب الفقرات، واكتب الترجمة فقط دون مقدمات أو شرح. "
                + "إذا لم يوجد نص فاكتب: لا يوجد نص.";
    }

    private String textPrompt(String txt) {
        return "ترجم النص التالي إلى لغة (" + curTgt
                + ") فقط، دون مقدمات أو شرح أو ملاحظات، وحافظ على التنسيق والفقرات:\n\n" + txt;
    }

    private void finishWork(String msg) {
        busy = false;
        setStatus(msg);
    }

    private void speak() {
        try {
            String t = out.toString();
            if (t.length() == 0 || !ttsReady) {
                Toast.makeText(this, "لا يوجد نص أو محرك النطق غير جاهز", Toast.LENGTH_SHORT).show();
                return;
            }
            if (t.length() > 3900) {
                t = t.substring(0, 3900);
            }
            tts.setLanguage(Locale.forLanguageTag(curCode));
            tts.speak(t, TextToSpeech.QUEUE_FLUSH, null, "magic");
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------ text mode

    private void startText() {
        if (busy) {
            return;
        }
        String txt = input.getText().toString().trim();
        if (txt.length() == 0) {
            return;
        }
        lockLanguage();
        clearOut();
        busy = true;
        translateChunks(chunk(txt), 0);
    }

    private static List<String> chunk(String txt) {
        List<String> res = new ArrayList<String>();
        StringBuilder cur = new StringBuilder();
        for (String line : txt.split("\n")) {
            while (line.length() > 3500) {
                if (cur.length() > 0) {
                    res.add(cur.toString());
                    cur.setLength(0);
                }
                res.add(line.substring(0, 3500));
                line = line.substring(3500);
            }
            if (cur.length() + line.length() + 1 > 3500 && cur.length() > 0) {
                res.add(cur.toString());
                cur.setLength(0);
            }
            cur.append(line).append('\n');
        }
        if (cur.toString().trim().length() > 0) {
            res.add(cur.toString());
        }
        return res;
    }

    private void translateChunks(final List<String> chunks, final int i) {
        if (isFinishing()) {
            busy = false;
            return;
        }
        if (i >= chunks.size()) {
            finishWork("✅ تمت الترجمة" + (GeminiChat.lastProviderName.length() > 0
                    ? " — عبر " + GeminiChat.lastProviderName : ""));
            return;
        }
        setStatus("⏳ جارٍ الترجمة… (" + (i + 1) + "/" + chunks.size() + ")");
        callAI(textPrompt(chunks.get(i)), null, new Done() {
            @Override
            public void run(String text, Object err) {
                if (err != null) {
                    append("\n❌ " + errMsg(err));
                    finishWork("توقفت الترجمة");
                    return;
                }
                append((text == null ? "" : text.trim()) + "\n\n");
                translateChunks(chunks, i + 1);
            }
        });
    }

    // ------------------------------------------------------------ file picking

    private void pick() {
        try {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            if ("image".equals(mode)) {
                i.setType("image/*");
            } else {
                i.setType("*/*");
                i.putExtra(Intent.EXTRA_MIME_TYPES, new String[]{
                        "application/pdf", "text/plain",
                        "application/vnd.openxmlformats-officedocument.wordprocessingml.document"});
            }
            startActivityForResult(i, REQ_PICK);
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر فتح منتقي الملفات", Toast.LENGTH_SHORT).show();
        }
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req != REQ_PICK || res != RESULT_OK || data == null || data.getData() == null || busy) {
            return;
        }
        final Uri uri = data.getData();
        lockLanguage();
        clearOut();
        busy = true;
        setStatus("⏳ جارٍ قراءة الملف…");
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    if ("image".equals(mode)) {
                        translateImage(uri);
                    } else {
                        translateDoc(uri);
                    }
                } catch (Throwable t) {
                    append("\n❌ تعذّرت معالجة الملف: " + t.getClass().getSimpleName());
                    finishWork("فشل");
                }
            }
        }).start();
    }

    private String displayName(Uri uri) {
        try {
            android.database.Cursor c = getContentResolver().query(uri, null, null, null, null);
            if (c != null) {
                try {
                    if (c.moveToFirst()) {
                        int ix = c.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                        if (ix >= 0) {
                            return c.getString(ix);
                        }
                    }
                } finally {
                    c.close();
                }
            }
        } catch (Throwable ignored) {
        }
        return "";
    }

    // ------------------------------------------------------------ image

    private void translateImage(Uri uri) throws Exception {
        byte[] jpg = loadScaledJpeg(uri, 2000);
        setStatus("⏳ جارٍ الترجمة…");
        callAI(imagePrompt(), jpg, new Done() {
            @Override
            public void run(String text, Object err) {
                if (err != null) {
                    append("❌ " + errMsg(err));
                    finishWork("فشلت الترجمة");
                } else {
                    append(text == null ? "" : text.trim());
                    finishWork("✅ تمت الترجمة" + (GeminiChat.lastProviderName.length() > 0
                            ? " — عبر " + GeminiChat.lastProviderName : ""));
                }
            }
        });
    }

    private byte[] loadScaledJpeg(Uri uri, int maxSide) throws Exception {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        InputStream in = getContentResolver().openInputStream(uri);
        BitmapFactory.decodeStream(in, null, o);
        in.close();
        int sample = 1;
        while (Math.max(o.outWidth, o.outHeight) / sample > maxSide * 2) {
            sample *= 2;
        }
        BitmapFactory.Options o2 = new BitmapFactory.Options();
        o2.inSampleSize = sample;
        in = getContentResolver().openInputStream(uri);
        Bitmap bmp = BitmapFactory.decodeStream(in, null, o2);
        in.close();
        if (bmp == null) {
            throw new IllegalStateException("decode");
        }
        int side = Math.max(bmp.getWidth(), bmp.getHeight());
        if (side > maxSide) {
            float f = maxSide / (float) side;
            Bitmap s = Bitmap.createScaledBitmap(bmp, Math.round(bmp.getWidth() * f),
                    Math.round(bmp.getHeight() * f), true);
            bmp.recycle();
            bmp = s;
        }
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        bmp.compress(Bitmap.CompressFormat.JPEG, 88, bos);
        bmp.recycle();
        return bos.toByteArray();
    }

    // ------------------------------------------------------------ documents

    private void translateDoc(Uri uri) throws Exception {
        String name = displayName(uri).toLowerCase(Locale.US);
        String mime = String.valueOf(getContentResolver().getType(uri));
        if (name.endsWith(".pdf") || mime.contains("pdf")) {
            translatePdf(uri);
        } else if (name.endsWith(".docx") || mime.contains("wordprocessingml")) {
            String txt = readDocx(uri);
            if (txt.trim().length() == 0) {
                throw new IllegalStateException("empty");
            }
            ui(new Runnable() {
                @Override
                public void run() {
                    setStatus("⏳ جارٍ الترجمة…");
                }
            });
            translateChunks(chunk(txt), 0);
        } else {
            InputStream in = getContentResolver().openInputStream(uri);
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0 && bos.size() < 200000) {
                bos.write(buf, 0, n);
            }
            in.close();
            String txt = new String(bos.toByteArray(), "UTF-8");
            translateChunks(chunk(txt), 0);
        }
    }

    private String readDocx(Uri uri) throws Exception {
        ZipInputStream zin = new ZipInputStream(getContentResolver().openInputStream(uri));
        try {
            ZipEntry e;
            while ((e = zin.getNextEntry()) != null) {
                if ("word/document.xml".equals(e.getName())) {
                    ByteArrayOutputStream bos = new ByteArrayOutputStream();
                    byte[] buf = new byte[8192];
                    int n;
                    while ((n = zin.read(buf)) > 0) {
                        bos.write(buf, 0, n);
                    }
                    String xml = new String(bos.toByteArray(), "UTF-8");
                    xml = xml.replace("</w:p>", "\n").replace("<w:br/>", "\n").replace("<w:tab/>", "\t");
                    xml = xml.replaceAll("<[^>]+>", "");
                    return xml.replace("&amp;", "&").replace("&lt;", "<").replace("&gt;", ">")
                            .replace("&quot;", "\"").replace("&apos;", "'");
                }
            }
        } finally {
            zin.close();
        }
        return "";
    }

    private void translatePdf(Uri uri) throws Exception {
        ParcelFileDescriptor pfd = getContentResolver().openFileDescriptor(uri, "r");
        PdfRenderer r = new PdfRenderer(pfd);
        int n = Math.min(r.getPageCount(), MAX_PDF_PAGES);
        pdfPage(r, pfd, 0, n);
    }

    private void closePdf(PdfRenderer r, ParcelFileDescriptor pfd) {
        try {
            r.close();
        } catch (Throwable ignored) {
        }
        try {
            pfd.close();
        } catch (Throwable ignored) {
        }
    }

    private void pdfPage(final PdfRenderer r, final ParcelFileDescriptor pfd, final int i, final int n) {
        if (isFinishing() || i >= n) {
            closePdf(r, pfd);
            finishWork(i >= n ? "✅ تمت ترجمة " + n + " صفحة" : "توقفت");
            return;
        }
        setStatus("⏳ صفحة " + (i + 1) + " من " + n + "…");
        byte[] jpg;
        try {
            PdfRenderer.Page page = r.openPage(i);
            int w = 1400;
            int h = Math.max(1, page.getHeight() * w / Math.max(1, page.getWidth()));
            Bitmap bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            bmp.eraseColor(Color.WHITE);
            page.render(bmp, null, null, PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY);
            page.close();
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            bmp.compress(Bitmap.CompressFormat.JPEG, 85, bos);
            bmp.recycle();
            jpg = bos.toByteArray();
        } catch (Throwable t) {
            append("\n❌ تعذّر عرض الصفحة " + (i + 1));
            closePdf(r, pfd);
            finishWork("فشل");
            return;
        }
        callAI(imagePrompt(), jpg, new Done() {
            @Override
            public void run(String text, Object err) {
                if (err != null) {
                    append("\n❌ " + errMsg(err));
                    closePdf(r, pfd);
                    finishWork("توقفت الترجمة عند الصفحة " + (i + 1));
                    return;
                }
                append("━━ صفحة " + (i + 1) + " ━━\n" + (text == null ? "" : text.trim()) + "\n\n");
                pdfPage(r, pfd, i + 1, n);
            }
        });
    }
}
