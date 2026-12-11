package com.mastermod.survey;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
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

import java.util.List;

/**
 * Magic Translation — providers hub: built-in Google Gemini + any custom platform
 * (OpenAI-compatible or Gemini-compatible). Add with name + base URL + key;
 * models are auto-discovered; tap to activate. The chat uses the active provider.
 */
public final class ProvidersActivity extends Activity {

    private LinearLayout listWrap;
    private TextView activeLine;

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

    private void styleBtn(Button b, int color) {
        b.setTextColor(0xFFFFFFFF);
        b.setTextSize(12f);
        b.setAllCaps(false);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(color);
        bg.setCornerRadius(dp(10));
        b.setBackground(bg);
        b.setPadding(dp(8), dp(9), dp(8), dp(9));
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0B1220);
        root.setPadding(dp(20), dp(26), dp(20), dp(26));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(root, new android.view.ViewGroup.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView title = label("🌍  Magic Translation", 21, 0xFF22D3EE, true);
        title.setGravity(Gravity.CENTER);
        root.addView(title);
        TextView sub = label("المزودون والمنصات (AI)", 14, 0xFF94A3B8, false);
        sub.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.bottomMargin = dp(6);
        root.addView(sub, subLp);

        activeLine = label("", 12, 0xFF16A34A, true);
        activeLine.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams aLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        aLp.bottomMargin = dp(16);
        root.addView(activeLine, aLp);

        listWrap = new LinearLayout(this);
        listWrap.setOrientation(LinearLayout.VERTICAL);
        root.addView(listWrap);

        Button add = new Button(this);
        add.setText("＋  إضافة مزود / منصة");
        styleBtn(add, 0xFF16A34A);
        LinearLayout.LayoutParams addLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        addLp.topMargin = dp(16);
        root.addView(add, addLp);
        add.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showEditor(null);
            }
        });

        TextView foot = label("يدعم: OpenRouter · DeepSeek · Groq · OpenAI · أي منصة متوافقة · أو سيرفر محلي",
                11, 0xFF64748B, false);
        foot.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams fLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        fLp.topMargin = dp(14);
        root.addView(foot, fLp);

        setContentView(scroll);
        refresh();
    }

    private void refresh() {
        try {
            final List<ProviderStore.Provider> all = ProviderStore.list(this);
            String active = ProviderStore.activeId(this);
            ProviderStore.Provider act = ProviderStore.getActive(this);
            activeLine.setText("المزود النشط الآن: " + act.name
                    + (act.model != null && act.model.length() > 0 ? "  •  " + act.model : ""));

            listWrap.removeAllViews();
            for (final ProviderStore.Provider p : all) {
                listWrap.addView(buildRow(p, p.id.equals(active)));
            }
        } catch (Throwable t) {
            Toast.makeText(this, "خطأ: " + t, Toast.LENGTH_LONG).show();
        }
    }

    private View buildRow(final ProviderStore.Provider p, boolean active) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.VERTICAL);
        row.setPadding(dp(14), dp(12), dp(14), dp(12));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(active ? 0xFF0E2A1C : 0xFF111C2E);
        bg.setCornerRadius(dp(14));
        bg.setStroke(dp(1), active ? 0xFF16A34A : 0xFF24344E);
        row.setBackground(bg);

        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);

        TextView dot = new TextView(this);
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.OVAL);
        d.setColor(active ? 0xFF16A34A : 0xFF475569);
        dot.setBackground(d);
        LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(14), dp(14));
        dotLp.rightMargin = dp(10);
        head.addView(dot, dotLp);

        TextView name = label((p.builtin ? "⭐ " : "") + p.name, 15, 0xFFFFFFFF, true);
        LinearLayout.LayoutParams nLp = new LinearLayout.LayoutParams(0,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        head.addView(name, nLp);

        row.addView(head);

        String info;
        if (p.builtin) {
            info = "Google Gemini — المدمج • يعمل بمفتاحك الحالي";
        } else {
            info = (p.model != null && p.model.length() > 0 ? p.model : "(بدون نموذج)")
                    + "\n" + p.baseUrl;
        }
        TextView infoT = label(info, 11, 0xFF94A3B8, false);
        LinearLayout.LayoutParams iLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        iLp.topMargin = dp(6);
        row.addView(infoT, iLp);

        // buttons
        LinearLayout btns = new LinearLayout(this);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        bLp.topMargin = dp(10);

        if (!active) {
            Button use = new Button(this);
            use.setText("✔ تفعيل");
            styleBtn(use, 0xFF16A34A);
            use.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    ProviderStore.setActive(ProvidersActivity.this, p.id);
                    Toast.makeText(ProvidersActivity.this, "✔ تم التفعيل: " + p.name,
                            Toast.LENGTH_SHORT).show();
                    refresh();
                }
            });
            LinearLayout.LayoutParams uLp = new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            uLp.rightMargin = dp(6);
            btns.addView(use, uLp);
        }

        if (!p.builtin) {
            Button test = new Button(this);
            test.setText("🧪 اختبار");
            styleBtn(test, 0xFF0EA5E9);
            test.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    doTest(p);
                }
            });
            LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            tLp.rightMargin = dp(6);
            btns.addView(test, tLp);

            Button edit = new Button(this);
            edit.setText("✏️ تعديل");
            styleBtn(edit, 0xFFF59E0B);
            edit.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showEditor(p);
                }
            });
            LinearLayout.LayoutParams eLp = new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            eLp.rightMargin = dp(6);
            btns.addView(edit, eLp);

            Button del = new Button(this);
            del.setText("🗑 حذف");
            styleBtn(del, 0xFFDC2626);
            del.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    new AlertDialog.Builder(ProvidersActivity.this)
                            .setTitle("حذف المزود")
                            .setMessage("حذف \"" + p.name + "\" نهائيًا؟")
                            .setPositiveButton("حذف", new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface dialog, int which) {
                                    ProviderStore.delete(ProvidersActivity.this, p.id);
                                    refresh();
                                }
                            })
                            .setNegativeButton("إلغاء", null)
                            .show();
                }
            });
            LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            btns.addView(del, dLp);
        }

        row.addView(btns, bLp);
        return row;
    }

    private void doTest(final ProviderStore.Provider p) {
        Toast.makeText(this, "⏳ جاري الاختبار…", Toast.LENGTH_SHORT).show();
        ProviderStore.test(p, new ProviderStore.Callback<String>() {
            @Override
            public void onResult(boolean ok, String data, String error) {
                if (ok) {
                    new AlertDialog.Builder(ProvidersActivity.this)
                            .setTitle("✅ الاتصال ناجح — " + p.name)
                            .setMessage(data)
                            .setPositiveButton("حسنًا", null)
                            .show();
                } else {
                    new AlertDialog.Builder(ProvidersActivity.this)
                            .setTitle("❌ فشل الاتصال")
                            .setMessage(error)
                            .setPositiveButton("حسنًا", null)
                            .show();
                }
            }
        });
    }

    /** Add or edit a provider. */
    private void showEditor(final ProviderStore.Provider existing) {
        LinearLayout form = new LinearLayout(this);
        form.setOrientation(LinearLayout.VERTICAL);
        form.setPadding(dp(20), dp(8), dp(20), dp(4));

        final EditText nameE = new EditText(this);
        nameE.setHint("اسم المزود (مثال: OpenRouter)");
        nameE.setTextColor(0xFFFFFFFF);
        nameE.setHintTextColor(0xFF64748B);
        form.addView(nameE);

        final EditText baseE = new EditText(this);
        baseE.setHint("الرابط (Base URL) — مثال: https://openrouter.ai/api/v1");
        baseE.setTextColor(0xFFFFFFFF);
        baseE.setHintTextColor(0xFF64748B);
        baseE.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        form.addView(baseE);

        final EditText keyE = new EditText(this);
        keyE.setHint("المفتاح (API Key)");
        keyE.setTextColor(0xFFFFFFFF);
        keyE.setHintTextColor(0xFF64748B);
        keyE.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        form.addView(keyE);

        final EditText modelE = new EditText(this);
        modelE.setHint("النموذج (اختياري — يُجلب تلقائيًا بعد الحفظ)");
        modelE.setTextColor(0xFFFFFFFF);
        modelE.setHintTextColor(0xFF64748B);
        form.addView(modelE);

        if (existing != null) {
            nameE.setText(existing.name);
            baseE.setText(existing.baseUrl);
            keyE.setText(existing.apiKey);
            modelE.setText(existing.model);
        }

        new AlertDialog.Builder(this)
                .setTitle(existing == null ? "＋ إضافة مزود / منصة" : "✏️ تعديل المزود")
                .setView(form)
                .setPositiveButton("حفظ", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        ProviderStore.Provider p = existing != null ? existing : new ProviderStore.Provider();
                        if (existing == null) {
                            p.id = java.util.UUID.randomUUID().toString();
                            p.builtin = false;
                            p.format = "auto";
                        }
                        p.name = nameE.getText().toString().trim();
                        p.baseUrl = ProviderStore.normalizeBase(baseE.getText().toString());
                        p.apiKey = keyE.getText().toString().trim();
                        p.model = modelE.getText().toString().trim();
                        if (p.name.length() == 0) {
                            p.name = "مزود";
                        }
                        if (p.baseUrl.length() == 0 || p.apiKey.length() == 0) {
                            Toast.makeText(ProvidersActivity.this,
                                    "الرابط والمفتاح مطلوبان", Toast.LENGTH_LONG).show();
                            return;
                        }
                        ProviderStore.save(ProvidersActivity.this, p);
                        refresh();
                        // fetch models + let user pick
                        fetchAndPick(p);
                    }
                })
                .setNegativeButton("إلغاء", null)
                .show();
    }

    private void fetchAndPick(final ProviderStore.Provider p) {
        Toast.makeText(this, "⏳ جاري جلب النماذج…", Toast.LENGTH_SHORT).show();
        ProviderStore.fetchModels(this, p, new ProviderStore.Callback<List<String>>() {
            @Override
            public void onResult(boolean ok, final List<String> models, String error) {
                if (!ok || models == null || models.isEmpty()) {
                    Toast.makeText(ProvidersActivity.this,
                            "تعذّر جلب النماذج — اكتب اسم النموذج يدويًا بالتعديل", Toast.LENGTH_LONG).show();
                    refresh();
                    return;
                }
                if (p.model != null && p.model.length() > 0 && models.contains(p.model)) {
                    Toast.makeText(ProvidersActivity.this, "✅ تم الحفظ — النموذج: " + p.model,
                            Toast.LENGTH_SHORT).show();
                    refresh();
                    return;
                }
                final String[] arr = models.toArray(new String[0]);
                new AlertDialog.Builder(ProvidersActivity.this)
                        .setTitle("اختر النموذج (" + models.size() + ")")
                        .setItems(arr, new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface dialog, int which) {
                                p.model = arr[which];
                                ProviderStore.save(ProvidersActivity.this, p);
                                if (ProviderStore.activeId(ProvidersActivity.this).equals(p.id)) {
                                    ProviderStore.setActive(ProvidersActivity.this, p.id);
                                }
                                Toast.makeText(ProvidersActivity.this,
                                        "✅ النموذج: " + p.model, Toast.LENGTH_SHORT).show();
                                refresh();
                            }
                        })
                        .setNegativeButton("لاحقًا", null)
                        .show();
            }
        });
    }
}
