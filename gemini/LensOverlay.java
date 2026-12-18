package com.mastermod.survey;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;

/**
 * Magic Translation — independent partial-translation lens.
 * A resizable frame you place over ANY text and tap translate: only that region is captured
 * and the translation appears INSIDE the same frame (it grows to fit the text).
 * Works with or without the floating ball (falls back to {@link CaptureService}).
 */
public final class LensOverlay {

    private static final String PROMPT =
            "هذه صورة لجزء من شاشة. ترجم النص الظاهر فيها إلى العربية فقط، "
                    + "واكتب الترجمة فقط دون مقدمات أو شرح. إذا لم يكن هناك نص فاكتب: لا يوجد نص.";

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static volatile WindowManager wm;
    private static volatile LinearLayout lensView;
    private static volatile WindowManager.LayoutParams lensParams;
    private static volatile LinearLayout.LayoutParams zoneLp;
    private static volatile ScrollView zoneScroll;
    private static volatile TextView zoneText;
    private static volatile TextView hintView;
    private static volatile int headerH;
    private static volatile int baseZoneH;
    private static volatile View tabView;
    private static volatile WindowManager.LayoutParams tabParams;
    private static volatile boolean collapsed;

    private static volatile boolean pendingLens;
    private static volatile String lastTranslation = "";
    private static volatile Context lastCtx;

    private LensOverlay() {
    }

