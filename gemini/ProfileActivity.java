package com.mastermod.survey;

import android.accounts.AccountManager;
import android.app.Activity;
import android.content.Intent;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.reflect.Method;

/**
 * Magic Translation — personal account page (replaces the old registration/subscription screen).
 * Shows the linked Google/personal account with a green status indicator.
 * Options: link Google account, email login/register, logout. No telegram, no subscription.
 */
public final class ProfileActivity extends Activity {

    private static final int REQ_PICK_ACCOUNT = 7712;

    private TextView statusDot;
    private TextView statusText;

    private int dp(float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                getResources().getDisplayMetrics());
    }

    private TextView label(String txt, float sp, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(txt);
        t.setTextSize(sp);
        t.setTextColor(color);
        if (bold) {
            t.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return t;
    }

    private void styleButton(Button b, int color) {
        b.setTextColor(0xFFFFFFFF);
        b.setTextSize(13.5f);
        b.setAllCaps(false);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(color);
        bg.setCornerRadius(dp(12));
        b.setBackground(bg);
        b.setPadding(dp(8), dp(13), dp(8), dp(13));
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try {
            buildUi();
        } catch (Throwable t) {
            Toast.makeText(this, "خطأ: " + t, Toast.LENGTH_LONG).show();
        }
    }

    private void buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0B1220);
        root.setPadding(dp(22), dp(28), dp(22), dp(28));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(root, new android.view.ViewGroup.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView title = label("🌍  Magic Translation", 22, 0xFF22D3EE, true);
        title.setGravity(Gravity.CENTER);
        root.addView(title);
        TextView sub = label("حسابي الشخصي", 14, 0xFF94A3B8, false);
        sub.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.bottomMargin = dp(20);
        root.addView(sub, subLp);

        // ---- status card ----
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setPadding(dp(16), dp(14), dp(16), dp(14));
        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setColor(0xFF111C2E);
        cardBg.setCornerRadius(dp(14));
        cardBg.setStroke(dp(1), 0xFF24344E);
        card.setBackground(cardBg);

        statusDot = new TextView(this);
        LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(18), dp(18));
        dotLp.rightMargin = dp(10);
        card.addView(statusDot, dotLp);

        statusText = label("", 13, 0xFFCBD5E1, false);
        card.addView(statusText, new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        cardLp.bottomMargin = dp(18);
        root.addView(card, cardLp);

        // ---- app control: settings + chat ----
        Button settings = new Button(this);
        settings.setText("⚙️  الإعدادات والمنصات");
        styleButton(settings, 0xFF7C3AED);
        LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        sLp.bottomMargin = dp(10);
        root.addView(settings, sLp);
        settings.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    startActivity(new Intent(ProfileActivity.this,
                            Class.forName("com.mastermod.survey.GeminiSettings")));
                } catch (Throwable ignored) {
                }
            }
        });

        Button chat = new Button(this);
        chat.setText("💬  محادثة الذكاء الاصطناعي");
        styleButton(chat, 0xFF3B82F6);
        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        cLp.bottomMargin = dp(10);
        root.addView(chat, cLp);
        chat.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    ChatWindow.show(ProfileActivity.this);
                } catch (Throwable ignored) {
                }
            }
        });

        // ---- Google ----
        Button google = new Button(this);
        google.setText("🔗  تسجيل الدخول بحساب Google — ربط تلقائي");
        styleButton(google, 0xFF2563EB);
        google.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                pickGoogle();
            }
        });
        LinearLayout.LayoutParams gLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        gLp.bottomMargin = dp(10);
        root.addView(google, gLp);

        // ---- email ----
        Button email = new Button(this);
        email.setText("✏️  الدخول أو التسجيل بالبريد والرقم السري");
        styleButton(email, 0xFF0EA5E9);
        email.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    startActivity(new Intent(ProfileActivity.this,
                            Class.forName("com.mastermod.survey.LoginGateActivity")));
                } catch (Throwable ignored) {
                }
            }
        });
        LinearLayout.LayoutParams eLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        eLp.bottomMargin = dp(10);
        root.addView(email, eLp);

        // ---- logout ----
        Button logout = new Button(this);
        logout.setText("🚪  تسجيل الخروج");
        styleButton(logout, 0xFFDC2626);
        logout.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LoginManager.logout();
                Toast.makeText(ProfileActivity.this, "تم تسجيل الخروج", Toast.LENGTH_SHORT).show();
                try {
                    Intent i = new Intent(ProfileActivity.this,
                            Class.forName("com.mastermod.survey.LoginGateActivity"));
                    i.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
                    startActivity(i);
                } catch (Throwable ignored) {
                }
                finish();
            }
        });
        root.addView(logout);

        TextView foot = label("الحساب يُحفظ داخل الجهاز فقط — بدون بوتات أو اشتراكات", 11, 0xFF64748B, false);
        foot.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams footLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        footLp.topMargin = dp(16);
        root.addView(foot, footLp);

        setContentView(scroll);
        refresh();
    }

    private void refresh() {
        try {
            boolean in = LoginManager.isLoggedIn();
            String type = LoginManager.getType();
            String email = LoginManager.getEmail();
            if (in && "google".equals(type)) {
                setDot(0xFF16A34A);
                statusText.setText("🟢  مرتبط بحساب Google\n" + email);
            } else if (in && "guest".equals(type)) {
                setDot(0xFFF59E0B);
                statusText.setText("🟡  تستخدم التطبيق كضيف");
            } else if (in) {
                setDot(0xFF16A34A);
                statusText.setText("🟢  مسجل — " + email);
            } else {
                setDot(0xFF64748B);
                statusText.setText("⚪  غير مسجل — اختر طريقة الدخول");
            }
        } catch (Throwable ignored) {
        }
    }

    private void setDot(int color) {
        try {
            GradientDrawable d = new GradientDrawable();
            d.setShape(GradientDrawable.OVAL);
            d.setColor(color);
            statusDot.setBackground(d);
        } catch (Throwable ignored) {
        }
    }

    private void pickGoogle() {
        try {
            Intent intent = null;
            try {
                Method m = AccountManager.class.getMethod("newChooseAccountIntent",
                        android.accounts.Account.class, String.class, String[].class,
                        String.class, String.class, String[].class, Bundle.class);
                intent = (Intent) m.invoke(null, null, null, new String[]{"com.google"},
                        null, null, null, null);
            } catch (Throwable t1) {
                Method m = AccountManager.class.getMethod("newChooseAccountIntent",
                        android.accounts.Account.class, String.class, String[].class,
                        String.class, String.class, Bundle.class);
                intent = (Intent) m.invoke(null, null, null, new String[]{"com.google"},
                        null, null, null);
            }
            if (intent != null) {
                startActivityForResult(intent, REQ_PICK_ACCOUNT);
                return;
            }
            Toast.makeText(this, "تعذّر فتح اختيار حساب Google", Toast.LENGTH_LONG).show();
        } catch (Throwable t) {
            Toast.makeText(this,
                    "لا يوجد حساب Google على الجهاز — استخدم البريد أو الدخول كضيف",
                    Toast.LENGTH_LONG).show();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_PICK_ACCOUNT && resultCode == RESULT_OK && data != null) {
            String name = data.getStringExtra(AccountManager.KEY_ACCOUNT_NAME);
            if (name != null && name.length() > 0) {
                LoginManager.login("google", name);
                Toast.makeText(this, "✅ تم الربط بحساب Google", Toast.LENGTH_SHORT).show();
                refresh();
            }
        }
    }
}
