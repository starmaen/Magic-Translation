package com.mastermod.survey;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Magic Translation — home screen.
 * Every translation tool works on its own, without the floating ball:
 *  - partial translation (lens)  -> LensOverlay + CaptureService
 *  - image / document / text     -> TranslateActivity
 *  - floating ball + chat        -> FloatingService (optional)
 */
public final class HomeActivity extends Activity {

    private static final int REQ_OVERLAY = 8801;
    private static final int REQ_CAPTURE = 7713;
    private static final String PENDING = "pending_action";
    private static final String ACTION_LENS = "lens";
    private static final String ACTION_BALL = "ball";

    private TextView ballStatus;
    private String pendingAction;

    private int dp(float d) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, d,
                getResources().getDisplayMetrics());
    }

    private GradientDrawable bg(int color, float r) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(r));
        return d;
    }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            GeminiChat.init(getApplicationContext());
        } catch (Throwable ignored) {
        }
        if (b != null) {
            pendingAction = b.getString(PENDING);
        }
        try {
            buildUi();
        } catch (Throwable t) {
            Toast.makeText(this, "خطأ في الواجهة: " + t, Toast.LENGTH_LONG).show();
        }
    }

    @Override
    protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        if (pendingAction != null) {
            out.putString(PENDING, pendingAction);
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        updateBallStatus();
    }

    private void buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0B1220);
        root.setPadding(dp(18), dp(24), dp(18), dp(18));
        root.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(root, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView title = new TextView(this);
        title.setText("🌍  Magic Translation");
        title.setTextColor(0xFF22D3EE);
        title.setTextSize(22f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setGravity(Gravity.CENTER);
        root.addView(title);

        TextView sub = new TextView(this);
        sub.setText("اختر أداة الترجمة — كل أداة تعمل وحدها");
        sub.setTextColor(0xFF94A3B8);
        sub.setTextSize(13f);
        sub.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.topMargin = dp(4);
        subLp.bottomMargin = dp(18);
        root.addView(sub, subLp);

        // ---- 1) partial translation (lens) — no ball needed ----
        addCard(root, "✂️  الترجمة الجزئية (عدسة)",
                "إطار فوق أي نص على الشاشة — يعمل بدون الكرة العائمة",
                0xFF16A34A, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        startLens();
                    }
                });

        // ---- 2) image ----
        addCard(root, "🖼️  ترجمة صورة",
                "اختر صورة من الجهاز وترجم النص الظاهر فيها",
                0xFF0EA5E9, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openTranslate("image");
                    }
                });

        // ---- 3) document ----
        addCard(root, "📄  ترجمة وثيقة",
                "PDF أو DOCX أو TXT — ترجمة الصفحات والفقرات",
                0xFF7C3AED, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openTranslate("doc");
                    }
                });

        // ---- 4) text ----
        addCard(root, "✍️  ترجمة نصية",
                "اكتب أو الصق النص وترجمه مع النطق والنسخ والمشاركة",
                0xFFF59E0B, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openTranslate("text");
                    }
                });

        // ---- 5) AI chat (standalone screen) ----
        addCard(root, "🤖  محادثة الذكاء الاصطناعي",
                "شاشة دردشة مستقلة مع النموذج المفعّل — أسئلة عامة وترجمات",
                0xFF3B82F6, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            startActivity(new Intent(HomeActivity.this, ChatActivity.class));
                        } catch (Throwable t) {
                            Toast.makeText(HomeActivity.this, "تعذّر فتح المحادثة", Toast.LENGTH_SHORT).show();
                        }
                    }
                });

        // ---- 6) two-way voice translation ----
        addCard(root, "🎙️  ترجمة صوتية بين طرفين",
                "كل طرف يتحدث أو يكتب بلغته والآخر يقرأ ويسمع بلغته",
                0xFFEC4899, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            startActivity(new Intent(HomeActivity.this, VoiceActivity.class));
                        } catch (Throwable t) {
                            Toast.makeText(HomeActivity.this, "تعذّر فتح الترجمة الصوتية", Toast.LENGTH_SHORT).show();
                        }
                    }
                });

        // ---- 7) floating ball (optional) ----
        addCard(root, "💬  الكرة العائمة والمحادثة",
                "تشغيل الكرة العائمة للدردشة وترجمة الشاشة الكاملة",
                0xFF334155, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        toggleBall();
                    }
                });

        ballStatus = new TextView(this);
        ballStatus.setTextColor(0xFF86EFAC);
        ballStatus.setTextSize(12f);
        LinearLayout.LayoutParams bsLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        bsLp.topMargin = dp(6);
        bsLp.bottomMargin = dp(14);
        root.addView(ballStatus, bsLp);

        // ---- 8) settings ----
        addCard(root, "⚙️  الإعدادات والمزودون",
                "المفتاح والنموذج والمنصات",
                0xFF475569, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            startActivity(new Intent(HomeActivity.this, GeminiSettings.class));
                        } catch (Throwable ignored) {
                        }
                    }
                });

        // ---- 9) account ----
        addCard(root, "👤  حسابي الشخصي",
                "بيانات الحساب",
                0xFF475569, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            startActivity(new Intent(HomeActivity.this, ProfileActivity.class));
                        } catch (Throwable ignored) {
                        }
                    }
                });

        TextView foot = new TextView(this);
        foot.setText("Magic Translation");
        foot.setTextColor(0xFF475569);
        foot.setTextSize(11f);
        foot.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams fLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        fLp.topMargin = dp(16);
        root.addView(foot, fLp);

        setContentView(scroll);
        updateBallStatus();
    }

    private void addCard(LinearLayout root, String title, String desc, int color,
                         View.OnClickListener click) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(16), dp(14), dp(16), dp(14));
        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setColor(0xFF111C2E);
        cardBg.setCornerRadius(dp(16));
        cardBg.setStroke(dp(1), 0xFF24344E);
        card.setBackground(cardBg);
        card.setClickable(true);
        card.setFocusable(true);
        card.setOnClickListener(click);

        View bar = new View(this);
        bar.setBackground(bg(color, 3));
        LinearLayout.LayoutParams barLp = new LinearLayout.LayoutParams(dp(4), dp(38));
        barLp.rightMargin = dp(12);
        barLp.gravity = Gravity.CENTER_VERTICAL;

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.addView(bar, barLp);

        LinearLayout texts = new LinearLayout(this);
        texts.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(this);
        t.setText(title);
        t.setTextColor(0xFFE2E8F0);
        t.setTextSize(15.5f);
        t.setTypeface(Typeface.DEFAULT_BOLD);
        texts.addView(t);
        TextView d = new TextView(this);
        d.setText(desc);
        d.setTextColor(0xFF94A3B8);
        d.setTextSize(12f);
        LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dLp.topMargin = dp(3);
        texts.addView(d, dLp);
        row.addView(texts, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        card.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(10);
        root.addView(card, lp);
    }

    // ------------------------------------------------------------ actions

    private void openTranslate(String mode) {
        try {
            Intent i = new Intent(this, TranslateActivity.class);
            i.putExtra(TranslateActivity.EXTRA_MODE, mode);
            startActivity(i);
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر فتح أداة الترجمة", Toast.LENGTH_SHORT).show();
        }
    }

    private void startLens() {
        if (!Settings.canDrawOverlays(this)) {
            pendingAction = ACTION_LENS;
            requestOverlay();
            return;
        }
        if (Svc.ballRunning() || CaptureService.isActive()) {
            openLens();
            return;
        }
        // Ask for screen-capture permission once BEFORE leaving the app, so the lens
        // can capture later without any dialog and without the floating ball.
        try {
            startActivityForResult(new Intent(this, CapturePermissionActivity.class), REQ_CAPTURE);
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر طلب إذن التقاط الشاشة", Toast.LENGTH_LONG).show();
        }
    }

    private void openLens() {
        try {
            LensOverlay.show(this);
            moveTaskToBack(true);
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر فتح العدسة: " + t, Toast.LENGTH_LONG).show();
        }
    }

    private void toggleBall() {
        if (Svc.ballRunning()) {
            try {
                stopService(new Intent(this, Class.forName("com.mastermod.survey.FloatingService")));
                Toast.makeText(this, "تم إيقاف الكرة العائمة", Toast.LENGTH_SHORT).show();
            } catch (Throwable ignored) {
            }
            updateBallStatus();
            return;
        }
        if (!Settings.canDrawOverlays(this)) {
            pendingAction = ACTION_BALL;
            requestOverlay();
            return;
        }
        startBall();
    }

    private void startBall() {
        try {
            startForegroundService(new Intent(this, Class.forName("com.mastermod.survey.FloatingService")));
            Toast.makeText(this, "تم تشغيل الكرة العائمة", Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر تشغيل الكرة العائمة", Toast.LENGTH_LONG).show();
        }
        updateBallStatus();
    }

    private void requestOverlay() {
        try {
            Intent i = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:" + getPackageName()));
            startActivityForResult(i, REQ_OVERLAY);
        } catch (Throwable t) {
            pendingAction = null;
            Toast.makeText(this, "افتح إعدادات التطبيق وفعّل «الظهور فوق التطبيقات»",
                    Toast.LENGTH_LONG).show();
        }
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req == REQ_CAPTURE) {
            if (res == RESULT_OK) {
                openLens();
            } else {
                Toast.makeText(this, "يلزم السماح بالتقاط الشاشة للترجمة الجزئية",
                        Toast.LENGTH_LONG).show();
            }
            return;
        }
        if (req != REQ_OVERLAY) {
            return;
        }
        String action = pendingAction;
        pendingAction = null;
        if (!Settings.canDrawOverlays(this)) {
            Toast.makeText(this, "يلزم إذن «الظهور فوق التطبيقات» لهذه الأداة",
                    Toast.LENGTH_LONG).show();
            return;
        }
        if (ACTION_LENS.equals(action)) {
            startLens();
        } else if (ACTION_BALL.equals(action)) {
            startBall();
        }
    }

    private void updateBallStatus() {
        if (ballStatus == null) {
            return;
        }
        try {
            ballStatus.setText(Svc.ballRunning()
                    ? "● الكرة العائمة تعمل الآن — اضغط للإيقاف"
                    : "○ الكرة العائمة متوقفة — اضغط للتشغيل");
        } catch (Throwable ignored) {
        }
    }
}
