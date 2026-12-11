package com.mastermod.survey;

import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Adds the "✂️ ترجمة جزئية" chip into the ball's input bar (first row),
 * next to the existing "👁 يرى الشاشة" option. Called from ChatOverlay.buildInputBar smali.
 */
public final class LensChip {

    private LensChip() {
    }

    public static void attach(final LinearLayout inputBar) {
        try {
            if (inputBar == null || inputBar.getChildCount() == 0) {
                return;
            }
            LinearLayout row = null;
            for (int i = 0; i < inputBar.getChildCount(); i++) {
                View c = inputBar.getChildAt(i);
                if (c instanceof LinearLayout) {
                    row = (LinearLayout) c;
                    break;
                }
            }
            if (row == null) {
                return;
            }
            float density = inputBar.getResources().getDisplayMetrics().density;
            int padH = (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, 10, inputBar.getResources().getDisplayMetrics());
            int padV = (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, 6, inputBar.getResources().getDisplayMetrics());

            TextView chip = new TextView(inputBar.getContext());
            chip.setText("✂️ ترجمة جزئية");
            chip.setTextColor(0xFF86EFAC);
            chip.setTextSize(12.5f);
            chip.setTypeface(Typeface.DEFAULT_BOLD);
            chip.setPadding(padH, padV, padH, padV);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0x3322C55E);
            bg.setCornerRadius(16 * density);
            bg.setStroke((int) density, 0xFF22C55E);
            chip.setBackground(bg);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        LensOverlay.show(v.getContext());
                    } catch (Throwable ignored) {
                    }
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            lp.leftMargin = padH / 2;
            row.addView(chip, lp);

            // ---- "💬 محادثة كاملة" chip ----
            TextView chat = new TextView(inputBar.getContext());
            chat.setText("💬 محادثة كاملة");
            chat.setTextColor(0xFF93C5FD);
            chat.setTextSize(12.5f);
            chat.setTypeface(Typeface.DEFAULT_BOLD);
            chat.setPadding(padH, padV, padH, padV);
            GradientDrawable cbg = new GradientDrawable();
            cbg.setColor(0x333B82F6);
            cbg.setCornerRadius(16 * density);
            cbg.setStroke((int) density, 0xFF60A5FA);
            chat.setBackground(cbg);
            chat.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        ChatWindow.show(v.getContext());
                    } catch (Throwable ignored) {
                    }
                }
            });
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            clp.leftMargin = padH / 2;
            row.addView(chat, clp);

            // ---- "⚙️ الإعدادات" chip ----
            TextView set = new TextView(inputBar.getContext());
            set.setText("⚙️");
            set.setTextColor(0xFFCBD5E1);
            set.setTextSize(12.5f);
            set.setTypeface(Typeface.DEFAULT_BOLD);
            set.setPadding(padH, padV, padH, padV);
            GradientDrawable sbg = new GradientDrawable();
            sbg.setColor(0x3394A3B8);
            sbg.setCornerRadius(16 * density);
            sbg.setStroke((int) density, 0xFF94A3B8);
            set.setBackground(sbg);
            set.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        android.content.Context c = v.getContext();
                        android.content.Intent i = new android.content.Intent(c,
                                Class.forName("com.mastermod.survey.GeminiSettings"));
                        i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
                        c.startActivity(i);
                    } catch (Throwable ignored) {
                    }
                }
            });
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            slp.leftMargin = padH / 2;
            row.addView(set, slp);
        } catch (Throwable ignored) {
        }
    }
}
