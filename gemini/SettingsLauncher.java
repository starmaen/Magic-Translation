package com.mastermod.survey;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;

/** Adds a small "⚙️ إعدادات Gemini" button over MainActivity content. */
public final class SettingsLauncher implements View.OnClickListener {

    private final Activity activity;

    private SettingsLauncher(Activity a) {
        activity = a;
    }

    public static void attach(Activity a) {
        try {
            View content = a.findViewById(android.R.id.content);
            if (!(content instanceof ViewGroup)) {
                return;
            }
            ViewGroup g = (ViewGroup) content;
            for (int i = 0; i < g.getChildCount(); i++) {
                Object tag = g.getChildAt(i).getTag();
                if ("gemini_settings_btn".equals(tag)) {
                    return;
                }
            }
            Button b = new Button(a);
            b.setTag("gemini_settings_btn");
            b.setText("⚙️  إعدادات Gemini");
            b.setTextSize(13);
            b.setAllCaps(false);
            b.setTextColor(Color.WHITE);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xE6111C2E);
            bg.setCornerRadius(22);
            bg.setStroke(dp(a, 1), 0xFF22D3EE);
            b.setBackground(bg);
            b.setOnClickListener(new SettingsLauncher(a));

            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            lp.bottomMargin = dp(a, 72);
            g.addView(b, lp);

            // second floating button: providers hub
            Button pb = new Button(a);
            pb.setTag("gemini_providers_btn");
            pb.setText("🔌  المزودون");
            pb.setTextSize(13);
            pb.setAllCaps(false);
            pb.setTextColor(Color.WHITE);
            GradientDrawable pbg = new GradientDrawable();
            pbg.setColor(0xE6111C2E);
            pbg.setCornerRadius(22);
            pbg.setStroke(dp(a, 1), 0xFF16A34A);
            pb.setBackground(pbg);
            pb.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        a.startActivity(new Intent(a, ProvidersActivity.class));
                    } catch (Throwable ignored) {
                    }
                }
            });
            FrameLayout.LayoutParams plp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            plp.bottomMargin = dp(a, 130);
            g.addView(pb, plp);
        } catch (Throwable ignored) {
        }
    }

    /** Injects a "providers" button at the top of an Activity's content (e.g. GeminiSettings). */
    public static void injectProvidersButton(final Activity a) {
        try {
            View content = a.findViewById(android.R.id.content);
            if (!(content instanceof ViewGroup) || ((ViewGroup) content).getChildCount() == 0) {
                return;
            }
            View v = ((ViewGroup) content).getChildAt(0);
            ViewGroup target;
            if (v instanceof android.widget.ScrollView) {
                if (((android.widget.ScrollView) v).getChildCount() == 0) {
                    return;
                }
                View inner = ((android.widget.ScrollView) v).getChildAt(0);
                if (!(inner instanceof ViewGroup)) {
                    return;
                }
                target = (ViewGroup) inner;
            } else if (v instanceof ViewGroup) {
                target = (ViewGroup) v;
            } else {
                return;
            }
            for (int i = 0; i < target.getChildCount(); i++) {
                if ("providers_inject_btn".equals(target.getChildAt(i).getTag())) {
                    return;
                }
            }
            Button b = new Button(a);
            b.setTag("providers_inject_btn");
            b.setText("🔌  المزودون والمنصات (AI)");
            b.setTextSize(13);
            b.setAllCaps(false);
            b.setTextColor(Color.WHITE);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xFF16A34A);
            bg.setCornerRadius(18);
            b.setBackground(bg);
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v2) {
                    try {
                        a.startActivity(new Intent(a, ProvidersActivity.class));
                    } catch (Throwable ignored) {
                    }
                }
            });
            target.addView(b, 0);
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void onClick(View v) {
        try {
            activity.startActivity(new Intent(activity, GeminiSettings.class));
        } catch (Throwable ignored) {
        }
    }

    private static int dp(Context c, float d) {
        return (int) (d * c.getResources().getDisplayMetrics().density + 0.5f);
    }
}
