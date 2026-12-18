package com.mastermod.survey;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.util.Linkify;
import android.text.method.LinkMovementMethod;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;

/**
 * Magic Translation — standalone full-screen AI chat.
 * A normal activity inside the app (not an overlay), opened from the home screen.
 */
public final class ChatActivity extends Activity {

    private static final int BG = 0xFF0F172A;
    private static final int SURFACE = 0xFF1A2332;
    private static final int SURFACE2 = 0xFF141C2B;
    private static final int GRAY = 0xFF94A3B8;
    private static final int DIM = 0xFF64748B;
    private static final int TEXT = 0xFFE2E8F0;

    private static final List<String[]> HISTORY = new ArrayList<>();

    private LinearLayout messages;
    private ScrollView scroll;
    private EditText input;
    private boolean busy;
    private int generation;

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

    private TextView chip(String text, View.OnClickListener click) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextSize(12.5f);
        t.setTextColor(GRAY);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(10), dp(5), dp(10), dp(5));
        GradientDrawable d = new GradientDrawable();
        d.setColor(0x00000000);
        d.setCornerRadius(dp(10));
        d.setStroke(dp(1), 0x2294A3B8);
        t.setBackground(d);
        t.setClickable(true);
        if (click != null) {
            t.setOnClickListener(click);
        }
        return t;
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
        try {
            buildUi();
        } catch (Throwable t) {
            Toast.makeText(this, "خطأ في فتح المحادثة: " + t, Toast.LENGTH_LONG).show();
        }
    }

    private void buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG);
        root.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        root.setFitsSystemWindows(true);
        root.setPadding(dp(12), dp(8), dp(12), dp(8));

        // ---- top bar ----
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(2), dp(2), dp(2), dp(6));

        TextView dot = new TextView(this);
        GradientDrawable dd = new GradientDrawable();
        dd.setShape(GradientDrawable.OVAL);
        dd.setColor(0xFF16A34A);
        dot.setBackground(dd);
        LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(8), dp(8));
        dotLp.leftMargin = dp(4);
        dotLp.rightMargin = dp(8);
        bar.addView(dot, dotLp);

        TextView title = new TextView(this);
        title.setText("🤖 محادثة الذكاء الاصطناعي");
        title.setTextColor(TEXT);
        title.setTextSize(15f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        bar.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        bar.addView(chip("📋", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                copyConversation();
            }
        }));
        LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sp.leftMargin = dp(5);
        bar.addView(chip("🗑", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HISTORY.clear();
                messages.removeAllViews();
                addWelcome();
                Toast.makeText(ChatActivity.this, "🗑 تم مسح المحادثة", Toast.LENGTH_SHORT).show();
            }
        }), sp);

        root.addView(bar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---- messages ----
        scroll = new ScrollView(this);
        scroll.setVerticalScrollBarEnabled(false);
        messages = new LinearLayout(this);
        messages.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(messages, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        sLp.topMargin = dp(4);
        sLp.bottomMargin = dp(8);
        root.addView(scroll, sLp);

        // ---- input bar ----
        LinearLayout inputRow = new LinearLayout(this);
        inputRow.setOrientation(LinearLayout.HORIZONTAL);
        inputRow.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable inputBg = new GradientDrawable();
        inputBg.setColor(SURFACE);
        inputBg.setCornerRadius(dp(12));
        inputBg.setStroke(dp(1), 0x4494A3B8);
        inputRow.setBackground(inputBg);
        inputRow.setPadding(dp(8), dp(4), dp(8), dp(4));

        input = new EditText(this);
        input.setHint("اسأل أي شيء…");
        input.setHintTextColor(DIM);
        input.setTextColor(TEXT);
        input.setTextSize(14f);
        input.setBackground(null);
        input.setMaxLines(4);
        input.setPadding(dp(10), dp(8), dp(10), dp(8));
        inputRow.addView(input, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        final TextView send = chip("إرسال ➤", null);
        send.setTextColor(TEXT);
        send.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sendMessage();
            }
        });
        inputRow.addView(send, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        input.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            @Override
            public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                if (actionId == EditorInfo.IME_ACTION_SEND) {
                    sendMessage();
                    return true;
                }
                return false;
            }
        });

        root.addView(inputRow, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        setContentView(root);

        if (HISTORY.isEmpty()) {
            addWelcome();
        } else {
            for (String[] m : HISTORY) {
                addBubble(m[0], m[1]);
            }
            scrollDown();
        }
    }

    private void addWelcome() {
        addBubble("assistant", "أهلاً بك! 👋\nاسألني أي شيء: ترجمة مستقلة، سؤال عام، كتابة…");
    }

    private void sendMessage() {
        final String q = input.getText().toString().trim();
        if (q.length() == 0) {
            return;
        }
        if (busy) {
            Toast.makeText(this, "⏳ انتظر انتهاء الرد الحالي", Toast.LENGTH_SHORT).show();
            return;
        }
        input.setText("");
        busy = true;
        HISTORY.add(new String[]{"user", q});
        addBubble("user", q);
        stream(q, true);
        scrollDown();
    }

    private void addBubble(final String role, String text) {
        final boolean user = "user".equals(role);
        LinearLayout wrap = new LinearLayout(this);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setGravity(user ? Gravity.END : Gravity.START);
        LinearLayout.LayoutParams wLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        wLp.bottomMargin = dp(10);
        messages.addView(wrap, wLp);

        TextView bubble = new TextView(this);
        bubble.setText(text);
        bubble.setTextSize(15f);
        bubble.setPadding(dp(14), dp(10), dp(14), dp(10));
        bubble.setTextColor(TEXT);
        if (user) {
            bubble.setBackground(bg(SURFACE, 16));
        } else {
            bubble.setBackground(bg(SURFACE2, 16));
            bubble.setTextIsSelectable(true);
            bubble.setLinksClickable(true);
            bubble.setMovementMethod(LinkMovementMethod.getInstance());
            Linkify.addLinks(bubble, Linkify.WEB_URLS);
        }
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bLp.gravity = user ? Gravity.END : Gravity.START;
        bLp.bottomMargin = dp(4);
        wrap.addView(bubble, bLp);

        LinearLayout chips = new LinearLayout(this);
        chips.setOrientation(LinearLayout.HORIZONTAL);
        chips.setGravity(user ? Gravity.END : Gravity.START);
        final String toCopy = text;
        TextView copy = chip("📋 نسخ", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
                    cm.setPrimaryClip(ClipData.newPlainText("msg", toCopy));
                    Toast.makeText(ChatActivity.this, "✅ تم النسخ", Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {
                }
            }
        });
        chips.addView(copy);
        if (!user) {
            LinearLayout.LayoutParams rLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rLp.leftMargin = dp(5);
            chips.addView(chip("🔄 إعادة", new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    regenerate();
                }
            }), rLp);
        }
        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cLp.gravity = user ? Gravity.END : Gravity.START;
        wrap.addView(chips, cLp);
    }

    private void regenerate() {
        if (busy) {
            Toast.makeText(this, "⏳ انتظر انتهاء الرد الحالي", Toast.LENGTH_SHORT).show();
            return;
        }
        String lastQ = null;
        for (int i = HISTORY.size() - 1; i >= 0; i--) {
            if ("user".equals(HISTORY.get(i)[0])) {
                lastQ = HISTORY.get(i)[1];
                break;
            }
        }
        if (lastQ == null) {
            return;
        }
        busy = true;
        stream(lastQ, false);
    }

    private void stream(final String question, final boolean newTurn) {
        final int gen = ++generation;
        final TextView bubble = newStreamingBubble();
        final StringBuilder answer = new StringBuilder();

        final List<kotlin.Pair<String, String>> hist = new ArrayList<>();
        int limit = HISTORY.size() - (newTurn ? 1 : 0);
        for (int i = 0; i < limit; i++) {
            String[] m = HISTORY.get(i);
            String role = "user".equals(m[0]) ? "user" : "model";
            hist.add(new kotlin.Pair<String, String>(role, m[1]));
        }

        try {
            GeminiChat.start("fast", hist, question, null, "",
                    new Function1<String, Unit>() {
                        @Override
                        public Unit invoke(final String piece) {
                            runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    if (gen != generation) {
                                        return;
                                    }
                                    answer.append(piece);
                                    bubble.append(piece);
                                    scrollDown();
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
                                    if (gen != generation || isFinishing()) {
                                        return;
                                    }
                                    if (err != null) {
                                        bubble.setText("❌ " + errText(err));
                                        bubble.setTextColor(GRAY);
                                    } else {
                                        String full = text != null && text.length() > 0
                                                ? text : answer.toString();
                                        bubble.setText(full);
                                        Linkify.addLinks(bubble, Linkify.WEB_URLS);
                                        if (!newTurn) {
                                            for (int i = HISTORY.size() - 1; i >= 0; i--) {
                                                if ("assistant".equals(HISTORY.get(i)[0])) {
                                                    HISTORY.remove(i);
                                                    break;
                                                }
                                            }
                                        }
                                        HISTORY.add(new String[]{"assistant", full});
                                    }
                                    scrollDown();
                                }
                            });
                            return Unit.INSTANCE;
                        }
                    });
        } catch (Throwable t) {
            busy = false;
            bubble.setText("❌ خطأ: " + t);
        }
    }

    private TextView newStreamingBubble() {
        LinearLayout wrap = new LinearLayout(this);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setGravity(Gravity.START);
        LinearLayout.LayoutParams wLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        wLp.bottomMargin = dp(10);
        messages.addView(wrap, wLp);

        final TextView bubble = new TextView(this);
        bubble.setText("…");
        bubble.setTextSize(15f);
        bubble.setTextColor(TEXT);
        bubble.setPadding(dp(14), dp(10), dp(14), dp(10));
        bubble.setBackground(bg(SURFACE2, 16));
        bubble.setTextIsSelectable(true);
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bLp.gravity = Gravity.START;
        wrap.addView(bubble, bLp);
        scrollDown();
        return bubble;
    }

    private void scrollDown() {
        scroll.post(new Runnable() {
            @Override
            public void run() {
                try {
                    scroll.fullScroll(View.FOCUS_DOWN);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static String errText(Object err) {
        String s = String.valueOf(err);
        if (s.contains("network")) {
            return "تعذّر الاتصال بالإنترنت";
        }
        if (s.contains("auth")) {
            return "المفتاح غير صالح — تحقق من المنصة في الإعدادات";
        }
        if (s.contains("payment")) {
            return "الرصيد غير كافٍ في المنصة الحالية";
        }
        if (s.contains("limit")) {
            return "تم تجاوز الحد المسموح — انتظر قليلًا";
        }
        if (s.contains("nokey")) {
            return "لا توجد منصة مفعّلة — اختر منصة من الإعدادات";
        }
        return "حدث خطأ أثناء الرد";
    }

    private void copyConversation() {
        try {
            if (HISTORY.isEmpty()) {
                Toast.makeText(this, "المحادثة فارغة", Toast.LENGTH_SHORT).show();
                return;
            }
            StringBuilder sb = new StringBuilder("محادثة Magic Translation\n\n");
            for (String[] m : HISTORY) {
                sb.append("user".equals(m[0]) ? "أنت: " : "المساعد: ")
                        .append(m[1]).append("\n\n");
            }
            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            cm.setPrimaryClip(ClipData.newPlainText("chat", sb.toString()));
            Toast.makeText(this, "✅ تم نسخ المحادثة كاملة", Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }
}
