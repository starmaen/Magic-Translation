package com.mastermod.survey;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.util.Linkify;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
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
 * Magic Translation — full AI chat window (Claude/DeepSeek style).
 * Streaming answers from the ACTIVE provider/model, elegant bubbles,
 * copy chips under every question and answer, clickable links, copy-conversation,
 * close with ✕. Independent conversation (general answers + standalone translations).
 */
public final class ChatWindow {

    private static volatile WindowManagerHolder H;

    private static final class WindowManagerHolder {
        android.view.WindowManager wm;
        LinearLayout root;
        LinearLayout messages;
        ScrollView scroll;
        EditText input;
        Button send;
        TextView subtitle;
    }

    private static final List<String[]> HISTORY = new ArrayList<>(); // [role, text]
    private static volatile boolean busy;
    private static volatile int generation;

    private ChatWindow() {
    }

    private static int dp(Context c, float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                c.getResources().getDisplayMetrics());
    }

    private static GradientDrawable bg(int color, float r, Context c) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(c, r));
        return d;
    }

    private static GradientDrawable chipBg(Context c) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(0x2294A3B8);              // translucent gray fill
        d.setCornerRadius(dp(c, 9));
        d.setStroke(dp(c, 1), 0x6694A3B8);   // translucent gray border
        return d;
    }

    // ---------------------------------------------------------------- show / hide

    public static void show(final Context ctx) {
        try {
            if (H != null && H.root != null) {
                hide();
            }
            final android.view.WindowManager wm =
                    (android.view.WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            if (wm == null) {
                return;
            }

            final LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable frame = new GradientDrawable();
            frame.setColor(0xF70B1220);
            frame.setCornerRadius(dp(ctx, 20));
            frame.setStroke(dp(ctx, 2), 0xFF22D3EE);
            root.setBackground(frame);
            root.setPadding(dp(ctx, 12), dp(ctx, 10), dp(ctx, 12), dp(ctx, 10));

            // ---------- header ----------
            LinearLayout header = new LinearLayout(ctx);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);

            LinearLayout titleWrap = new LinearLayout(ctx);
            titleWrap.setOrientation(LinearLayout.VERTICAL);
            TextView title = new TextView(ctx);
            title.setText("💬  محادثة الذكاء الاصطناعي");
            title.setTextColor(0xFF22D3EE);
            title.setTextSize(15f);
            title.setTypeface(Typeface.DEFAULT_BOLD);
            titleWrap.addView(title);
            TextView subtitle = new TextView(ctx);
            subtitle.setText(activeLabel(ctx));
            subtitle.setTextColor(0xFF16A34A);
            subtitle.setTextSize(10.5f);
            titleWrap.addView(subtitle);
            LinearLayout.LayoutParams twLp = new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            header.addView(titleWrap, twLp);

            Button copyAll = new Button(ctx);
            copyAll.setText("📋");
            copyAll.setTextSize(12f);
            copyAll.setAllCaps(false);
            copyAll.setTextColor(0xFFCBD5E1);
            copyAll.setBackground(chipBg(ctx));
            copyAll.setPadding(dp(ctx, 12), dp(ctx, 6), dp(ctx, 12), dp(ctx, 6));
            copyAll.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    copyConversation(ctx);
                }
            });
            header.addView(copyAll);

            Button clear = new Button(ctx);
            clear.setText("🗑");
            clear.setTextSize(12f);
            clear.setAllCaps(false);
            clear.setTextColor(0xFFF59E0B);
            clear.setBackground(chipBg(ctx));
            clear.setPadding(dp(ctx, 12), dp(ctx, 6), dp(ctx, 12), dp(ctx, 6));
            LinearLayout.LayoutParams cl1 = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            cl1.leftMargin = dp(ctx, 6);
            header.addView(clear, cl1);
            clear.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HISTORY.clear();
                    if (H != null) {
                        H.messages.removeAllViews();
                    }
                    Toast.makeText(ctx, "🗑 تم مسح المحادثة", Toast.LENGTH_SHORT).show();
                }
            });

            Button close = new Button(ctx);
            close.setText("✕");
            close.setTextSize(13f);
            close.setAllCaps(false);
            close.setTextColor(0xFFF87171);
            close.setBackground(chipBg(ctx));
            close.setPadding(dp(ctx, 12), dp(ctx, 5), dp(ctx, 12), dp(ctx, 5));
            LinearLayout.LayoutParams cl2 = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            cl2.leftMargin = dp(ctx, 6);
            header.addView(close, cl2);
            close.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    generation++;
                    hide();
                }
            });

            root.addView(header, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // ---------- messages ----------
            ScrollView scroll = new ScrollView(ctx);
            scroll.setVerticalScrollBarEnabled(false);
            LinearLayout messages = new LinearLayout(ctx);
            messages.setOrientation(LinearLayout.VERTICAL);
            scroll.addView(messages, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            sLp.topMargin = dp(ctx, 10);
            sLp.bottomMargin = dp(ctx, 10);
            root.addView(scroll, sLp);

            // ---------- input ----------
            LinearLayout inputRow = new LinearLayout(ctx);
            inputRow.setOrientation(LinearLayout.HORIZONTAL);
            inputRow.setGravity(Gravity.CENTER_VERTICAL);
            inputRow.setBackground(bg(0xFF111C2E, 14, ctx));
            inputRow.setPadding(dp(ctx, 6), dp(ctx, 4), dp(ctx, 6), dp(ctx, 4));

            final EditText input = new EditText(ctx);
            input.setHint("اسأل أي شيء… ترجمة، سؤال عام، أو ما تريد ✨");
            input.setHintTextColor(0xFF475569);
            input.setTextColor(0xFFE2E8F0);
            input.setTextSize(14f);
            input.setBackground(null);
            input.setMaxLines(4);
            input.setPadding(dp(ctx, 10), dp(ctx, 8), dp(ctx, 10), dp(ctx, 8));
            inputRow.addView(input, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            final Button send = new Button(ctx);
            send.setText("إرسال ➤");
            send.setTextSize(12.5f);
            send.setAllCaps(false);
            send.setTextColor(Color.WHITE);
            send.setBackground(bg(0xFF16A34A, 12, ctx));
            send.setPadding(dp(ctx, 16), dp(ctx, 10), dp(ctx, 16), dp(ctx, 10));
            inputRow.addView(send);

            root.addView(inputRow, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // ---------- window params ----------
            int w = (int) (ctx.getResources().getDisplayMetrics().widthPixels * 0.94);
            int h = (int) (ctx.getResources().getDisplayMetrics().heightPixels * 0.76);
            final android.view.WindowManager.LayoutParams params =
                    new android.view.WindowManager.LayoutParams(
                            w, h, 2038 /* TYPE_APPLICATION_OVERLAY */,
                            android.view.WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,
                            android.graphics.PixelFormat.TRANSLUCENT);
            params.gravity = Gravity.CENTER;
            params.softInputMode = android.view.WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE;

            // drag by header
            header.setOnTouchListener(new View.OnTouchListener() {
                float downX, downY;
                int startX, startY;

                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    switch (e.getAction()) {
                        case MotionEvent.ACTION_DOWN:
                            downX = e.getRawX();
                            downY = e.getRawY();
                            startX = params.x;
                            startY = params.y;
                            return true;
                        case MotionEvent.ACTION_MOVE:
                            params.x = startX + (int) (e.getRawX() - downX);
                            params.y = startY + (int) (e.getRawY() - downY);
                            params.gravity = Gravity.TOP | Gravity.START;
                            try {
                                wm.updateViewLayout(root, params);
                            } catch (Throwable ignored) {
                            }
                            return true;
                    }
                    return false;
                }
            });

            WindowManagerHolder holder = new WindowManagerHolder();
            holder.wm = wm;
            holder.root = root;
            holder.messages = messages;
            holder.scroll = scroll;
            holder.input = input;
            holder.send = send;
            holder.subtitle = subtitle;

            wm.addView(root, params);
            H = holder;

            // ---------- keyboard follow ----------
            final int baseHeight = h;
            root.getViewTreeObserver().addOnGlobalLayoutListener(
                    new android.view.ViewTreeObserver.OnGlobalLayoutListener() {
                        private boolean kbOpen = false;

                        @Override
                        public void onGlobalLayout() {
                            try {
                                if (H == null || H.root != root) {
                                    return;
                                }
                                Rect visible = new Rect();
                                root.getWindowVisibleDisplayFrame(visible);
                                int screenH = ctx.getResources().getDisplayMetrics().heightPixels;
                                int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
                                int kbHeight = screenH - visible.bottom;
                                boolean open = kbHeight > screenH / 6;
                                if (open && !kbOpen) {
                                    kbOpen = true;
                                    params.gravity = Gravity.TOP | Gravity.START;
                                    params.x = (screenW - params.width) / 2;
                                    params.y = Math.max(dp(ctx, 16), visible.top + dp(ctx, 8));
                                    params.height = Math.max(dp(ctx, 220),
                                            visible.bottom - params.y - dp(ctx, 8));
                                    wm.updateViewLayout(root, params);
                                    H.scroll.post(new Runnable() {
                                        @Override
                                        public void run() {
                                            try {
                                                H.scroll.fullScroll(View.FOCUS_DOWN);
                                            } catch (Throwable ignored) {
                                            }
                                        }
                                    });
                                } else if (!open && kbOpen) {
                                    kbOpen = false;
                                    params.gravity = Gravity.CENTER;
                                    params.x = 0;
                                    params.y = 0;
                                    params.height = baseHeight;
                                    wm.updateViewLayout(root, params);
                                }
                            } catch (Throwable ignored) {
                            }
                        }
                    });

            // send handlers
            View.OnClickListener sendClick = new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    String q = input.getText().toString().trim();
                    if (q.length() == 0) {
                        return;
                    }
                    input.setText("");
                    ask(ctx, q);
                }
            };
            send.setOnClickListener(sendClick);
            input.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                @Override
                public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                    if (actionId == EditorInfo.IME_ACTION_SEND) {
                        send.performClick();
                        return true;
                    }
                    return false;
                }
            });

            // welcome + restore visible history
            if (HISTORY.isEmpty()) {
                addBubble(ctx, "ai", "أهلاً بك! 👋\nأنا مساعد Magic Translation — أحادثك عبر "
                        + activeLabel(ctx) + ".\nاسألني أي شيء: ترجمة مستقلة، شرح، كتابة…", false);
            } else {
                for (String[] m : HISTORY) {
                    addBubble(ctx, m[0], m[1], false);
                }
            }
        } catch (Throwable t) {
            Toast.makeText(ctx, "خطأ في فتح المحادثة: " + t, Toast.LENGTH_LONG).show();
        }
    }

    public static void hide() {
        try {
            if (H != null && H.root != null && H.wm != null) {
                H.wm.removeView(H.root);
            }
        } catch (Throwable ignored) {
        }
        H = null;
    }

    private static String activeLabel(Context ctx) {
        try {
            ProviderStore.Provider p = ProviderStore.getActive(ctx);
            String m = p.model != null && p.model.length() > 0 ? p.model
                    : (p.builtin ? GeminiChat.prefModel : "");
            return p.name + (m.length() > 0 ? " • " + m : "");
        } catch (Throwable t) {
            return "Gemini";
        }
    }

    // ---------------------------------------------------------------- messages

    private static void addBubble(final Context ctx, String role, String text, boolean animate) {
        if (H == null) {
            return;
        }
        LinearLayout wrap = new LinearLayout(ctx);
        wrap.setOrientation(LinearLayout.VERTICAL);
        boolean user = "user".equals(role);
        wrap.setGravity(user ? Gravity.END : Gravity.START);
        LinearLayout.LayoutParams wLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        wLp.bottomMargin = dp(ctx, 12);
        H.messages.addView(wrap, wLp);

        TextView bubble = new TextView(ctx);
        bubble.setText(text);
        bubble.setTextSize(15f);
        bubble.setPadding(dp(ctx, 14), dp(ctx, 10), dp(ctx, 14), dp(ctx, 10));
        if (user) {
            bubble.setTextColor(0xFFF0FDF4);
            bubble.setBackground(bg(0xFF14532D, 16, ctx));
        } else {
            bubble.setTextColor(0xFFE2E8F0);
            bubble.setBackground(bg(0xFF111C2E, 16, ctx));
            bubble.setTextIsSelectable(true);
            bubble.setLinksClickable(true);
            bubble.setMovementMethod(LinkMovementMethod.getInstance());
            Linkify.addLinks(bubble, Linkify.WEB_URLS);
        }
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bLp.gravity = user ? Gravity.END : Gravity.START;
        bLp.bottomMargin = dp(ctx, 5);
        wrap.addView(bubble, bLp);

        // copy chips row — translucent gray marks below question and answer
        LinearLayout chips = new LinearLayout(ctx);
        chips.setOrientation(LinearLayout.HORIZONTAL);
        chips.setGravity(user ? Gravity.END : Gravity.START);

        Button copy = new Button(ctx);
        copy.setText("📋 نسخ");
        copy.setTextSize(10.5f);
        copy.setAllCaps(false);
        copy.setTextColor(0xFF94A3B8);
        copy.setBackground(chipBg(ctx));
        copy.setPadding(dp(ctx, 11), dp(ctx, 4), dp(ctx, 11), dp(ctx, 4));
        final String toCopy = text;
        copy.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                    cm.setPrimaryClip(ClipData.newPlainText("msg", toCopy));
                    Toast.makeText(ctx, "✅ تم النسخ", Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {
                }
            }
        });
        chips.addView(copy);

        if (!user) {
            Button regen = new Button(ctx);
            regen.setText("🔄 إعادة التوليد");
            regen.setTextSize(10.5f);
            regen.setAllCaps(false);
            regen.setTextColor(0xFF94A3B8);
            regen.setBackground(chipBg(ctx));
            regen.setPadding(dp(ctx, 11), dp(ctx, 4), dp(ctx, 11), dp(ctx, 4));
            LinearLayout.LayoutParams rLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rLp.leftMargin = dp(ctx, 6);
            chips.addView(regen, rLp);
            regen.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    regenerate(ctx);
                }
            });
        }

        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cLp.gravity = user ? Gravity.END : Gravity.START;
        wrap.addView(chips, cLp);

        if (animate && H != null) {
            H.scroll.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        H.scroll.fullScroll(View.FOCUS_DOWN);
                    } catch (Throwable ignored) {
                    }
                }
            });
        }
    }

    // ---------------------------------------------------------------- ask / stream

    private static void ask(final Context ctx, final String question) {
        if (busy) {
            Toast.makeText(ctx, "⏳ انتظر انتهاء الرد الحالي", Toast.LENGTH_SHORT).show();
            return;
        }
        busy = true;
        HISTORY.add(new String[]{"user", question});
        addBubble(ctx, "user", question, true);
        stream(ctx, question, true);
    }

    private static void regenerate(final Context ctx) {
        if (busy) {
            Toast.makeText(ctx, "⏳ انتظر انتهاء الرد الحالي", Toast.LENGTH_SHORT).show();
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
        stream(ctx, lastQ, false);
    }

    private static void stream(final Context ctx, final String question, final boolean newTurn) {
        final int gen = ++generation;
        final TextView bubble = newStreamingBubble(ctx);
        final StringBuilder answer = new StringBuilder();

        // history BEFORE this question (for context)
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
                            post(new Runnable() {
                                @Override
                                public void run() {
                                    if (gen != generation || H == null) {
                                        return;
                                    }
                                    answer.append(piece);
                                    bubble.append(piece);
                                    H.scroll.post(new Runnable() {
                                        @Override
                                        public void run() {
                                            try {
                                                H.scroll.fullScroll(View.FOCUS_DOWN);
                                            } catch (Throwable ignored) {
                                            }
                                        }
                                    });
                                }
                            });
                            return Unit.INSTANCE;
                        }
                    },
                    new Function2<String, Object, Unit>() {
                        @Override
                        public Unit invoke(final String text, final Object err) {
                            post(new Runnable() {
                                @Override
                                public void run() {
                                    busy = false;
                                    if (gen != generation || H == null) {
                                        return;
                                    }
                                    if (err != null) {
                                        bubble.setText("❌ " + errText(err));
                                        bubble.setTextColor(0xFFFCA5A5);
                                    } else {
                                        String full = text != null && text.length() > 0
                                                ? text : answer.toString();
                                        bubble.setText(full);
                                        Linkify.addLinks(bubble, Linkify.WEB_URLS);
                                        if (newTurn) {
                                            HISTORY.add(new String[]{"assistant", full});
                                        } else {
                                            // replace previous assistant answer
                                            for (int i = HISTORY.size() - 1; i >= 0; i--) {
                                                if ("assistant".equals(HISTORY.get(i)[0])) {
                                                    HISTORY.remove(i);
                                                    break;
                                                }
                                            }
                                            HISTORY.add(new String[]{"assistant", full});
                                        }
                                    }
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

    private static TextView newStreamingBubble(final Context ctx) {
        if (H == null) {
            return new TextView(ctx);
        }
        LinearLayout wrap = new LinearLayout(ctx);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setGravity(Gravity.START);
        LinearLayout.LayoutParams wLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        wLp.bottomMargin = dp(ctx, 12);
        H.messages.addView(wrap, wLp);

        final TextView bubble = new TextView(ctx);
        bubble.setText("…");
        bubble.setTextSize(15f);
        bubble.setTextColor(0xFFE2E8F0);
        bubble.setPadding(dp(ctx, 14), dp(ctx, 10), dp(ctx, 14), dp(ctx, 10));
        bubble.setBackground(bg(0xFF111C2E, 16, ctx));
        bubble.setTextIsSelectable(true);
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bLp.gravity = Gravity.START;
        wrap.addView(bubble, bLp);

        H.scroll.post(new Runnable() {
            @Override
            public void run() {
                try {
                    H.scroll.fullScroll(View.FOCUS_DOWN);
                } catch (Throwable ignored) {
                }
            }
        });
        return bubble;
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

    private static void copyConversation(Context ctx) {
        try {
            if (HISTORY.isEmpty()) {
                Toast.makeText(ctx, "المحادثة فارغة", Toast.LENGTH_SHORT).show();
                return;
            }
            StringBuilder sb = new StringBuilder("محادثة Magic Translation\n\n");
            for (String[] m : HISTORY) {
                sb.append("أنت: ").append(m[1]).append('\n');
                if (!"user".equals(m[0])) {
                    // already added above? fix: only add assistant separately
                }
            }
            // proper formatting
            sb = new StringBuilder("محادثة Magic Translation\n\n");
            for (String[] m : HISTORY) {
                sb.append("user".equals(m[0]) ? "أنت: " : "المساعد: ")
                        .append(m[1]).append("\n\n");
            }
            ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
            cm.setPrimaryClip(ClipData.newPlainText("chat", sb.toString()));
            Toast.makeText(ctx, "✅ تم نسخ المحادثة كاملة", Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }

    private static void post(Runnable r) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(r);
    }
}
