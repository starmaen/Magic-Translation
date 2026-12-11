package com.mastermod.survey;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;

/**
 * Edge-hide behaviour for the floating ball:
 * drag the ball to a screen edge → it collapses into a slim green strip;
 * tap the strip → the ball reappears (inset from the edge) and can be moved anywhere.
 *
 * Hardened: never leaves orphan strips (cleanup on re-wrap, on re-snap, on destroy).
 * Snapping only happens after a real drag (not a simple tap).
 */
public final class EdgeStripHelper {

    private static volatile View ballView;
    private static volatile WindowManager wm;
    private static volatile View strip;
    private static volatile int stripEdge = -1; // 0=left 1=right 2=top 3=bottom

    private EdgeStripHelper() {
    }

    private static int dp(Context c, float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                c.getResources().getDisplayMetrics());
    }

    /** Called from FloatingService smali right after the original touch listener is set. */
    public static void wrap(View ball, View.OnTouchListener original) {
        try {
            cleanup(); // a new ball means any old strip must go
            ballView = ball;
            ball.setOnTouchListener(new Listener(original, ball.getContext()));
        } catch (Throwable ignored) {
        }
    }

    /** Remove any visible strip and forget stale views (service destroyed/restarted). */
    public static void cleanup() {
        try {
            if (wm != null && strip != null) {
                wm.removeView(strip);
            }
        } catch (Throwable ignored) {
        }
        strip = null;
        stripEdge = -1;
    }

    private static final class Listener implements View.OnTouchListener {
        private final View.OnTouchListener orig;
        private final Context ctx;
        private float downX;
        private float downY;
        private boolean moved;

        Listener(View.OnTouchListener o, Context c) {
            orig = o;
            ctx = c;
        }

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            boolean r = false;
            try {
                if (orig != null) {
                    r = orig.onTouch(v, e);
                }
            } catch (Throwable ignored) {
            }
            try {
                int slop = ViewConfiguration.get(ctx).getScaledTouchSlop();
                switch (e.getAction()) {
                    case MotionEvent.ACTION_DOWN:
                        downX = e.getRawX();
                        downY = e.getRawY();
                        moved = false;
                        break;
                    case MotionEvent.ACTION_MOVE:
                        if (Math.abs(e.getRawX() - downX) > slop
                                || Math.abs(e.getRawY() - downY) > slop) {
                            moved = true;
                        }
                        break;
                    case MotionEvent.ACTION_UP:
                        if (moved) {
                            v.post(new Runnable() {
                                @Override
                                public void run() {
                                    maybeSnap();
                                }
                            });
                        }
                        moved = false;
                        break;
                }
            } catch (Throwable ignored) {
            }
            return r;
        }
    }

    private static void maybeSnap() {
        try {
            View ball = ballView;
            if (ball == null || ball.getVisibility() != View.VISIBLE) {
                return;
            }
            Context ctx = ball.getContext();
            int[] loc = new int[2];
            ball.getLocationOnScreen(loc);
            int w = ball.getWidth();
            int h = ball.getHeight();
            int sw = ctx.getResources().getDisplayMetrics().widthPixels;
            int sh = ctx.getResources().getDisplayMetrics().heightPixels;
            int th = dp(ctx, 30);

            int edge = -1;
            if (loc[0] <= th) {
                edge = 0;
            } else if (loc[0] + w >= sw - th) {
                edge = 1;
            } else if (loc[1] <= th) {
                edge = 2;
            } else if (loc[1] + h >= sh - th) {
                edge = 3;
            }
            if (edge < 0) {
                return;
            }
            snap(ctx, edge, loc, w, h, sw, sh);
        } catch (Throwable ignored) {
        }
    }

    private static void snap(Context ctx, int edge, int[] loc, int w, int h, int sw, int sh) {
        try {
            // NEVER leave an orphan strip behind
            cleanup();

            ballView.setVisibility(View.INVISIBLE);
            stripEdge = edge;

            View bar = new View(ctx);
            GradientDrawable d = new GradientDrawable();
            d.setShape(GradientDrawable.RECTANGLE);
            d.setColor(0xDD22C55E);
            d.setCornerRadius(dp(ctx, 8));
            bar.setBackground(d);
            bar.setAlpha(0.92f);

            int thick = dp(ctx, 14);
            int longSide = dp(ctx, 110);
            int vx;
            int vy;
            if (edge == 0 || edge == 1) {
                vx = (edge == 0) ? 0 : sw - thick;
                vy = Math.max(dp(ctx, 60), Math.min(loc[1], sh - longSide - dp(ctx, 60)));
            } else {
                vy = (edge == 2) ? 0 : sh - thick;
                vx = Math.max(dp(ctx, 60), Math.min(loc[0], sw - longSide - dp(ctx, 60)));
            }

            final Context fctx = ctx;
            bar.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    unSnap(fctx);
                }
            });

            WindowManager.LayoutParams p = new WindowManager.LayoutParams(
                    (edge == 0 || edge == 1) ? thick : longSide,
                    (edge == 0 || edge == 1) ? longSide : thick,
                    2038 /* TYPE_APPLICATION_OVERLAY */,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
                    android.graphics.PixelFormat.TRANSLUCENT);
            p.gravity = Gravity.TOP | Gravity.START;
            p.x = vx;
            p.y = vy;

            WindowManager manager = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            if (manager == null) {
                return;
            }
            manager.addView(bar, p);
            wm = manager;
            strip = bar;
        } catch (Throwable ignored) {
        }
    }

    private static void unSnap(Context ctx) {
        cleanup();
        try {
            View ball = ballView;
            if (ball != null && ball.getWindowToken() != null) {
                ball.setVisibility(View.VISIBLE);
                int sw = ctx.getResources().getDisplayMetrics().widthPixels;
                int sh = ctx.getResources().getDisplayMetrics().heightPixels;
                int inset = dp(ctx, 48);
                int x = inset;
                int y = sh / 3;
                if (stripEdge == 1) {
                    x = sw - ball.getWidth() - inset;
                } else if (stripEdge == 2) {
                    y = inset;
                } else if (stripEdge == 3) {
                    y = sh - ball.getHeight() - inset * 2;
                }
                if (!Svc.moveBall(x, y)) {
                    WindowManager.LayoutParams p =
                            (WindowManager.LayoutParams) ball.getLayoutParams();
                    if (p != null) {
                        p.x = x;
                        p.y = y;
                        WindowManager manager =
                                (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
                        if (manager != null) {
                            manager.updateViewLayout(ball, p);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        stripEdge = -1;
    }
}
