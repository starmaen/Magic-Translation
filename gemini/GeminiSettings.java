package com.mastermod.survey;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Magic Translation — Gemini settings screen.
 * - Change the API key manually + live verification ("real binding" test).
 * - Pick a model manually or automatic mode.
 * - Green/red status indicator: green = model connected.
 */
public final class GeminiSettings extends Activity {

    private EditText keyInput;
    private TextView statusText;
    private View statusDot;
    private TextView activeSummary;

    private static final int GREEN = 0xFF16A34A;
    private static final int RED = 0xFFDC2626;
    private static final int YELLOW = 0xFFF59E0B;
    private static final int GRAY = 0xFF64748B;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try {
            buildUi();
            runTest();
        } catch (Throwable t) {
            Toast.makeText(this, "خطأ في الإعدادات: " + t, Toast.LENGTH_LONG).show();
        }
    }

    private int dp(float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                getResources().getDisplayMetrics());
    }

    private TextView label(String txt, float sp, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(txt);
        t.setTextSize(sp);
        t.setTextColor(color);
        if (bold) {
            t.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return t;
    }

    private void buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0B1220);
        root.setPadding(dp(20), dp(24), dp(20), dp(24));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(root, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---- title ----
        TextView title = label("🌍  Magic Translation", 22, 0xFF22D3EE, true);
        title.setGravity(Gravity.CENTER);
        root.addView(title);
        TextView sub = label("إعدادات الذكاء الاصطناعي", 13, 0xFF94A3B8, false);
        sub.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.bottomMargin = dp(18);
        root.addView(sub, subLp);

        // ---- API key section ----
        root.addView(label("مفتاح Gemini API", 15, 0xFFE2E8F0, true));
        keyInput = new EditText(this);
        keyInput.setSingleLine(true);
        keyInput.setTextColor(0xFFE2E8F0);
        keyInput.setHintTextColor(0xFF475569);
        keyInput.setHint("الصق المفتاح هنا (AIza... أو AQ....)");
        keyInput.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD);
        keyInput.setText(GeminiChat.currentKey());
        keyInput.setTextSize(13);
        GradientDrawable fieldBg = new GradientDrawable();
        fieldBg.setColor(0xFF1E293B);
        fieldBg.setCornerRadius(dp(12));
        fieldBg.setStroke(dp(1), 0xFF334155);
        keyInput.setBackground(fieldBg);
        keyInput.setPadding(dp(14), dp(12), dp(14), dp(12));
        LinearLayout.LayoutParams keyLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        keyLp.topMargin = dp(8);
        keyLp.bottomMargin = dp(12);
        root.addView(keyInput, keyLp);

        // ---- status card (green/red indicator) ----
        LinearLayout statusCard = new LinearLayout(this);
        statusCard.setOrientation(LinearLayout.HORIZONTAL);
        statusCard.setGravity(Gravity.CENTER_VERTICAL);
        statusCard.setPadding(dp(14), dp(12), dp(14), dp(12));
        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setColor(0xFF111C2E);
        cardBg.setCornerRadius(dp(14));
        cardBg.setStroke(dp(1), 0xFF24344E);
        statusCard.setBackground(cardBg);

        statusDot = new View(this);
        LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(18), dp(18));
        dotLp.rightMargin = dp(10);
        setDot(GRAY);
        statusCard.addView(statusDot, dotLp);

        statusText = label("⚪ لم يتم الفحص بعد", 13, 0xFFCBD5E1, false);
        statusCard.addView(statusText, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardLp.bottomMargin = dp(14);
        root.addView(statusCard, cardLp);

        // ---- buttons row ----
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);

        Button testBtn = new Button(this);
        testBtn.setText("🔌  اختبار الاتصال");
        styleButton(testBtn, 0xFF0EA5E9);
        testBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                runTest();
            }
        });
        LinearLayout.LayoutParams b1 = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        b1.rightMargin = dp(6);
        row.addView(testBtn, b1);

        Button saveBtn = new Button(this);
        saveBtn.setText("💾  حفظ");
        styleButton(saveBtn, 0xFF16A34A);
        saveBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                saveNow();
                Toast.makeText(GeminiSettings.this, "✅ تم الحفظ", Toast.LENGTH_SHORT).show();
            }
        });
        LinearLayout.LayoutParams b2 = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        b2.leftMargin = dp(6);
        row.addView(saveBtn, b2);

        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rowLp.bottomMargin = dp(20);
        root.addView(row, rowLp);

        // ---- UNIFIED platform/model picker ----
        root.addView(label("المنصة والنموذج", 15, 0xFFE2E8F0, true));
        activeSummary = label("", 12, 0xFF16A34A, true);
        activeSummary.setPadding(dp(2), dp(6), dp(2), dp(6));
        root.addView(activeSummary);
        TextView pickHint = label("الاختيار الموحّد: كل منصة تعرض نماذجها عند الضغط عليها", 11, 0xFF64748B, false);
        LinearLayout.LayoutParams phLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        phLp.bottomMargin = dp(8);
        root.addView(pickHint, phLp);

        Button platformsBtn = new Button(this);
        platformsBtn.setText("🌐  المنصات والمزودون — اضغط للاختيار");
        styleButton(platformsBtn, 0xFF7C3AED);
        platformsBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    startActivity(new Intent(GeminiSettings.this,
                            Class.forName("com.mastermod.survey.ProvidersActivity")));
                } catch (Throwable ignored) {
                }
            }
        });
        LinearLayout.LayoutParams pbLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        pbLp.bottomMargin = dp(20);
        root.addView(platformsBtn, pbLp);

        // ---- partial translation (lens) ----
        root.addView(label("الترجمة الجزئية", 15, 0xFFE2E8F0, true));
        TextView lensHint = label("عدسة صغيرة تمرّرها فوق النص المراد ترجمته فقط — وتظهر أيضًا كخيار ✂️ داخل شريط الكرة العائمة", 11, 0xFF64748B, false);
        LinearLayout.LayoutParams lhLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lhLp.bottomMargin = dp(8);
        root.addView(lensHint, lhLp);
        Button lensBtn = new Button(this);
        lensBtn.setText("✂️  فتح العدسة الآن");
        styleButton(lensBtn, 0xFF22C55E);
        lensBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startLens();
            }
        });
        LinearLayout.LayoutParams lensLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lensLp.bottomMargin = dp(20);
        root.addView(lensBtn, lensLp);

        // ---- image / document / text translation ----
        root.addView(label("ترجمة الصور والوثائق والنصوص", 15, 0xFFE2E8F0, true));
        TextView fileHint = label("ترجمة صورة من الجهاز، أو وثيقة PDF / DOCX / TXT، أو نص مكتوب — كل أداة تعمل وحدها", 11, 0xFF64748B, false);
        LinearLayout.LayoutParams fhLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        fhLp.bottomMargin = dp(8);
        root.addView(fileHint, fhLp);
        LinearLayout fileRow = new LinearLayout(this);
        fileRow.setOrientation(LinearLayout.HORIZONTAL);
        String[][] tools = {{"🖼️ صورة", "image"}, {"📄 وثيقة", "doc"}, {"✍️ نص", "text"}};
        int[] toolColors = {0xFF0EA5E9, 0xFF7C3AED, 0xFFF59E0B};
        for (int i = 0; i < tools.length; i++) {
            final String mode = tools[i][1];
            Button tb = new Button(this);
            tb.setText(tools[i][0]);
            styleButton(tb, toolColors[i]);
            tb.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        Intent i = new Intent(GeminiSettings.this, TranslateActivity.class);
                        i.putExtra(TranslateActivity.EXTRA_MODE, mode);
                        startActivity(i);
                    } catch (Throwable ignored) {
                    }
                }
            });
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            if (i > 0) {
                tlp.leftMargin = dp(6);
            }
            fileRow.addView(tb, tlp);
        }
        LinearLayout.LayoutParams frLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        frLp.bottomMargin = dp(20);
        root.addView(fileRow, frLp);

        // ---- AI chat window ----
        root.addView(label("المحادثة الذكية", 15, 0xFFE2E8F0, true));
        TextView chatHint = label("نافذة دردشة كاملة مع النموذج المفعّل — أسئلة عامة وترجمات مستقلة", 11, 0xFF64748B, false);
        LinearLayout.LayoutParams chLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        chLp.bottomMargin = dp(8);
        root.addView(chatHint, chLp);
        Button chatBtn = new Button(this);
        chatBtn.setText("💬  فتح محادثة الذكاء الاصطناعي");
        styleButton(chatBtn, 0xFF3B82F6);
        chatBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    startActivity(new Intent(GeminiSettings.this, ChatActivity.class));
                } catch (Throwable ignored) {
                }
            }
        });
        LinearLayout.LayoutParams cbLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cbLp.bottomMargin = dp(10);
        root.addView(chatBtn, cbLp);

        Button voiceBtn = new Button(this);
        voiceBtn.setText("🎙️  ترجمة صوتية بين طرفين");
        styleButton(voiceBtn, 0xFFEC4899);
        voiceBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    startActivity(new Intent(GeminiSettings.this, VoiceActivity.class));
                } catch (Throwable ignored) {
                }
            }
        });
        LinearLayout.LayoutParams vbLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        vbLp.bottomMargin = dp(20);
        root.addView(voiceBtn, vbLp);

        // ---- footer ----
        TextView foot = label("المفتاح والاختيار يُحفظان داخل الجهاز فقط.\n"
                + "للأوامر داخل الشات: /نماذج — /موديل رقم — /تلقائي\n"
                + "Magic Translation — الإصدار 8.0", 11, 0xFF64748B, false);
        root.addView(foot);

        setContentView(scroll);
        refreshActive();
    }

    private static final int REQ_CAPTURE = 7713;

    private void startLens() {
        if (Svc.ballRunning() || CaptureService.isActive()) {
            openLens();
            return;
        }
        try {
            startActivityForResult(new Intent(this, CapturePermissionActivity.class), REQ_CAPTURE);
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر طلب إذن التقاط الشاشة", Toast.LENGTH_LONG).show();
        }
    }

    private void openLens() {
        try {
            LensOverlay.show(this);
            moveTaskToBack(true);
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر فتح العدسة: " + t, Toast.LENGTH_LONG).show();
        }
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req == REQ_CAPTURE) {
            if (res == RESULT_OK) {
                openLens();
            } else {
                Toast.makeText(this, "يلزم السماح بالتقاط الشاشة للترجمة الجزئية",
                        Toast.LENGTH_LONG).show();
            }
        }
    }

    private void styleButton(Button b, int color) {
        b.setTextColor(0xFFFFFFFF);
        b.setTextSize(13);
        b.setAllCaps(false);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(color);
        bg.setCornerRadius(dp(12));
        b.setBackground(bg);
        b.setPadding(dp(8), dp(12), dp(8), dp(12));
    }

    private RadioButton makeRadio(String txt) {
        RadioButton rb = new RadioButton(this);
        rb.setText(txt);
        rb.setTextColor(0xFFE2E8F0);
        rb.setTextSize(12.5f);
        rb.setPadding(dp(6), dp(10), dp(6), dp(10));
        return rb;
    }

    private void setDot(int color) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.OVAL);
        d.setColor(color);
        statusDot.setBackground(d);
    }

    private void setStatus(final int dotColor, final String msg, final int textColor) {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                setDot(dotColor);
                statusText.setText(msg);
                statusText.setTextColor(textColor);
            }
        });
    }

    private String chosenModel() {
        String m = GeminiChat.prefModel;
        return m == null || m.length() == 0 ? "auto" : m;
    }

    private void saveNow() {
        String k = keyInput.getText().toString().trim();
        GeminiChat.applyKey(k);
    }

    private void refreshActive() {
        try {
            ProviderStore.Provider act = ProviderStore.getActive(this);
            String m = act.model != null && act.model.length() > 0 ? act.model
                    : ("auto".equals(chosenModel()) ? "تلقائي" : chosenModel());
            activeSummary.setText("●  " + act.name + "  •  " + m);
        } catch (Throwable ignored) {
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        try {
            refreshActive();
        } catch (Throwable ignored) {
        }
    }

    // ---------------- live connection test (green indicator) ----------------

    private void runTest() {
        final String key = keyInput.getText().toString().trim();
        final String chosen = chosenModel();
        setStatus(YELLOW, "🟡  جارٍ اختبار الاتصال ...", 0xFFFDE68A);
        new Thread(new Runnable() {
            @Override
            public void run() {
                String keyMsg;
                int keyDot;
                int keyTxt;
                int code = pingModelsList(key.length() > 0 ? key : GeminiChat.currentKey());
                if (code == 200) {
                    keyDot = GREEN;
                    keyTxt = 0xFF86EFAC;
                    keyMsg = "🟢  المفتاح موثّق ✅ — جارٍ فحص النموذج ...";
                } else if (code == 401 || code == 403) {
                    setStatus(RED, "🔴  المفتاح غير صالح (" + code + ") — تحقق منه", 0xFFFCA5A5);
                    return;
                } else if (code == 429) {
                    keyDot = YELLOW;
                    keyTxt = 0xFFFDE68A;
                    keyMsg = "🟠  الحصة مستنفدة (429) — المفتاح مقبول";
                } else {
                    setStatus(RED, "🔴  تعذّر الاتصال بالخادم (" + code + ")", 0xFFFCA5A5);
                    return;
                }

                // model test: manual → that model, auto → fastest chain start
                String testModel = "auto".equals(chosen) ? GeminiChat.MODELS[0] : chosen;
                final int mCode = pingModel(key.length() > 0 ? key : GeminiChat.currentKey(), testModel);

                final String msg;
                final int dot;
                final int txtColor;
                if (mCode == 200) {
                    if (keyDot == GREEN) {
                        dot = GREEN;
                        msg = "🟢  متصل — النموذج يعمل: " + testModel;
                        txtColor = 0xFF86EFAC;
                    } else {
                        dot = keyDot;
                        msg = keyMsg + " — النموذج: " + testModel;
                        txtColor = keyTxt;
                    }
                } else {
                    dot = keyDot == GREEN ? YELLOW : keyDot;
                    msg = "🟡  المفتاح يعمل لكن النموذج لا يستجيب ("
                            + testModel + " → " + mCode + ")";
                    txtColor = 0xFFFDE68A;
                }

                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        setStatus(dot, msg, txtColor);
                        if (dot == GREEN) {
                            // real binding verified → persist automatically
                            saveNow();
                            Toast.makeText(GeminiSettings.this,
                                    "✅ تم التحقق من الربط — تم الحفظ", Toast.LENGTH_SHORT).show();
                        }
                    }
                });
            }
        }).start();
    }

    private int pingModelsList(String key) {
        try {
            Request request = new Request.Builder()
                    .url("https://generativelanguage.googleapis.com/v1beta/models?pageSize=1&key=" + key)
                    .get()
                    .build();
            Response r = GeminiChat.CLIENT.newCall(request).execute();
            try {
                return r.code();
            } finally {
                r.close();
            }
        } catch (Throwable t) {
            return 0;
        }
    }

    private int pingModel(String key, String model) {
        try {
            JSONObject part = new JSONObject();
            part.put("text", "مرحبا");
            JSONArray parts = new JSONArray();
            parts.put(part);
            JSONObject msg = new JSONObject();
            msg.put("role", "user");
            msg.put("parts", parts);
            JSONArray contents = new JSONArray();
            contents.put(msg);
            JSONObject body = new JSONObject();
            body.put("contents", contents);

            Request request = new Request.Builder()
                    .url("https://generativelanguage.googleapis.com/v1beta/models/"
                            + model + ":generateContent?key=" + key)
                    .post(RequestBody.Companion.create(body.toString(), GeminiChat.JSON_TYPE))
                    .build();
            Response r = GeminiChat.CLIENT.newCall(request).execute();
            try {
                return r.code();
            } finally {
                r.close();
            }
        } catch (Throwable t) {
            return 0;
        }
    }
}