    private static int dp(Context c, float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                c.getResources().getDisplayMetrics());
    }

    private static GradientDrawable bg(int color, float radiusDp, Context c) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(c, radiusDp));
        return d;
    }

    // ---------------------------------------------------------------- show lens

    public static void show(final Context ctx) {
        try {
            hide();
            lastCtx = ctx;
            final WindowManager manager = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            if (manager == null) {
                return;
            }

            final LinearLayout box = new LinearLayout(ctx);
            box.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable frame = new GradientDrawable();
            frame.setColor(0x550F172A);
            frame.setCornerRadius(dp(ctx, 16));
            frame.setStroke(dp(ctx, 3), 0xFF22C55E);
            box.setBackground(frame);
            box.setPadding(dp(ctx, 6), dp(ctx, 6), dp(ctx, 6), dp(ctx, 6));

            // ---- header (drag to move) ----
            final LinearLayout header = new LinearLayout(ctx);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            header.setBackground(bg(0xE60F172A, 12, ctx));
            header.setPadding(dp(ctx, 10), dp(ctx, 4), dp(ctx, 6), dp(ctx, 4));

            final TextView hint = new TextView(ctx);
            hint.setText("✂️ حرّك ووسّع الإطار فوق النص");
            hint.setTextColor(0xFF86EFAC);
            hint.setTextSize(11.5f);
            hint.setTypeface(Typeface.DEFAULT_BOLD);
            hint.setSingleLine(true);
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                    0, WindowManager.LayoutParams.WRAP_CONTENT, 1f);
            header.addView(hint, hintLp);
            hintView = hint;

            Button go = new Button(ctx);
            go.setText("📷 ترجمة");
            go.setTextSize(11.5f);
            go.setAllCaps(false);
            go.setTextColor(Color.WHITE);
            go.setBackground(bg(0xFF16A34A, 11, ctx));
            go.setPadding(dp(ctx, 10), dp(ctx, 6), dp(ctx, 10), dp(ctx, 6));
            go.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    translate(ctx, box);
                }
            });
            header.addView(go);

            Button copy = new Button(ctx);
            copy.setText("📋");
            copy.setTextSize(11.5f);
            copy.setAllCaps(false);
            copy.setTextColor(Color.WHITE);
            copy.setBackground(bg(0x3322C55E, 11, ctx));
            copy.setPadding(dp(ctx, 8), dp(ctx, 6), dp(ctx, 8), dp(ctx, 6));
            copy.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                        cm.setPrimaryClip(ClipData.newPlainText("translation", lastTranslation));
                        Toast.makeText(ctx, "✅ تم نسخ الترجمة", Toast.LENGTH_SHORT).show();
                    } catch (Throwable ignored) {
                    }
                }
            });
            LinearLayout.LayoutParams copyLp = new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.WRAP_CONTENT,
                    WindowManager.LayoutParams.WRAP_CONTENT);
            copyLp.leftMargin = dp(ctx, 5);
            header.addView(copy, copyLp);

            Button min = new Button(ctx);
            min.setText("—");
            min.setTextSize(11.5f);
            min.setAllCaps(false);
            min.setTextColor(0xFFE2E8F0);
            min.setBackground(bg(0x33FFFFFF, 11, ctx));
            min.setPadding(dp(ctx, 10), dp(ctx, 6), dp(ctx, 10), dp(ctx, 6));
            min.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    collapse();
                }
            });
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            mlp.leftMargin = dp(ctx, 5);
            header.addView(min, mlp);

            Button close = new Button(ctx);
            close.setText("✕");
            close.setTextSize(11.5f);
            close.setAllCaps(false);
            close.setTextColor(0xFFF87171);
            close.setBackground(bg(0x33F87171, 11, ctx));
            close.setPadding(dp(ctx, 10), dp(ctx, 6), dp(ctx, 10), dp(ctx, 6));
            close.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hide();
                }
            });
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.WRAP_CONTENT,
                    WindowManager.LayoutParams.WRAP_CONTENT);
            clp.leftMargin = dp(ctx, 5);
            header.addView(close, clp);

            box.addView(header, new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.WRAP_CONTENT));

            // ---- zone: empty capture area now, translation text later (same box) ----
            final ScrollView zone = new ScrollView(ctx);
            zone.setBackground(bg(0x2222C55E, 10, ctx));
            final TextView ztv = new TextView(ctx);
            ztv.setTextColor(0xFFE2E8F0);
            ztv.setTextSize(15f);
            ztv.setGravity(Gravity.START);
            ztv.setTextDirection(View.TEXT_DIRECTION_ANY_RTL);
            ztv.setPadding(dp(ctx, 8), dp(ctx, 6), dp(ctx, 8), dp(ctx, 6));
            zone.addView(ztv, new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT));
            // middle row: zone + right resize edge (width)
            LinearLayout mid = new LinearLayout(ctx);
            mid.setOrientation(LinearLayout.HORIZONTAL);
            final LinearLayout.LayoutParams zlp = new LinearLayout.LayoutParams(
                    0, dp(ctx, 110), 1f);
            zlp.topMargin = dp(ctx, 5);
            mid.addView(zone, zlp);

            TextView rightHandle = new TextView(ctx);
            rightHandle.setText("⋮");
            rightHandle.setTextColor(0xFF86EFAC);
            rightHandle.setTextSize(16f);
            rightHandle.setTypeface(Typeface.DEFAULT_BOLD);
            rightHandle.setGravity(Gravity.CENTER);
            rightHandle.setBackground(bg(0xE616A34A, 10, ctx));
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    dp(ctx, 18), LinearLayout.LayoutParams.MATCH_PARENT);
            rlp.topMargin = dp(ctx, 5);
            rlp.leftMargin = dp(ctx, 4);
            mid.addView(rightHandle, rlp);

            box.addView(mid, new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT, WindowManager.LayoutParams.WRAP_CONTENT));
            zoneLp = zlp;
            zoneScroll = zone;
            zoneText = ztv;
            baseZoneH = zlp.height;

            // bottom resize edge (height)
            TextView bottomHandle = new TextView(ctx);
            bottomHandle.setText("↕");
            bottomHandle.setTextColor(0xFF86EFAC);
            bottomHandle.setTextSize(13f);
            bottomHandle.setTypeface(Typeface.DEFAULT_BOLD);
            bottomHandle.setGravity(Gravity.CENTER);
            bottomHandle.setBackground(bg(0x8816A34A, 8, ctx));
            LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT, dp(ctx, 20));
            bLp.topMargin = dp(ctx, 3);
            box.addView(bottomHandle, bLp);

            final WindowManager.LayoutParams params = new WindowManager.LayoutParams(
                    dp(ctx, 320), WindowManager.LayoutParams.WRAP_CONTENT,
                    2038 /* TYPE_APPLICATION_OVERLAY */,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                            | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                    android.graphics.PixelFormat.TRANSLUCENT);
            params.gravity = Gravity.TOP | Gravity.START;
            params.x = 50;
            params.y = 240;

            // ---- fast drag: any empty spot on the box, header, or empty zone ----
            final DragMove move = new DragMove(ctx, box, manager, params);
            box.setOnTouchListener(move);
            header.setOnTouchListener(move);
            hint.setOnTouchListener(move);
            zone.setOnTouchListener(new View.OnTouchListener() {
                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    boolean free = ztv.getText().length() == 0
                            || v.getHeight() >= ztv.getHeight();
                    return free && move.onTouch(v, e);
                }
            });

            // ---- edge resize ----
            rightHandle.setOnTouchListener(new ResizeDrag(ctx, box, manager, params, zlp, 1));
            bottomHandle.setOnTouchListener(new ResizeDrag(ctx, box, manager, params, zlp, 2));

            manager.addView(box, params);
            wm = manager;
            lensView = box;
            lensParams = params;
            tabView = null;
            tabParams = null;
            collapsed = false;
            headerH = dp(ctx, 44);
            header.post(new Runnable() {
                @Override
                public void run() {
                    headerH = header.getHeight() > 0 ? header.getHeight() : dp(ctx, 44);
                }
            });
        } catch (Throwable t) {
            Toast.makeText(ctx, "خطأ في فتح العدسة: " + t, Toast.LENGTH_LONG).show();
        }
    }

    public static void hide() {
        try {
            if (wm != null && lensView != null) {
                wm.removeView(lensView);
            }
        } catch (Throwable ignored) {
        }
        try {
            if (wm != null && tabView != null) {
                wm.removeView(tabView);
            }
        } catch (Throwable ignored) {
        }
        lensView = null;
        lensParams = null;
        tabView = null;
        tabParams = null;
        collapsed = false;
        zoneLp = null;
        zoneScroll = null;
        zoneText = null;
        hintView = null;
    }

    // ---------------------------------------------------------------- side strip (like the ball)

    /** Hide the lens box and keep a small green strip at the screen edge. */
    private static void collapse() {
        try {
            final Context c = lastCtx;
            if (c == null || wm == null || lensView == null) {
                return;
            }
            try {
                wm.removeView(lensView);
            } catch (Throwable ignored) {
            }
            if (tabView == null) {
                tabView = buildTab(c);
            }
            if (tabParams == null) {
                WindowManager.LayoutParams tp = new WindowManager.LayoutParams(
                        dp(c, 26), dp(c, 88),
                        2038 /* TYPE_APPLICATION_OVERLAY */,
                        WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
                        android.graphics.PixelFormat.TRANSLUCENT);
                tp.gravity = Gravity.TOP | Gravity.RIGHT;
                tp.x = 0;
                tp.y = Math.max(dp(c, 80),
                        c.getResources().getDisplayMetrics().heightPixels / 3);
                tabParams = tp;
            }
            try {
                wm.addView(tabView, tabParams);
            } catch (Throwable ignored) {
            }
            collapsed = true;
        } catch (Throwable ignored) {
        }
    }

    /** Remove the green strip and show the lens box again. */
    private static void expand() {
        try {
            if (wm == null || lensView == null || lensParams == null) {
                return;
            }
            if (tabView != null) {
                try {
                    wm.removeView(tabView);
                } catch (Throwable ignored) {
                }
            }
            try {
                lensView.setVisibility(View.VISIBLE);
                wm.addView(lensView, lensParams);
            } catch (Throwable ignored) {
            }
            collapsed = false;
        } catch (Throwable ignored) {
        }
    }

    private static View buildTab(final Context ctx) {
        final TextView tab = new TextView(ctx);
        tab.setText("◀");
        tab.setTextColor(Color.WHITE);
        tab.setTextSize(13f);
        tab.setTypeface(Typeface.DEFAULT_BOLD);
        tab.setGravity(Gravity.CENTER);
        GradientDrawable g = new GradientDrawable();
        g.setColor(0xFF16A34A);
        float r = dp(ctx, 14);
        g.setCornerRadii(new float[]{r, r, 0, 0, 0, 0, r, r});
        tab.setBackground(g);
        tab.setElevation(dp(ctx, 4));
        final int tabH = dp(ctx, 88);
        tab.setOnTouchListener(new View.OnTouchListener() {
            float downX, downY;
            int startY;
            boolean moved;

            @Override
            public boolean onTouch(View v, MotionEvent e) {
                WindowManager.LayoutParams p = tabParams;
                if (p == null) {
                    return false;
                }
                switch (e.getAction()) {
                    case MotionEvent.ACTION_DOWN:
                        downX = e.getRawX();
                        downY = e.getRawY();
                        startY = p.y;
                        moved = false;
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        if (Math.abs(e.getRawY() - downY) > dp(ctx, 6)
                                || Math.abs(e.getRawX() - downX) > dp(ctx, 6)) {
                            moved = true;
                        }
                        if (moved) {
                            int maxY = ctx.getResources().getDisplayMetrics().heightPixels
                                    - tabH - dp(ctx, 20);
                            p.y = Math.max(dp(ctx, 20),
                                    Math.min(maxY, startY + (int) (e.getRawY() - downY)));
                            try {
                                if (wm != null && tabView != null) {
                                    wm.updateViewLayout(tabView, p);
                                }
                            } catch (Throwable ignored) {
                            }
                        }
                        return true;
                    case MotionEvent.ACTION_UP:
                        if (!moved) {
                            expand();
                        }
                        return true;
                }
                return false;
            }
        });
        return tab;
    }

    /** Kept for API compatibility: the result now lives inside the lens box. */
    public static void hideResult() {
    }

    // ---------------------------------------------------------------- capture

    /** Called by CaptureService right before it grabs a frame: make the frame invisible. */
    public static void beforeCapture() {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    if (lensView != null) {
                        lensView.setVisibility(View.INVISIBLE);
                    }
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void restoreVisible() {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    if (lensView != null) {
                        lensView.setVisibility(View.VISIBLE);
                    }
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void translate(Context ctx, LinearLayout box) {
        try {
            int[] loc = new int[2];
            box.getLocationOnScreen(loc);
            int w = box.getWidth();
            int h = box.getHeight();
            int hh = headerH > 0 ? headerH : dp(ctx, 44);
            float sw = ctx.getResources().getDisplayMetrics().widthPixels;
            float sh = ctx.getResources().getDisplayMetrics().heightPixels;
            if (sw <= 0 || sh <= 0 || w <= 0 || h <= hh) {
                return;
            }
            // crop = content zone only (below the header)
            GeminiChat.cropRect = new float[]{
                    loc[0] / sw, (loc[1] + hh + dp(ctx, 6)) / sh,
                    w / sw, (h - hh - dp(ctx, 12)) / sh};
            GeminiChat.overridePrompt = null;
            pendingLens = true;
            Toast.makeText(ctx, "✂️ جارٍ التقاط الجزء وترجمته…", Toast.LENGTH_SHORT).show();

            boolean viaBall = false;
            if (Svc.ballRunning()) {
                box.setVisibility(View.INVISIBLE);
                viaBall = Svc.triggerCapture();
                if (!viaBall) {
                    box.setVisibility(View.VISIBLE);
                }
            }
            if (!viaBall && !CaptureService.request(ctx)) {
                pendingLens = false;
                GeminiChat.cropRect = null;
                Toast.makeText(ctx, "⚠️ تعذّر بدء الالتقاط", Toast.LENGTH_LONG).show();
            }
        } catch (Throwable t) {
            pendingLens = false;
            GeminiChat.cropRect = null;
            restoreVisible();
            Toast.makeText(ctx, "خطأ: " + t, Toast.LENGTH_SHORT).show();
        }
    }

    /**
     * Called with the captured screenshot (from CaptureService, or from the FloatingService
     * smali hook when the ball is running).
     * Returns true = this was a lens request and has been handled here (skip chat pipeline).
     */
    public static boolean onCaptured(byte[] screenshot) {
        if (!pendingLens) {
            return false;
        }
        pendingLens = false;
        final Context ctx = lastCtx;
        restoreVisible();
        if (ctx == null || lensView == null) {
            return true;
        }
        if (screenshot == null || screenshot.length == 0) {
            GeminiChat.cropRect = null;
            setZone("تعذّر التقاط الشاشة — حاول مرة أخرى.");
            return true;
        }
        setZone("⏳ جارٍ الترجمة…");
        final boolean[] first = {true};
        try {
            GeminiChat.start("fast", null, PROMPT, screenshot, "",
                    new Function1<String, Unit>() {
                        @Override
                        public Unit invoke(String s) {
                            if (first[0]) {
                                first[0] = false;
                                setZone(s == null ? "" : s);
                            } else {
                                appendZone(s);
                            }
                            return Unit.INSTANCE;
                        }
                    },
                    new Function2<String, Object, Unit>() {
                        @Override
                        public Unit invoke(String text, Object err) {
                            if (err != null) {
                                setZone("❌ " + errMessage(err));
                            } else if (text != null && text.length() > 0) {
                                lastTranslation = text.trim();
                                setZone(lastTranslation);
                                setHint("✂️ عبر " + GeminiChat.lastProviderName);
                            }
                            return Unit.INSTANCE;
                        }
                    });
        } catch (Throwable t) {
            setZone("❌ خطأ: " + t);
        }
        return true;
    }

    private static String errMessage(Object err) {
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
            return "لا يوجد مزود أو نموذج مفعّل — اختر من الإعدادات ← المزودون";
        }
        return "حدث خطأ أثناء الترجمة";
    }

    // ---------------------------------------------------------------- text inside the box

    private static void setHint(final String t) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                if (hintView != null) {
                    hintView.setText(t);
                }
            }
        });
    }

    private static void setZone(final String text) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    if (zoneText == null || zoneScroll == null || lastCtx == null) {
                        return;
                    }
                    zoneText.setText(text);
                    zoneScroll.setBackground(bg(0xF20B1220, 10, lastCtx));
                    zoneScroll.scrollTo(0, 0);
                    fit();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void appendZone(final String piece) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    if (zoneText != null && piece != null) {
                        zoneText.append(piece);
                        fit();
                    }
                } catch (Throwable ignored) {
                }
            }
        });
    }

    // ---------------------------------------------------------------- touch helpers

    /** Fast incremental drag of the whole overlay window. */
    private static final class DragMove implements View.OnTouchListener {
        private final Context ctx;
        private final LinearLayout box;
        private final WindowManager manager;
        private final WindowManager.LayoutParams params;
        private int lastRawX, lastRawY;
        private boolean dragging;

        DragMove(Context ctx, LinearLayout box, WindowManager manager,
                 WindowManager.LayoutParams params) {
            this.ctx = ctx;
            this.box = box;
            this.manager = manager;
            this.params = params;
        }

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    lastRawX = (int) e.getRawX();
                    lastRawY = (int) e.getRawY();
                    dragging = true;
                    box.setAlpha(0.92f);
                    return true;
                case MotionEvent.ACTION_MOVE: {
                    if (!dragging) {
                        return true;
                    }
                    int rx = (int) e.getRawX();
                    int ry = (int) e.getRawY();
                    int dx = rx - lastRawX;
                    int dy = ry - lastRawY;
                    if (dx == 0 && dy == 0) {
                        return true;
                    }
                    lastRawX = rx;
                    lastRawY = ry;
                    int sw = ctx.getResources().getDisplayMetrics().widthPixels;
                    int sh = ctx.getResources().getDisplayMetrics().heightPixels;
                    int w = params.width > 0 ? params.width : ctx.getResources()
                            .getDisplayMetrics().widthPixels;
                    int minX = -w / 3;
                    int maxX = sw - w / 3;
                    int minY = 0;
                    int maxY = sh - dpStatic(ctx, 60);
                    params.x = Math.max(minX, Math.min(maxX, params.x + dx));
                    params.y = Math.max(minY, Math.min(maxY, params.y + dy));
                    try {
                        manager.updateViewLayout(box, params);
                    } catch (Throwable ignored) {
                    }
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    dragging = false;
                    box.setAlpha(1f);
                    return true;
            }
            return false;
        }
    }

    /** Resize the box from an edge: mode 1 = width, mode 2 = height. */
    private static final class ResizeDrag implements View.OnTouchListener {
        private final Context ctx;
        private final LinearLayout box;
        private final WindowManager manager;
        private final WindowManager.LayoutParams params;
        private final LinearLayout.LayoutParams zlp;
        private final int mode;
        private int downX, downY, startW, startH;

        ResizeDrag(Context ctx, LinearLayout box, WindowManager manager,
                   WindowManager.LayoutParams params, LinearLayout.LayoutParams zlp, int mode) {
            this.ctx = ctx;
            this.box = box;
            this.manager = manager;
            this.params = params;
            this.zlp = zlp;
            this.mode = mode;
        }

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    downX = (int) e.getRawX();
                    downY = (int) e.getRawY();
                    startW = params.width;
                    startH = zlp.height;
                    v.setAlpha(0.6f);
                    return true;
                case MotionEvent.ACTION_MOVE: {
                    int sw = ctx.getResources().getDisplayMetrics().widthPixels;
                    int sh = ctx.getResources().getDisplayMetrics().heightPixels;
                    boolean changed = false;
                    if (mode == 1 || mode == 3) {
                        int nw = startW + ((int) e.getRawX() - downX);
                        int minW = dpStatic(ctx, 180);
                        int maxW = Math.min(sw - dpStatic(ctx, 8), sw - params.x);
                        if (maxW < minW) {
                            maxW = minW;
                        }
                        nw = Math.max(minW, Math.min(maxW, nw));
                        if (nw != params.width) {
                            params.width = nw;
                            changed = true;
                        }
                    }
                    if (mode == 2 || mode == 3) {
                        int nh = startH + ((int) e.getRawY() - downY);
                        int minH = dpStatic(ctx, 60);
                        int maxH = sh - dpStatic(ctx, 160);
                        nh = Math.max(minH, Math.min(maxH, nh));
                        if (nh != zlp.height) {
                            zlp.height = nh;
                            baseZoneH = nh;
                            changed = true;
                        }
                    }
                    if (changed) {
                        try {
                            manager.updateViewLayout(box, params);
                        } catch (Throwable ignored) {
                        }
                    }
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    v.setAlpha(1f);
                    return true;
            }
            return false;
        }
    }

    private static int dpStatic(Context c, float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                c.getResources().getDisplayMetrics());
    }

    /** Grow the zone to fit the text (never smaller than the area the user chose). */
    private static void fit() {
        try {
            Context c = lastCtx;
            if (c == null || zoneText == null || zoneScroll == null || zoneLp == null
                    || lensView == null || lensParams == null || wm == null) {
                return;
            }
            int width = zoneScroll.getWidth();
            if (width <= 0) {
                width = lensParams.width - dp(c, 24);
            }
            zoneText.measure(
                    View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
            int need = zoneText.getMeasuredHeight() + dp(c, 4);
            int maxH = c.getResources().getDisplayMetrics().heightPixels - dp(c, 160);
            int target = Math.max(baseZoneH, Math.min(maxH, need));
            if (target != zoneLp.height) {
                zoneLp.height = target;
                wm.updateViewLayout(lensView, lensParams);
            }
        } catch (Throwable ignored) {
        }
    }
}
