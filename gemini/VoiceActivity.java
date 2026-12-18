package com.mastermod.survey;

import android.Manifest;
import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.speech.RecognizerIntent;
import android.speech.tts.TextToSpeech;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.ArrayAdapter;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.Locale;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;

/**
 * Magic Translation — two-way voice + text translation for two people.
 * Each side picks its language, speaks (mic) or types in its own language,
 * and the other side reads and hears the translation in its language.
 */
public final class VoiceActivity extends Activity {

    private static final int REQ_SPEECH = 5501;
    private static final int REQ_AUDIO = 5502;

    /** {display name, English name, BCP-47 code} */
    private static final String[][] LANGS = {
            {"العربية", "Arabic", "ar"}, {"English", "English", "en"},
            {"Español", "Spanish", "es"}, {"Français", "French", "fr"},
            {"Deutsch", "German", "de"}, {"Türkçe", "Turkish", "tr"},
            {"中文", "Chinese", "zh"}, {"日本語", "Japanese", "ja"},
            {"Русский", "Russian", "ru"}, {"فارسی", "Persian", "fa"},
    };

    private Spinner langA, langB;
    private EditText inputA, inputB;
    private LinearLayout msgsA, msgsB;
    private ScrollView scrollA, scrollB;
    private TextToSpeech tts;
    private boolean ttsReady;
    private volatile boolean busy;
    private int pendingSpeechSide = -1;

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

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            GeminiChat.init(getApplicationContext());
        } catch (Throwable ignored) {
        }
        try {
            getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        } catch (Throwable ignored) {
        }
        tts = new TextToSpeech(this, new TextToSpeech.OnInitListener() {
            @Override
            public void onInit(int s) {
                ttsReady = (s == TextToSpeech.SUCCESS);
            }
        });
        try {
            buildUi();
        } catch (Throwable t) {
            Toast.makeText(this, "خطأ في فتح الترجمة الصوتية: " + t, Toast.LENGTH_LONG).show();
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

    private LinearLayout pane(boolean first) {
        LinearLayout pane = new LinearLayout(this);
        pane.setOrientation(LinearLayout.VERTICAL);
        pane.setBackground(bg(0xFF111C2E, 14));
        pane.setPadding(dp(10), dp(8), dp(10), dp(8));

        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);

        TextView name = new TextView(this);
        name.setText(first ? "👤 الطرف الأول" : "👥 الطرف الثاني");
        name.setTextColor(first ? 0xFF22D3EE : 0xFFF59E0B);
        name.setTextSize(13f);
        name.setTypeface(Typeface.DEFAULT_BOLD);
        head.addView(name, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        final Spinner sp = new Spinner(this);
        String[] names = new String[LANGS.length];
        for (int i = 0; i < LANGS.length; i++) {
            names[i] = LANGS[i][0];
        }
        sp.setAdapter(new ArrayAdapter<String>(this,
                android.R.layout.simple_spinner_dropdown_item, names));
        sp.setSelection(first ? 0 : 1);
        head.addView(sp, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        pane.addView(head, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final ScrollView scroll = new ScrollView(this);
        scroll.setBackground(bg(0xFF0B1220, 10));
        final LinearLayout msgs = new LinearLayout(this);
        msgs.setOrientation(LinearLayout.VERTICAL);
        msgs.setPadding(dp(8), dp(6), dp(8), dp(6));
        scroll.addView(msgs, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        slp.topMargin = dp(6);
        slp.bottomMargin = dp(6);
        pane.addView(scroll, slp);

        final LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);

        final int side = first ? 0 : 1;

        TextView mic = new TextView(this);
        mic.setText("🎤");
        mic.setTextSize(18f);
        mic.setGravity(Gravity.CENTER);
        mic.setTextColor(Color.WHITE);
        mic.setBackground(bg(0xFFDC2626, 12));
        mic.setPadding(dp(10), dp(8), dp(10), dp(8));
        mic.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startSpeech(side);
            }
        });
        row.addView(mic, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final EditText in = new EditText(this);
        in.setHint(side == 0 ? "اكتب بلغتك…" : "Type in your language…");
        in.setHintTextColor(0xFF64748B);
        in.setTextColor(0xFFE2E8F0);
        in.setTextSize(14f);
        in.setMaxLines(3);
        in.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        in.setBackground(bg(0xFF1A2332, 10));
        in.setPadding(dp(10), dp(8), dp(10), dp(8));
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        ilp.leftMargin = dp(6);
        ilp.rightMargin = dp(6);
        row.addView(in, ilp);

        TextView send = new TextView(this);
        send.setText("إرسال ➤");
        send.setTextSize(12.5f);
        send.setGravity(Gravity.CENTER);
        send.setTextColor(Color.WHITE);
        send.setBackground(bg(0xFF16A34A, 12));
        send.setPadding(dp(10), dp(8), dp(10), dp(8));
        send.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sendText(side);
            }
        });
        row.addView(send, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        pane.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        if (first) {
            langA = sp;
            inputA = in;
            msgsA = msgs;
            scrollA = scroll;
        } else {
            langB = sp;
            inputB = in;
            msgsB = msgs;
            scrollB = scroll;
        }
        return pane;
    }

    private void buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0B1220);
        root.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        root.setFitsSystemWindows(true);
        root.setPadding(dp(10), dp(8), dp(10), dp(8));

        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(2), 0, dp(2), dp(6));

        TextView title = new TextView(this);
        title.setText("🎙️ ترجمة صوتية بين طرفين");
        title.setTextColor(0xFF22D3EE);
        title.setTextSize(15f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        bar.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView clear = new TextView(this);
        clear.setText("🗑");
        clear.setTextSize(14f);
        clear.setTextColor(0xFF94A3B8);
        clear.setPadding(dp(8), dp(4), dp(8), dp(4));
        clear.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                msgsA.removeAllViews();
                msgsB.removeAllViews();
            }
        });
        bar.addView(clear);
        root.addView(bar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout top = pane(true);
        LinearLayout bottom = pane(false);

        LinearLayout.LayoutParams p1 = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        p1.bottomMargin = dp(6);
        root.addView(top, p1);

        View divider = new View(this);
        divider.setBackgroundColor(0xFF24344E);
        root.addView(divider, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(1)));

        LinearLayout.LayoutParams p2 = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        p2.topMargin = dp(6);
        root.addView(bottom, p2);

        TextView hint = new TextView(this);
        hint.setText("كل طرف يتحدث أو يكتب بلغته — والطرف الآخر يقرأ ويسمع الترجمة بلغته");
        hint.setTextColor(0xFF64748B);
        hint.setTextSize(10.5f);
        hint.setGravity(Gravity.CENTER);
        hint.setPadding(0, dp(4), 0, 0);
        root.addView(hint, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        setContentView(root);
        addLine(msgsA, "جاهز — تحدث أو اكتب بالعربية ليُترجم للطرف الثاني", 0xFF94A3B8);
        addLine(msgsB, "Ready — speak or type in English to translate for the first person", 0xFF94A3B8);
    }

    // ------------------------------------------------------------ language helpers

    private int pos(Spinner sp) {
        int p = sp.getSelectedItemPosition();
        return p < 0 ? 0 : p;
    }

    private String name(int langIdx) {
        return LANGS[langIdx][1];
    }

    private String code(int langIdx) {
        return LANGS[langIdx][2];
    }

    // ------------------------------------------------------------ speech

    private void startSpeech(int side) {
        if (busy) {
            Toast.makeText(this, "⏳ انتظر انتهاء الترجمة الحالية", Toast.LENGTH_SHORT).show();
            return;
        }
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            pendingSpeechSide = side;
            requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, REQ_AUDIO);
            return;
        }
        launchRecognizer(side);
    }

    private void launchRecognizer(int side) {
        try {
            int srcLang = pos(side == 0 ? langA : langB);
            Intent i = new Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH);
            i.putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM);
            i.putExtra(RecognizerIntent.EXTRA_LANGUAGE, code(srcLang));
            i.putExtra(RecognizerIntent.EXTRA_LANGUAGE_PREFERENCE, code(srcLang));
            i.putExtra(RecognizerIntent.EXTRA_PROMPT, "🎤 تحدث باللغة المختارة");
            startActivityForResult(i, REQ_SPEECH + side);
        } catch (Throwable t) {
            Toast.makeText(this, "لا يوجد محرك تعرف صوتي على الجهاز", Toast.LENGTH_LONG).show();
        }
    }

    @Override
    public void onRequestPermissionsResult(int req, String[] perms, int[] grant) {
        super.onRequestPermissionsResult(req, perms, grant);
        if (req == REQ_AUDIO) {
            int side = pendingSpeechSide;
            pendingSpeechSide = -1;
            if (grant != null && grant.length > 0 && grant[0] == PackageManager.PERMISSION_GRANTED) {
                launchRecognizer(side < 0 ? 0 : side);
            } else {
                Toast.makeText(this, "يلزم إذن الميكروفون لاستخدام الصوت", Toast.LENGTH_LONG).show();
            }
        }
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req != REQ_SPEECH && req != REQ_SPEECH + 1) {
            return;
        }
        int side = req - REQ_SPEECH;
        if (res != RESULT_OK || data == null) {
            return;
        }
        ArrayList<String> results = data.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS);
        if (results == null || results.isEmpty() || results.get(0) == null) {
            return;
        }
        String text = results.get(0).trim();
        if (text.length() == 0) {
            return;
        }
        EditText in = side == 0 ? inputA : inputB;
        in.setText(text);
        sendText(side);
    }

    // ------------------------------------------------------------ translate

    private void sendText(final int side) {
        if (busy) {
            Toast.makeText(this, "⏳ انتظر انتهاء الترجمة الحالية", Toast.LENGTH_SHORT).show();
            return;
        }
        final EditText in = side == 0 ? inputA : inputB;
        final String txt = in.getText().toString().trim();
        if (txt.length() == 0) {
            return;
        }
        in.setText("");

        final int srcLang = pos(side == 0 ? langA : langB);
        final int tgtLang = pos(side == 0 ? langB : langA);
        if (srcLang == tgtLang) {
            Toast.makeText(this, "اختر لغتين مختلفتين للطرفين", Toast.LENGTH_SHORT).show();
            return;
        }
        busy = true;

        final LinearLayout srcMsgs = side == 0 ? msgsA : msgsB;
        final LinearLayout tgtMsgs = side == 0 ? msgsB : msgsA;
        addLine(srcMsgs, "🗣 " + txt, 0xFFE2E8F0);

        final TextView pending = new TextView(this);
        pending.setText("⏳ جارٍ الترجمة…");
        pending.setTextColor(0xFF86EFAC);
        pending.setTextSize(14.5f);
        pending.setPadding(dp(4), dp(4), dp(4), dp(6));
        pending.setTextDirection(View.TEXT_DIRECTION_ANY_RTL);
        tgtMsgs.addView(pending, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        scrollDown(side == 0 ? scrollB : scrollA);

        String prompt = "ترجم النص التالي من لغة (" + name(srcLang) + ") إلى لغة (" + name(tgtLang)
                + "). اكتب الترجمة فقط دون مقدمات أو شرح أو ملاحظات، وحافظ على المعنى الطبيعي:\n\n" + txt;

        final StringBuilder acc = new StringBuilder();
        try {
            GeminiChat.start("fast", null, prompt, null, "",
                    new Function1<String, Unit>() {
                        @Override
                        public Unit invoke(final String piece) {
                            runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    if (isFinishing()) {
                                        return;
                                    }
                                    acc.append(piece);
                                    pending.setText(acc.toString());
                                    scrollDown(side == 0 ? scrollB : scrollA);
                                }
                            });
                            return Unit.INSTANCE;
                        }
                    },
                    new Function2<String, Object, Unit>() {
                        @Override
                        public Unit invoke(final String text, final Object err) {
                            runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    busy = false;
                                    if (isFinishing()) {
                                        return;
                                    }
                                    if (err != null) {
                                        pending.setText("❌ " + errMsg(err));
                                        pending.setTextColor(0xFFFCA5A5);
                                        return;
                                    }
                                    String full = text != null && text.trim().length() > 0
                                            ? text.trim() : acc.toString().trim();
                                    pending.setText("🔊 " + full);
                                    pending.setTextColor(0xFFE2E8F0);
                                    scrollDown(side == 0 ? scrollB : scrollA);
                                    speak(full, code(tgtLang));
                                }
                            });
                            return Unit.INSTANCE;
                        }
                    });
        } catch (Throwable t) {
            busy = false;
            pending.setText("❌ خطأ: " + t);
            pending.setTextColor(0xFFFCA5A5);
        }
    }

    private void addLine(LinearLayout msgs, String text, int color) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextColor(color);
        t.setTextSize(14.5f);
        t.setPadding(dp(4), dp(4), dp(4), dp(6));
        t.setTextDirection(View.TEXT_DIRECTION_ANY_RTL);
        t.setTextIsSelectable(true);
        msgs.addView(t, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private void scrollDown(final ScrollView sv) {
        if (sv == null) {
            return;
        }
        sv.post(new Runnable() {
            @Override
            public void run() {
                try {
                    sv.fullScroll(View.FOCUS_DOWN);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private void speak(String text, String langCode) {
        try {
            if (!ttsReady || text == null || text.trim().length() == 0) {
                return;
            }
            String t = text.trim();
            if (t.length() > 3900) {
                t = t.substring(0, 3900);
            }
            tts.setLanguage(Locale.forLanguageTag(langCode));
            tts.speak(t, TextToSpeech.QUEUE_FLUSH, null, "voice_translate");
        } catch (Throwable ignored) {
        }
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
}
