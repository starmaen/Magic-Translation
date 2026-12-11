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
        // v8.1: main screen kept clean — Gemini/providers controls live
        // inside the ball menu and account page (after login).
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
