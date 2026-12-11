package com.mastermod.survey;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.util.Linkify;
import android.text.method.LinkMovementMethod;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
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
 * Magic Translation — full-screen AI chat (elegant, unified soft-gray design).
 * Fills the screen with only small top/bottom margins, a slim integrated top bar,
 * soft-gray icons inside the flow, streaming answers from the active provider,
 * copy chips under every message, clickable links, keyboard-follow.
 */
public final class ChatWindow {

    // unified soft-gray palette
    private static final int BG = 0xFF0F172A;          // window background
    private static final int SURFACE = 0xFF1A2332;      // raised surfaces (user bubble / input)
    private static final int SURFACE2 = 0xFF141C2B;     // subtle surfaces (ai bubble)
    private static final int GRAY = 0xFF94A3B8;         // soft gray text/icons
    private static final int DIM = 0xFF64748B;          // dim gray
    private static final int TEXT = 0xFFE2E8F0;         // main text

    private static volatile WindowManagerHolder H;

    private static final class WindowManagerHolder {
        android.view.WindowManager wm;
        LinearLayout root;
        LinearLayout messages;
        ScrollView scroll;
        EditText input;
    }

    private static final List<String[]> HISTORY = new ArrayList<>();
    private static volatile boolean busy;
    private static volatile int generation;

    private ChatWindow() {
    }

    interface InsetSink {
        void onBottom(int bottomPx);
    }

    /** true physical screen size incl. system bars (API 17 getRealSize via reflection). */
    private static int[] realSize(android.view.WindowManager wm) {
        android.graphics.Point pt = new android.graphics.Point();
        try {
            java.lang.reflect.Method m =
                    android.view.Display.class.getMethod("getRealSize", android.graphics.Point.class);
            m.invoke(wm.getDefaultDisplay(), pt);
        } catch (Throwable t) {
            try {
                android.util.DisplayMetrics dm = new android.util.DisplayMetrics();
                wm.getDefaultDisplay().getMetrics(dm);
                pt.x = dm.widthPixels;
                pt.y = dm.heightPixels;
            } catch (Throwable ignored) {
            }
        }
        return new int[]{pt.x, pt.y};
    }

    /** keyboard/system-bar bottom inset watcher (View.OnApplyWindowInsetsListener via reflection). */
    private static void watchInsets(View root, final InsetSink sink) {
        try {
            final Class<?> iface = Class.forName("android.view.View$OnApplyWindowInsetsListener");
            Object proxy = java.lang.reflect.Proxy.newProxyInstance(
                    iface.getClassLoader(), new Class<?>[]{iface},
                    new java.lang.reflect.InvocationHandler() {
                        @Override
                        public Object invoke(Object p, java.lang.reflect.Method mm, Object[] args) {
                            try {
                                if (args != null && args.length == 2 && args[1] != null
                                        && "onApplyWindowInsets".equals(mm.getName())) {
                                    Object insets = args[1];
                                    Object val = insets.getClass()
                                            .getMethod("getSystemWindowInsetBottom")
                                            .invoke(insets);
                                    sink.onBottom((Integer) val);
                                }
                            } catch (Throwable ignored) {
                            }
                            return args != null && args.length == 2 ? args[1] : null;
                        }
                    });
            View.class.getMethod("setOnApplyWindowInsetsListener", iface).invoke(root, proxy);
        } catch (Throwable ignored) {
        }
    }

