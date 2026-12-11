package com.mastermod.survey;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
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
 * A resizable window you place over ANY text (WhatsApp, games, browser...) and tap translate:
 * it captures only that region and shows the translation in its own readable,
 * selectable, copyable result window. Fully separate from full-page translation and chat.
 */
public final class LensOverlay {

    private static volatile WindowManager wm;
    private static volatile LinearLayout lensView;
    private static volatile WindowManager.LayoutParams lensParams;
    private static volatile int headerH;

    private static volatile boolean pendingLens;
    private static volatile String lastTranslation = "";

    // result window
    private static volatile LinearLayout resultView;
    private static volatile TextView resultText;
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
            hideResult();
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
            LinearLayout header = new LinearLayout(ctx);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            header.setBackground(bg(0xE60F172A, 12, ctx));
            header.setPadding(dp(ctx, 10), dp(ctx, 4), dp(ctx, 6), dp(ctx, 4));

            TextView hint = new TextView(ctx);
            hint.setText("✂️ حرّك ووسّع الإطار فوق النص");
            hint.setTextColor(0xFF86EFAC);
            hint.setTextSize(11.5f);
            hint.setTypeface(Typeface.DEFAULT_BOLD);
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                    0, WindowManager.LayoutParams.WRAP_CONTENT, 1f);
            header.addView(hint, hintLp);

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
                    translate(ctx, box, header);
                }
            });
            header.addView(go);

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

            // ---- capture zone (resizable) ----
            final View zone = new View(ctx);
            zone.setBackground(bg(0x2222C55E, 10, ctx));
            LinearLayout.LayoutParams zoneLp = new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT, dp(ctx, 110));
            zoneLp.topMargin = dp(ctx, 5);
            box.addView(zone, zoneLp);

            // resize handle (bottom-right)
            TextView handle = new TextView(ctx);
            handle.setText("⤡");
            handle.setTextColor(0xFF86EFAC);
            handle.setTextSize(16f);
            handle.setGravity(Gravity.CENTER);
            handle.setBackground(bg(0xE616A34A, 10, ctx));
            LinearLayout.LayoutParams hLp = new LinearLayout.LayoutParams(dp(ctx, 34), dp(ctx, 30));
            hLp.gravity = Gravity.END;
            hLp.topMargin = dp(ctx, -32);
            box.addView(handle, hLp);

            final WindowManager.LayoutParams params = new WindowManager.LayoutParams(
                    dp(ctx, 320), WindowManager.LayoutParams.WRAP_CONTENT,
                    2038 /* TYPE_APPLICATION_OVERLAY */,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
                    android.graphics.PixelFormat.TRANSLUCENT);
            params.gravity = Gravity.TOP | Gravity.START;
            params.x = 50;
            params.y = 240;

            // move by header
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
                            try {
                                manager.updateViewLayout(box, params);
                            } catch (Throwable ignored) {
                            }
                            return true;
                    }
                    return false;
                }
            });

            // resize by handle
            handle.setOnTouchListener(new View.OnTouchListener() {
                float downX, downY;
                int startW, startH;

                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    switch (e.getAction()) {
                        case MotionEvent.ACTION_DOWN:
                            downX = e.getRawX();
                            downY = e.getRawY();
                            startW = params.width;
                            startH = zoneLp.height;
                            return true;
                        case MotionEvent.ACTION_MOVE:
                            int nw = startW + (int) (e.getRawX() - downX);
                            int nh = startH + (int) (e.getRawY() - downY);
                            int minW = dp(ctx, 180);
                            int maxW = ctx.getResources().getDisplayMetrics().widthPixels - dp(ctx, 20);
                            int minH = dp(ctx, 60);
                            int maxH = ctx.getResources().getDisplayMetrics().heightPixels - dp(ctx, 160);
                            params.width = Math.max(minW, Math.min(maxW, nw));
                            zoneLp.height = Math.max(minH, Math.min(maxH, nh));
                            try {
                                manager.updateViewLayout(box, params);
                            } catch (Throwable ignored) {
                            }
                            return true;
                    }
                    return false;
                }
            });

            manager.addView(box, params);
            wm = manager;
            lensView = box;
            lensParams = params;
            // header height measured after layout — approximate now, re-read at translate()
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
        lensView = null;
    }

    // ---------------------------------------------------------------- capture

    private static void translate(Context ctx, LinearLayout box, View header) {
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
            hide();
            if (Svc.triggerCapture()) {
                Toast.makeText(ctx, "✂️ جارٍ التقاط الجزء وترجمته…", Toast.LENGTH_SHORT).show();
            } else {
                pendingLens = false;
                Toast.makeText(ctx,
                        "⚠️ شغّل الكرة العائمة أولًا (وليس في وضع الإخفاء)",
                        Toast.LENGTH_LONG).show();
            }
        } catch (Throwable t) {
            pendingLens = false;
            Toast.makeText(ctx, "خطأ: " + t, Toast.LENGTH_SHORT).show();
        }
    }

    /**
     * Called from FloatingService.sendToServer (smali hook) with the captured screenshot.
     * Returns true = this was a lens request and has been handled here (skip chat pipeline).
     */
    public static boolean onCaptured(byte[] screenshot) {
        if (!pendingLens) {
            return false;
        }
        pendingLens = false;
        final Context ctx = lastCtx;
        if (ctx == null) {
            return true;
        }
        if (screenshot == null || screenshot.length == 0) {
            showResult(ctx, "تعذّر التقاط الشاشة — حاول مرة أخرى.", false);
            return true;
        }
        showResult(ctx, "⏳ جارٍ الترجمة…", true);
        try {
            GeminiChat.start("fast", null,
                    "هذه صورة لجزء من شاشة. ترجم النص الظاهر فيها إلى العربية فقط، "
                            + "واكتب الترجمة فقط دون مقدمات أو شرح. إذا لم يكن هناك نص فاكتب: لا يوجد نص.",
                    screenshot, "",
                    new Function1<String, Unit>() {
                        @Override
                        public Unit invoke(String s) {
                            appendResult(ctx, s);
                            return Unit.INSTANCE;
                        }
                    },
                    new Function2<String, Object, Unit>() {
                        @Override
                        public Unit invoke(String text, Object err) {
                            if (err != null) {
                                showResult(ctx, "❌ " + errMessage(err), false);
                            } else if (text != null && text.length() > 0) {
                                lastTranslation = text.trim();
                                showResult(ctx, lastTranslation, false);
                            } else {
                                appendResult(ctx, "");
                            }
                            return Unit.INSTANCE;
                        }
                    });
        } catch (Throwable t) {
            showResult(ctx, "❌ خطأ: " + t, false);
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

    // ---------------------------------------------------------------- result window

    private static void showResult(final Context ctx, final String text, boolean streaming) {
        try {
            final WindowManager manager = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            if (manager == null) {
                return;
            }
            if (resultView != null) {
                if (resultText != null) {
                    resultText.setText(text);
                }
                return;
            }
            LinearLayout box = new LinearLayout(ctx);
            box.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable frame = new GradientDrawable();
            frame.setColor(0xF20B1220);
            frame.setCornerRadius(dp(ctx, 16));
            frame.setStroke(dp(ctx, 2), 0xFF22C55E);
            box.setBackground(frame);
            box.setPadding(dp(ctx, 14), dp(ctx, 10), dp(ctx, 14), dp(ctx, 10));

            TextView title = new TextView(ctx);
            title.setText("✂️  الترجمة الجزئية");
            title.setTextColor(0xFF22C55E);
            title.setTextSize(13f);
            title.setTypeface(Typeface.DEFAULT_BOLD);
            box.addView(title);

            ScrollView scroll = new ScrollView(ctx);
            LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT, dp(ctx, 180));
            sLp.topMargin = dp(ctx, 8);
            sLp.bottomMargin = dp(ctx, 8);
            scroll.addView(resultText = new TextView(ctx));
            resultText.setTextColor(0xFFE2E8F0);
            resultText.setTextSize(15f);
            resultText.setTextIsSelectable(true);   // readable + copyable
            resultText.setText(text);
            resultText.setPadding(dp(ctx, 4), dp(ctx, 4), dp(ctx, 4), dp(ctx, 4));
            box.addView(scroll, sLp);

            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);

            Button copy = new Button(ctx);
            copy.setText("📋 نسخ الترجمة");
            copy.setTextSize(11.5f);
            copy.setAllCaps(false);
            copy.setTextColor(Color.WHITE);
            copy.setBackground(bg(0xFF16A34A, 11, ctx));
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
            LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(0,
                    WindowManager.LayoutParams.WRAP_CONTENT, 1f);
            cLp.rightMargin = dp(ctx, 5);
            row.addView(copy, cLp);

            Button again = new Button(ctx);
            again.setText("✂️ منطقة أخرى");
            again.setTextSize(11.5f);
            again.setAllCaps(false);
            again.setTextColor(0xFF86EFAC);
            again.setBackground(bg(0x3322C55E, 11, ctx));
            again.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hideResult();
                    show(ctx);
                }
            });
            LinearLayout.LayoutParams aLp = new LinearLayout.LayoutParams(0,
                    WindowManager.LayoutParams.WRAP_CONTENT, 1f);
            aLp.rightMargin = dp(ctx, 5);
            row.addView(again, aLp);

            Button close = new Button(ctx);
            close.setText("✕");
            close.setTextSize(11.5f);
            close.setAllCaps(false);
            close.setTextColor(0xFFF87171);
            close.setBackground(bg(0x33F87171, 11, ctx));
            close.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hideResult();
                }
            });
            row.addView(close, new LinearLayout.LayoutParams(0,
                    WindowManager.LayoutParams.WRAP_CONTENT, 1f));

            box.addView(row);

            WindowManager.LayoutParams params = new WindowManager.LayoutParams(
                    dp(ctx, 320), WindowManager.LayoutParams.WRAP_CONTENT,
                    2038, WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
                    android.graphics.PixelFormat.TRANSLUCENT);
            params.gravity = Gravity.TOP | Gravity.START;
            params.x = 50;
            params.y = 260;

            // drag by title
            title.setOnTouchListener(new View.OnTouchListener() {
                float downX, downY;
                int startX, startY;

                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    WindowManager.LayoutParams p = (WindowManager.LayoutParams) box.getLayoutParams();
                    switch (e.getAction()) {
                        case MotionEvent.ACTION_DOWN:
                            downX = e.getRawX();
                            downY = e.getRawY();
                            startX = p.x;
                            startY = p.y;
                            return true;
                        case MotionEvent.ACTION_MOVE:
                            p.x = startX + (int) (e.getRawX() - downX);
                            p.y = startY + (int) (e.getRawY() - downY);
                            try {
                                manager.updateViewLayout(box, p);
                            } catch (Throwable ignored) {
                            }
                            return true;
                    }
                    return false;
                }
            });

            manager.addView(box, params);
            resultView = box;
            // NOTE: window is FLAG_NOT_FOCUSABLE for dragging; text selection needs focus:
            // re-add with focusable flag for selection/copy
            try {
                params.flags = WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL;
                manager.updateViewLayout(box, params);
            } catch (Throwable ignored) {
            }
        } catch (Throwable t) {
            Toast.makeText(ctx, "❌ " + text, Toast.LENGTH_LONG).show();
        }
    }

    private static void appendResult(final Context ctx, final String piece) {
        try {
            final TextView tv = resultText;
            if (tv == null) {
                showResult(ctx, piece, true);
                return;
            }
            new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
                @Override
                public void run() {
                    tv.append(piece);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    public static void hideResult() {
        try {
            if (wm != null && resultView != null) {
                wm.removeView(resultView);
            }
        } catch (Throwable ignored) {
        }
        resultView = null;
        resultText = null;
    }
}
