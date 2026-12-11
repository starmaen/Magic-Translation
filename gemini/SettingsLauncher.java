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