    private static int resId(Context c, String name, int fallback) {
        try {
            int id = c.getResources().getIdentifier(name, "dimen", "android");
            if (id > 0) {
                return c.getResources().getDimensionPixelSize(id);
            }
        } catch (Throwable ignored) {
        }
        return fallback;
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

    /** slim, elegant, soft-gray icon chip */
    private static TextView iconChip(final Context ctx, String text, final Runnable onClick) {
        TextView t = new TextView(ctx);
        t.setText(text);
        t.setTextSize(13f);
        t.setTextColor(GRAY);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(ctx, 11), dp(ctx, 5), dp(ctx, 11), dp(ctx, 5));
        GradientDrawable d = new GradientDrawable();
        d.setColor(0x00000000);
        d.setCornerRadius(dp(ctx, 10));
        d.setStroke(dp(ctx, 1), 0x2294A3B8);
        t.setBackground(d);
        t.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (onClick != null) {
                    onClick.run();
                }
            }
        });
        return t;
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

            // true physical screen (incl. status + nav bars) — reflection-safe
            final int[] realSz = realSize(wm);
            final int screenW = realSz[0];
            final int screenH = realSz[1];
            final int statusH = resId(ctx, "status_bar_height", dp(ctx, 28));
            final int navH = Math.max(resId(ctx, "navigation_bar_height", 0),
                    screenH - ctx.getResources().getDisplayMetrics().heightPixels);
            final int topMargin = statusH + dp(ctx, 4);   // tiny gap under the clock
            final int tinyGap = dp(ctx, 4);               // tiny gap above keyboard/nav
            final int bottomMargin = navH + tinyGap;

            final LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setBackgroundColor(BG);
            GradientDrawable frame = new GradientDrawable();
            frame.setColor(BG);
            frame.setCornerRadius(dp(ctx, 10));
            root.setBackground(frame);
            root.setPadding(dp(ctx, 12), dp(ctx, 6), dp(ctx, 12), dp(ctx, 8));

            // ---------- slim integrated top bar ----------
            LinearLayout bar = new LinearLayout(ctx);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setGravity(Gravity.CENTER_VERTICAL);
            bar.setPadding(dp(ctx, 2), dp(ctx, 2), dp(ctx, 2), dp(ctx, 6));

            TextView dot = new TextView(ctx);
            GradientDrawable dd = new GradientDrawable();
            dd.setShape(GradientDrawable.OVAL);
            dd.setColor(0xFF16A34A);
            dot.setBackground(dd);
            LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(ctx, 7), dp(ctx, 7));
            dotLp.rightMargin = dp(ctx, 7);
            bar.addView(dot, dotLp);

            TextView title = new TextView(ctx);
            title.setText("المحادثة");
            title.setTextColor(TEXT);
            title.setTextSize(13f);
            title.setTypeface(Typeface.DEFAULT_BOLD);
            LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            bar.addView(title, tLp);

            bar.addView(iconChip(ctx, "📋", new Runnable() {
                @Override
                public void run() {
                    copyConversation(ctx);
                }
            }));
            LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            sp.leftMargin = dp(ctx, 5);
            bar.addView(iconChip(ctx, "🗑", new Runnable() {
                @Override
                public void run() {
                    HISTORY.clear();
                    if (H != null) {
                        H.messages.removeAllViews();
                    }
                    Toast.makeText(ctx, "🗑 تم مسح المحادثة", Toast.LENGTH_SHORT).show();
                }
            }), sp);
            LinearLayout.LayoutParams sp2 = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            sp2.leftMargin = dp(ctx, 5);
            bar.addView(iconChip(ctx, "✕", new Runnable() {
                @Override
                public void run() {
                    generation++;
                    hide();
                }
            }), sp2);

            root.addView(bar, new LinearLayout.LayoutParams(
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
            sLp.topMargin = dp(ctx, 4);
            sLp.bottomMargin = dp(ctx, 8);
            root.addView(scroll, sLp);

            // ---------- slim input bar ----------
            LinearLayout inputRow = new LinearLayout(ctx);
            inputRow.setOrientation(LinearLayout.HORIZONTAL);
            inputRow.setGravity(Gravity.CENTER_VERTICAL);
            GradientDrawable inputBg = new GradientDrawable();
            inputBg.setColor(SURFACE);
            inputBg.setCornerRadius(dp(ctx, 12));
            inputBg.setStroke(dp(ctx, 1), 0x4494A3B8);
            inputRow.setBackground(inputBg);
            inputRow.setMinimumHeight(dp(ctx, 48));
            inputRow.setPadding(dp(ctx, 8), dp(ctx, 4), dp(ctx, 8), dp(ctx, 4));

            final EditText input = new EditText(ctx);
            input.setHint("اسأل أي شيء…");
            input.setHintTextColor(DIM);
            input.setTextColor(TEXT);
            input.setTextSize(14f);
            input.setBackground(null);
            input.setMaxLines(4);
            input.setPadding(dp(ctx, 10), dp(ctx, 8), dp(ctx, 10), dp(ctx, 8));
            inputRow.addView(input, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            final TextView send = iconChip(ctx, "إرسال ➤", null);
            send.setTextColor(TEXT);
            send.setTextSize(12.5f);
            LinearLayout.LayoutParams sendLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            inputRow.addView(send, sendLp);

            root.addView(inputRow, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // ---------- window: full screen with top/bottom margins only ----------
            final android.view.WindowManager.LayoutParams params =
                    new android.view.WindowManager.LayoutParams(
                            screenW, screenH - topMargin - bottomMargin,
                            2038 /* TYPE_APPLICATION_OVERLAY */,
                            android.view.WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,
                            android.graphics.PixelFormat.TRANSLUCENT);
            params.gravity = Gravity.TOP | Gravity.START;
            params.x = 0;
            params.y = topMargin;
            params.softInputMode = android.view.WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE;

            WindowManagerHolder holder = new WindowManagerHolder();
            holder.wm = wm;
            holder.root = root;
            holder.messages = messages;
            holder.scroll = scroll;
            holder.input = input;

            wm.addView(root, params);
            H = holder;

            // ---------- layered keyboard/screen tracking (input bar ALWAYS visible) ----------
            final int baseHeight = screenH - topMargin - bottomMargin;

            // one place that resizes the window: bottomLimit = what covers the bottom
            // (keyboard height when typing, else the nav bar) — tiny gap above it
            final Runnable[] applyBottom = new Runnable[1];
            final int[] lastBottom = new int[]{bottomMargin};
            applyBottom[0] = new Runnable() {
                @Override
                public void run() {
                    try {
                        if (H == null || H.root != root) {
                            return;
                        }
                        int limit = lastBottom[0];
                        params.gravity = Gravity.TOP | Gravity.START;
                        params.x = 0;
                        params.y = topMargin;
                        params.width = screenW;
                        params.height = Math.max(dp(ctx, 180), screenH - topMargin - limit - tinyGap);
                        wm.updateViewLayout(root, params);
                    } catch (Throwable ignored) {
                    }
                }
            };

            // layer 1 (primary): window insets via reflection — reliable for overlay windows
            watchInsets(root, new InsetSink() {
                @Override
                public void onBottom(int bottomPx) {
                    lastBottom[0] = Math.max(navH, bottomPx);
                    applyBottom[0].run();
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
            });

            // layer 2 (fallback): visible display frame
            root.getViewTreeObserver().addOnGlobalLayoutListener(
                    new android.view.ViewTreeObserver.OnGlobalLayoutListener() {
                        @Override
                        public void onGlobalLayout() {
                            try {
                                if (H == null || H.root != root) {
                                    return;
                                }
                                Rect visible = new Rect();
                                root.getWindowVisibleDisplayFrame(visible);
                                if (visible.bottom <= dp(ctx, 200)) {
                                    return;
                                }
                                int guess = screenH - visible.bottom;
                                if (guess > navH + dp(ctx, 50)) {
                                    // clearly a keyboard
                                    lastBottom[0] = guess;
                                } else {
                                    lastBottom[0] = navH;
                                }
                                applyBottom[0].run();
                            } catch (Throwable ignored) {
                            }
                        }
                    });

            // ---------- send handlers ----------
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

            // ---------- welcome / restore ----------
            if (HISTORY.isEmpty()) {
                addBubble(ctx, "ai", "أهلاً بك! 👋\nاسألني أي شيء: ترجمة مستقلة، سؤال عام، كتابة…", false);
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
        wLp.bottomMargin = dp(ctx, 10);
        H.messages.addView(wrap, wLp);

        TextView bubble = new TextView(ctx);
        bubble.setText(text);
        bubble.setTextSize(15f);
        bubble.setPadding(dp(ctx, 14), dp(ctx, 10), dp(ctx, 14), dp(ctx, 10));
        bubble.setTextColor(TEXT);
        if (user) {
            bubble.setBackground(bg(SURFACE, 16, ctx));
        } else {
            bubble.setBackground(bg(SURFACE2, 16, ctx));
            bubble.setTextIsSelectable(true);
            bubble.setLinksClickable(true);
            bubble.setMovementMethod(LinkMovementMethod.getInstance());
            Linkify.addLinks(bubble, Linkify.WEB_URLS);
        }
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bLp.gravity = user ? Gravity.END : Gravity.START;
        bLp.bottomMargin = dp(ctx, 4);
        wrap.addView(bubble, bLp);

        // soft-gray copy chip under question and answer
        LinearLayout chips = new LinearLayout(ctx);
        chips.setOrientation(LinearLayout.HORIZONTAL);
        chips.setGravity(user ? Gravity.END : Gravity.START);

        final String toCopy = text;
        chips.addView(iconChip(ctx, "📋 نسخ", new Runnable() {
            @Override
            public void run() {
                try {
                    ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                    cm.setPrimaryClip(ClipData.newPlainText("msg", toCopy));
                    Toast.makeText(ctx, "✅ تم النسخ", Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {
                }
            }
        }));

        if (!user) {
            LinearLayout.LayoutParams rLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rLp.leftMargin = dp(ctx, 5);
            chips.addView(iconChip(ctx, "🔄 إعادة", new Runnable() {
                @Override
                public void run() {
                    regenerate(ctx);
                }
            }), rLp);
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
                                        bubble.setTextColor(GRAY);
                                    } else {
                                        String full = text != null && text.length() > 0
                                                ? text : answer.toString();
                                        bubble.setText(full);
                                        Linkify.addLinks(bubble, Linkify.WEB_URLS);
                                        if (newTurn) {
                                            HISTORY.add(new String[]{"assistant", full});
                                        } else {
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
        wLp.bottomMargin = dp(ctx, 10);
        H.messages.addView(wrap, wLp);

        final TextView bubble = new TextView(ctx);
        bubble.setText("…");
        bubble.setTextSize(15f);
        bubble.setTextColor(TEXT);
        bubble.setPadding(dp(ctx, 14), dp(ctx, 10), dp(ctx, 14), dp(ctx, 10));
        bubble.setBackground(bg(SURFACE2, 16, ctx));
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
