package com.mastermod.survey;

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
import android.widget.TextView;
import android.widget.Toast;

/**
 * Partial-translation lens: a small draggable window you slide over the text,
 * then tap translate → crops that region from the screen capture and translates it.
 */
public final class LensOverlay {

    private static volatile WindowManager wm;
    private static volatile FrameLayout lens;
    private static volatile int[] lastLoc = new int[2];

    private LensOverlay() {
    }

    private static int dp(Context c, float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                c.getResources().getDisplayMetrics());
    }

    public static void show(final Context ctx) {
        try {
            hide();
            final WindowManager manager = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            if (manager == null) {
                return;
            }

            final FrameLayout box = new FrameLayout(ctx);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xE60F172A);
            bg.setCornerRadius(dp(ctx, 18));
            bg.setStroke(dp(ctx, 3), 0xFF22C55E);
            box.setBackground(bg);
            box.setPadding(dp(ctx, 10), dp(ctx, 8), dp(ctx, 10), dp(ctx, 8));

            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);

            TextView hint = new TextView(ctx);
            hint.setText("حرّك العدسة فوق النص");
            hint.setTextColor(0xFF94A3B8);
            hint.setTextSize(11);
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                    0, WindowManager.LayoutParams.WRAP_CONTENT, 1f);
            row.addView(hint, hintLp);

            Button go = new Button(ctx);
            go.setText("📷 ترجمة");
            go.setTextSize(12);
            go.setAllCaps(false);
            go.setTextColor(Color.WHITE);
            GradientDrawable gb = new GradientDrawable();
            gb.setColor(0xFF16A34A);
            gb.setCornerRadius(dp(ctx, 12));
            go.setBackground(gb);
            go.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    translate(ctx, box);
                }
            });
            row.addView(go);

            Button close = new Button(ctx);
            close.setText("✕");
            close.setTextSize(12);
            close.setAllCaps(false);
            close.setTextColor(0xFFF87171);
            GradientDrawable cb = new GradientDrawable();
            cb.setColor(0x33F87171);
            cb.setCornerRadius(dp(ctx, 12));
            close.setBackground(cb);
            close.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hide();
                }
            });
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    WindowManager.LayoutParams.WRAP_CONTENT,
                    WindowManager.LayoutParams.WRAP_CONTENT);
            clp.leftMargin = dp(ctx, 6);
            row.addView(close, clp);

            box.addView(row, new FrameLayout.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.WRAP_CONTENT));

            // drag anywhere on the lens
            box.setOnTouchListener(new View.OnTouchListener() {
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
                            return false;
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

            WindowManager.LayoutParams params = new WindowManager.LayoutParams(
                    dp(ctx, 280), WindowManager.LayoutParams.WRAP_CONTENT,
                    2038 /* TYPE_APPLICATION_OVERLAY */,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
                    android.graphics.PixelFormat.TRANSLUCENT);
            params.gravity = Gravity.TOP | Gravity.START;
            params.x = 60;
            params.y = 300;
            manager.addView(box, params);
            wm = manager;
            lens = box;
        } catch (Throwable t) {
            Toast.makeText(ctx, "خطأ في فتح العدسة: " + t, Toast.LENGTH_LONG).show();
        }
    }

    private static void translate(Context ctx, FrameLayout box) {
        try {
            int[] loc = new int[2];
            box.getLocationOnScreen(loc);
            int w = box.getWidth();
            int h = box.getHeight();
            float sw = ctx.getResources().getDisplayMetrics().widthPixels;
            float sh = ctx.getResources().getDisplayMetrics().heightPixels;
            if (sw <= 0 || sh <= 0 || w <= 0 || h <= 0) {
                return;
            }
            GeminiChat.cropRect = new float[]{
                    loc[0] / sw, loc[1] / sh, w / sw, h / sh};
            GeminiChat.overridePrompt =
                    "هذه صورة لجزء من الشاشة. ترجم النص الظاهر فيها إلى العربية فقط، واكتب الترجمة فقط دون شرح.";
            Svc.setPendingLabel("✂️ ترجمة جزئية");
            hide();
            if (Svc.triggerCapture()) {
                Toast.makeText(ctx, "✂️ جارٍ التقاط الجزء وترجمته...", Toast.LENGTH_SHORT).show();
            } else {
                Toast.makeText(ctx,
                        "⚠️ شغّل الكرة العائمة أولًا (وليس في وضع الإخفاء)",
                        Toast.LENGTH_LONG).show();
            }
        } catch (Throwable t) {
            Toast.makeText(ctx, "خطأ: " + t, Toast.LENGTH_SHORT).show();
        }
    }

    public static void hide() {
        try {
            if (wm != null && lens != null) {
                wm.removeView(lens);
            }
        } catch (Throwable ignored) {
        }
        lens = null;
    }
}
