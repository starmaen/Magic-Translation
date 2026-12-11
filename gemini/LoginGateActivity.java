package com.mastermod.survey;

import android.accounts.AccountManager;
import android.app.Activity;
import android.content.Intent;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.reflect.Method;

/**
 * Magic Translation — login & registration screen.
 * Options: Google account link (auto), email + password + PIN (fixed secret), or guest.
 */
public final class LoginGateActivity extends Activity {

    private static final String SECRET = "maen@maen@1741965";
    private static final int REQ_PICK_ACCOUNT = 7711;

    private EditText emailInput;
    private EditText passInput;
    private EditText pinInput;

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

    private EditText field(String hint) {
        EditText e = new EditText(this);
        e.setSingleLine(true);
        e.setHint(hint);
        e.setHintTextColor(0xFF475569);
        e.setTextColor(0xFFE2E8F0);
        e.setTextSize(13);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xFF1E293B);
        bg.setCornerRadius(dp(12));
        bg.setStroke(dp(1), 0xFF334155);
        e.setBackground(bg);
        e.setPadding(dp(14), dp(12), dp(14), dp(12));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup1(), ViewGroup1());
        lp.topMargin = dp(8);
        lp.bottomMargin = dp(10);
        return e;
    }

    private int ViewGroup1() {
        return android.view.ViewGroup.LayoutParams.MATCH_PARENT;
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
        TextView sub = label("الدخول والاشتراك", 14, 0xFF94A3B8, false);
        sub.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.bottomMargin = dp(20);
        root.addView(sub, subLp);

        // ---- Google ----
        Button google = new Button(this);
        google.setText("🔗  الدخول بحساب Google — تفعيل تلقائي");
        styleButton(google, 0xFF2563EB);
        google.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                pickGoogle();
            }
        });
        root.addView(google);

        // ---- divider ----
        TextView or = label("—  أو التسجيل بالبريد  —", 12, 0xFF64748B, false);
        or.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams orLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        orLp.topMargin = dp(14);
        orLp.bottomMargin = dp(6);
        root.addView(or, orLp);

        // ---- email / password / pin ----
        emailInput = field("البريد الإلكتروني");
        emailInput.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS);
        passInput = field("كلمة المرور");
        passInput.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        pinInput = field("الرقم السري (تحت كلمة المرور)");
        pinInput.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        root.addView(emailInput);
        root.addView(passInput);
        root.addView(pinInput);

        // ---- login / register ----
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        Button loginBtn = new Button(this);
        loginBtn.setText("دخول");
        styleButton(loginBtn, 0xFF16A34A);
        loginBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                doEmailLogin(false);
            }
        });
        LinearLayout.LayoutParams b1 = new LinearLayout.LayoutParams(
                0, android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        b1.rightMargin = dp(6);
        row.addView(loginBtn, b1);

        Button regBtn = new Button(this);
        regBtn.setText("تسجيل");
        styleButton(regBtn, 0xFF0EA5E9);
        regBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                doEmailLogin(true);
            }
        });
        LinearLayout.LayoutParams b2 = new LinearLayout.LayoutParams(
                0, android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        b2.leftMargin = dp(6);
        row.addView(regBtn, b2);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        rowLp.topMargin = dp(6);
        rowLp.bottomMargin = dp(16);
        root.addView(row, rowLp);

        // ---- guest ----
        Button guest = new Button(this);
        guest.setText("👤  الدخول كضيف");
        styleButton(guest, 0xFF334155);
        guest.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                finishLogin("guest", "ضيف");
            }
        });
        root.addView(guest);

        TextView foot = label("المفتاح والحساب يُحفظان داخل الجهاز فقط", 11, 0xFF64748B, false);
        foot.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams footLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        footLp.topMargin = dp(16);
        root.addView(foot, footLp);

        setContentView(scroll);
    }

    // ---------------- Google account link ----------------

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
                finishLogin("google", name);
            }
        }
    }

    // ---------------- email + secret ----------------

    private void doEmailLogin(boolean register) {
        String email = emailInput.getText().toString().trim();
        String pass = passInput.getText().toString().trim();
        String pin = pinInput.getText().toString().trim();
        if (email.length() == 0) {
            Toast.makeText(this, "أدخل البريد الإلكتروني", Toast.LENGTH_SHORT).show();
            return;
        }
        boolean ok = SECRET.equals(pass) || SECRET.equals(pin);
        if (!ok) {
            Toast.makeText(this,
                    "❌ الرقم السري/كلمة المرور غير صحيحة",
                    Toast.LENGTH_LONG).show();
            return;
        }
        finishLogin(register ? "register" : "email", email);
    }

    private void finishLogin(String type, String email) {
        LoginManager.login(type, email);
        try {
            Intent i = new Intent(this, Class.forName("com.mastermod.survey.MainActivity"));
            i.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            startActivity(i);
        } catch (Throwable ignored) {
        }
        finish();
    }
}
