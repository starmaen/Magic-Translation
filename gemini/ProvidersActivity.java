package com.mastermod.survey;

import android.app.Activity;
import android.app.AlertDialog;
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
 * Magic Translation — UNIFIED platforms & models picker.
 * Every platform (Google Gemini + custom) is a card; tapping it opens a neat
 * dropdown with its models; tapping a model activates platform+model globally.
 * "Add platform" is a separate option at the bottom.
 */
public final class ProvidersActivity extends Activity {

    private LinearLayout listWrap;
    private TextView activeLine;
    private String expandedId = null;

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

    private GradientDrawable bg(int color, int stroke, float radius) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(radius));
        if (stroke != 0) {
            d.setStroke(dp(1), stroke);
        }
        return d;
    }

    private void styleBtn(Button b, int color) {
        b.setTextColor(0xFFFFFFFF);
        b.setTextSize(11.5f);
        b.setAllCaps(false);
        b.setBackground(bg(color, 0, 10));
        b.setPadding(dp(8), dp(8), dp(8), dp(8));
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0B1220);
        root.setPadding(dp(20), dp(24), dp(20), dp(24));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(root, new android.view.ViewGroup.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView title = label("🌍  Magic Translation", 21, 0xFF22D3EE, true);
        title.setGravity(Gravity.CENTER);
        root.addView(title);
        TextView sub = label("المنصات والمزودون — اضغط على المنصة لعرض نماذجها", 12.5f, 0xFF94A3B8, false);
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
        aLp.bottomMargin = dp(14);
        root.addView(activeLine, aLp);

        listWrap = new LinearLayout(this);
        listWrap.setOrientation(LinearLayout.VERTICAL);
        root.addView(listWrap);

        Button add = new Button(this);
        add.setText("＋  إضافة منصة جديدة");
        styleBtn(add, 0xFF7C3AED);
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

        TextView foot = label("المنصات المدعومة: Google Gemini · OpenRouter · DeepSeek · Groq · OpenAI · أي واجهة متوافقة",
                10.5f, 0xFF64748B, false);
        foot.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams fLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        fLp.topMargin = dp(12);
        root.addView(foot, fLp);

        setContentView(scroll);
        refresh();
    }

    private void refresh() {
        try {
            final List<ProviderStore.Provider> all = ProviderStore.list(this);
            String active = ProviderStore.activeId(this);
            ProviderStore.Provider act = ProviderStore.getActive(this);
            activeLine.setText("●  النشط الآن: " + act.name
                    + (act.model != null && act.model.length() > 0 ? "  •  " + act.model
                    : ("builtin".equals(act.format) ? "  •  تلقائي" : "")));

            listWrap.removeAllViews();
            for (final ProviderStore.Provider p : all) {
                boolean isActive = p.id.equals(active);
                listWrap.addView(buildPlatform(p, isActive));
            }
        } catch (Throwable t) {
            Toast.makeText(this, "خطأ: " + t, Toast.LENGTH_LONG).show();
        }
    }

    // ---------------------------------------------------------------- platform card

    private View buildPlatform(final ProviderStore.Provider p, final boolean active) {
        final boolean expanded = p.id.equals(expandedId);

        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(12), dp(10), dp(12), dp(12));
        card.setBackground(bg(active ? 0xFF0E2A1C : 0xFF111C2E,
                active ? 0xFF16A34A : 0xFF24344E, 14));

        // ---- header: tap → expand/collapse model list ----
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(4), dp(4), dp(4), dp(4));

        TextView dot = new TextView(this);
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.OVAL);
        d.setColor(active ? 0xFF16A34A : 0xFF475569);
        dot.setBackground(d);
        LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(13), dp(13));
        dotLp.rightMargin = dp(9);
        header.addView(dot, dotLp);

        TextView name = label((p.builtin ? "⭐ " : "🔗 ") + p.name, 14.5f, 0xFFFFFFFF, true);
        LinearLayout.LayoutParams nLp = new LinearLayout.LayoutParams(0,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        header.addView(name, nLp);

        TextView sum = label(modelSummary(p), 11f, 0xFF94A3B8, false);
        header.addView(sum);

        TextView arrow = label(expanded ? "  ▴" : "  ▾", 13f, 0xFF22D3EE, true);
        header.addView(arrow);

        header.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                expandedId = expanded ? null : p.id;
                refresh();
            }
        });
        card.addView(header, new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---- models dropdown ----
        if (expanded) {
            LinearLayout models = new LinearLayout(this);
            models.setOrientation(LinearLayout.VERTICAL);
            models.setPadding(dp(8), dp(6), dp(8), dp(2));
            models.setBackground(bg(0xFF0B1524, 0xFF24344E, 10));

            if (p.builtin) {
                models.addView(modelRow(p, "⚙️  تلقائي — يختار الأسرع (fallback chain)",
                        "auto".equals(GeminiChat.prefModel) || GeminiChat.prefModel.length() == 0, true));
                for (String m : GeminiChat.MODELS) {
                    models.addView(modelRow(p, m, m.equals(GeminiChat.prefModel), true));
                }
            } else {
                List<String> ms = parseModels(p.modelsJson);
                if (ms.isEmpty()) {
                    TextView hint = label("لا توجد نماذج بعد — اضغط «جلب النماذج» أو عدّل المنصة",
                            11f, 0xFFF59E0B, false);
                    hint.setPadding(dp(6), dp(8), dp(6), dp(8));
                    models.addView(hint);
                } else {
                    for (String m : ms) {
                        models.addView(modelRow(p, m, m.equals(p.model), false));
                    }
                }
            }

            LinearLayout.LayoutParams mLp = new LinearLayout.LayoutParams(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
            mLp.topMargin = dp(8);
            card.addView(models, mLp);
        }

        // ---- action buttons ----
        LinearLayout btns = new LinearLayout(this);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        bLp.topMargin = dp(8);

        if (!p.builtin) {
            Button fetch = new Button(this);
            fetch.setText("🔄 جلب النماذج");
            styleBtn(fetch, 0xFF0EA5E9);
            fetch.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    fetchAndPick(p);
                }
            });
            LinearLayout.LayoutParams f1 = new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            f1.rightMargin = dp(5);
            btns.addView(fetch, f1);

            Button test = new Button(this);
            test.setText("🧪 اختبار");
            styleBtn(test, 0xFF0EA5E9);
            test.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    doTest(p);
                }
            });
            LinearLayout.LayoutParams f2 = new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            f2.rightMargin = dp(5);
            btns.addView(test, f2);

            Button edit = new Button(this);
            edit.setText("✏️ تعديل");
            styleBtn(edit, 0xFFF59E0B);
            edit.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showEditor(p);
                }
            });
            LinearLayout.LayoutParams f3 = new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            f3.rightMargin = dp(5);
            btns.addView(edit, f3);

            Button del = new Button(this);
            del.setText("🗑");
            styleBtn(del, 0xFFDC2626);
            del.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    new AlertDialog.Builder(ProvidersActivity.this)
                            .setTitle("حذف المنصة")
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
            btns.addView(del, new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        } else {
            Button keyBtn = new Button(this);
            keyBtn.setText("🔑 إعدادات مفتاح Gemini");
            styleBtn(keyBtn, 0xFF475569);
            keyBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        startActivity(new Intent(ProvidersActivity.this,
                                Class.forName("com.mastermod.survey.GeminiSettings")));
                    } catch (Throwable ignored) {
                    }
                }
            });
            btns.addView(keyBtn, new LinearLayout.LayoutParams(0,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        }

        card.addView(btns, bLp);
        return card;
    }

    private String modelSummary(ProviderStore.Provider p) {
        if (p.builtin) {
            return "Gemini";
        }
        String m = p.model != null && p.model.length() > 0 ? p.model : "(بدون نموذج)";
        return m;
    }

    private View modelRow(final ProviderStore.Provider p, final String text,
                          boolean checked, final boolean builtin) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(6), dp(9), dp(6), dp(9));
        row.setBackground(bg(checked ? 0xFF14351F : 0x00000000, 0, 8));

        TextView t = label(text, 12f, checked ? 0xFF86EFAC : 0xFFCBD5E1, checked);
        LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(0,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        row.addView(t, tLp);

        if (checked) {
            row.addView(label("✔", 13f, 0xFF16A34A, true));
        }

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (builtin) {
                    // builtin Gemini platform + model
                    GeminiChat.applyModel("auto".equals(text) || text.startsWith("⚙️") ? "auto" : text);
                    ProviderStore.setActive(ProvidersActivity.this, ProviderStore.BUILTIN_ID);
                    Toast.makeText(ProvidersActivity.this,
                            "✔ Google Gemini • " + GeminiChat.prefModel, Toast.LENGTH_SHORT).show();
                } else {
                    p.model = text;
                    ProviderStore.save(ProvidersActivity.this, p);
                    ProviderStore.setActive(ProvidersActivity.this, p.id);
                    Toast.makeText(ProvidersActivity.this,
                            "✔ " + p.name + " • " + text, Toast.LENGTH_SHORT).show();
                }
                expandedId = null;
                refresh();
            }
        });

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(2);
        return row;
    }

    private List<String> parseModels(String json) {
        java.util.ArrayList<String> out = new java.util.ArrayList<>();
        try {
            org.json.JSONArray arr = new org.json.JSONArray(json == null ? "[]" : json);
            for (int i = 0; i < arr.length(); i++) {
                out.add(arr.getString(i));
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    // ---------------------------------------------------------------- actions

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
                            .setTitle("❌ فشل الاتصال — " + p.name)
                            .setMessage(error)
                            .setPositiveButton("حسنًا", null)
                            .show();
                }
            }
        });
    }

    private void showEditor(final ProviderStore.Provider existing) {
        LinearLayout form = new LinearLayout(this);
        form.setOrientation(LinearLayout.VERTICAL);
        form.setPadding(dp(20), dp(8), dp(20), dp(4));

        final EditText nameE = new EditText(this);
        nameE.setHint("اسم المنصة (مثال: OpenRouter)");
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
        modelE.setHint("النموذج (اختياري — يُجلب تلقائيًا)");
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
                .setTitle(existing == null ? "＋ إضافة منصة جديدة" : "✏️ تعديل المنصة")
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
                            p.name = "منصة";
                        }
                        if (p.baseUrl.length() == 0 || p.apiKey.length() == 0) {
                            Toast.makeText(ProvidersActivity.this,
                                    "الرابط والمفتاح مطلوبان", Toast.LENGTH_LONG).show();
                            return;
                        }
                        ProviderStore.save(ProvidersActivity.this, p);
                        expandedId = p.id;
                        refresh();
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
                            "تعذّر جلب النماذج — تحقق من الرابط/المفتاح (قد يحتاج المنصة VPN)",
                            Toast.LENGTH_LONG).show();
                    refresh();
                    return;
                }
                if (p.model != null && p.model.length() > 0 && models.contains(p.model)) {
                    Toast.makeText(ProvidersActivity.this,
                            "✅ " + models.size() + " نموذج — الحالي: " + p.model, Toast.LENGTH_SHORT).show();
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
                                ProviderStore.setActive(ProvidersActivity.this, p.id);
                                Toast.makeText(ProvidersActivity.this,
                                        "✔ تم التفعيل: " + p.name + " • " + p.model,
                                        Toast.LENGTH_SHORT).show();
                                expandedId = null;
                                refresh();
                            }
                        })
                        .setNegativeButton("لاحقًا", null)
                        .show();
            }
        });
    }
}
