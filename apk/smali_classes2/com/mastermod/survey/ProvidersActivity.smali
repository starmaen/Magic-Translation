.class public final Lcom/mastermod/survey/ProvidersActivity;
.super Landroid/app/Activity;
.source "ProvidersActivity.java"


# instance fields
.field private activeLine:Landroid/widget/TextView;

.field private listWrap:Landroid/widget/LinearLayout;


# direct methods
.method static bridge synthetic -$$Nest$mdoTest(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ProvidersActivity;->doTest(Lcom/mastermod/survey/ProviderStore$Provider;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfetchAndPick(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ProvidersActivity;->fetchAndPick(Lcom/mastermod/survey/ProviderStore$Provider;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/ProvidersActivity;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowEditor(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ProvidersActivity;->showEditor(Lcom/mastermod/survey/ProviderStore$Provider;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private buildRow(Lcom/mastermod/survey/ProviderStore$Provider;Z)Landroid/view/View;
    .registers 14

    .line 144
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 145
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 146
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 148
    if-eqz p2, :cond_2b

    const v4, -0xf1d5e4

    goto :goto_2e

    :cond_2b
    const v4, -0xeee3d2

    :goto_2e
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 149
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 150
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v5

    const v6, -0xe95cb6

    if-eqz p2, :cond_46

    move v7, v6

    goto :goto_49

    :cond_46
    const v7, -0xdbcbb2

    :goto_49
    invoke-virtual {v3, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 151
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 154
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 155
    const/16 v7, 0x10

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 157
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 158
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 159
    invoke-virtual {v8, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 160
    if-eqz p2, :cond_6e

    move v9, v6

    goto :goto_71

    :cond_6e
    const v9, -0xb8aa97

    :goto_71
    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 161
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 162
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    invoke-direct {v8, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 163
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 164
    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    iget-boolean v7, p1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v7, :cond_96

    const-string v7, "\u2b50 "

    goto :goto_98

    :cond_96
    const-string v7, ""

    :goto_98
    iget-object v8, p1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41700000    # 15.0f

    const/4 v9, -0x1

    invoke-direct {p0, v7, v8, v9, v1}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 167
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v5, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 169
    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    iget-boolean v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v1, :cond_c5

    .line 175
    const-string v1, "Google Gemini \u2014 \u0627\u0644\u0645\u062f\u0645\u062c \u2022 \u064a\u0639\u0645\u0644 \u0628\u0645\u0641\u062a\u0627\u062d\u0643 \u0627\u0644\u062d\u0627\u0644\u064a"

    goto :goto_ef

    .line 177
    :cond_c5
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    if-eqz v1, :cond_d4

    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_d4

    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    goto :goto_d6

    :cond_d4
    const-string v1, "(\u0628\u062f\u0648\u0646 \u0646\u0645\u0648\u0630\u062c)"

    :goto_d6
    iget-object v3, p1, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "\n"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 180
    :goto_ef
    const/high16 v3, 0x41300000    # 11.0f

    const v7, -0x6b5c48

    invoke-direct {p0, v1, v3, v7, v5}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 181
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v10

    iput v10, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 185
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 193
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 195
    if-nez p2, :cond_140

    .line 196
    new-instance p2, Landroid/widget/Button;

    invoke-direct {p2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 197
    const-string v2, "\u2714 \u062a\u0641\u0639\u064a\u0644"

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 198
    invoke-direct {p0, p2, v6}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 199
    new-instance v2, Lcom/mastermod/survey/ProvidersActivity$2;

    invoke-direct {v2, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$2;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 210
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 211
    invoke-virtual {v1, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    :cond_140
    iget-boolean p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-nez p2, :cond_1b0

    .line 215
    new-instance p2, Landroid/widget/Button;

    invoke-direct {p2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 216
    const-string v2, "\ud83e\uddea \u0627\u062e\u062a\u0628\u0627\u0631"

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 217
    const v2, -0xf15a17

    invoke-direct {p0, p2, v2}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 218
    new-instance v2, Lcom/mastermod/survey/ProvidersActivity$3;

    invoke-direct {v2, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$3;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 226
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 227
    invoke-virtual {v1, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    new-instance p2, Landroid/widget/Button;

    invoke-direct {p2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 230
    const-string v2, "\u270f\ufe0f \u062a\u0639\u062f\u064a\u0644"

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 231
    const v2, -0xa61f5

    invoke-direct {p0, p2, v2}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 232
    new-instance v2, Lcom/mastermod/survey/ProvidersActivity$4;

    invoke-direct {v2, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$4;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 240
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 241
    invoke-virtual {v1, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    new-instance p2, Landroid/widget/Button;

    invoke-direct {p2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 244
    const-string v2, "\ud83d\uddd1 \u062d\u0630\u0641"

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 245
    const v2, -0x23d9da

    invoke-direct {p0, p2, v2}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 246
    new-instance v2, Lcom/mastermod/survey/ProvidersActivity$5;

    invoke-direct {v2, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$5;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 265
    invoke-virtual {v1, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    :cond_1b0
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    return-object v0
.end method

.method private doTest(Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 4

    .line 273
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064a \u0627\u0644\u0627\u062e\u062a\u0628\u0627\u0631\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 274
    new-instance v0, Lcom/mastermod/survey/ProvidersActivity$6;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$6;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-static {p1, v0}, Lcom/mastermod/survey/ProviderStore;->test(Lcom/mastermod/survey/ProviderStore$Provider;Lcom/mastermod/survey/ProviderStore$Callback;)V

    .line 292
    return-void
.end method

.method private dp(F)I
    .registers 4

    .line 35
    nop

    .line 36
    invoke-virtual {p0}, Lcom/mastermod/survey/ProvidersActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 35
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private fetchAndPick(Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 4

    .line 368
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064a \u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 369
    new-instance v0, Lcom/mastermod/survey/ProvidersActivity$8;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$8;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-static {p0, p1, v0}, Lcom/mastermod/survey/ProviderStore;->fetchModels(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;Lcom/mastermod/survey/ProviderStore$Callback;)V

    .line 404
    return-void
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 40
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 43
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 44
    if-eqz p4, :cond_15

    .line 45
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 47
    :cond_15
    return-object v0
.end method

.method private refresh()V
    .registers 8

    .line 128
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 129
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->activeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 130
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object v2

    .line 131
    iget-object v3, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    iget-object v4, v2, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    .line 132
    iget-object v5, v2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    if-eqz v5, :cond_32

    iget-object v5, v2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_32

    iget-object v2, v2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  \u2022  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_34

    :cond_32
    const-string v2, ""

    :goto_34
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0627\u0644\u0645\u0632\u0648\u062f \u0627\u0644\u0646\u0634\u0637 \u0627\u0644\u0622\u0646: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 131
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    iget-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 135
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_57
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_73

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mastermod/survey/ProviderStore$Provider;

    .line 136
    iget-object v3, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    iget-object v4, v2, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-direct {p0, v2, v4}, Lcom/mastermod/survey/ProvidersActivity;->buildRow(Lcom/mastermod/survey/ProviderStore$Provider;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_72
    .catchall {:try_start_0 .. :try_end_72} :catchall_74

    .line 137
    goto :goto_57

    .line 140
    :cond_73
    goto :goto_90

    .line 138
    :catchall_74
    move-exception v0

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062e\u0637\u0623: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 141
    :goto_90
    return-void
.end method

.method private showEditor(Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 14

    .line 296
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 297
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 298
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 300
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 301
    const-string v1, "\u0627\u0633\u0645 \u0627\u0644\u0645\u0632\u0648\u062f (\u0645\u062b\u0627\u0644: OpenRouter)"

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 302
    const/4 v1, -0x1

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 303
    const v2, -0x9b8b75

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 304
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    new-instance v9, Landroid/widget/EditText;

    invoke-direct {v9, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 307
    const-string v3, "\u0627\u0644\u0631\u0627\u0628\u0637 (Base URL) \u2014 \u0645\u062b\u0627\u0644: https://openrouter.ai/api/v1"

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 308
    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 309
    invoke-virtual {v9, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 310
    const/16 v3, 0x11

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 311
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 314
    const-string v3, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d (API Key)"

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 315
    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 316
    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 317
    const/16 v3, 0x81

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 318
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 321
    const-string v3, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c (\u0627\u062e\u062a\u064a\u0627\u0631\u064a \u2014 \u064a\u064f\u062c\u0644\u0628 \u062a\u0644\u0642\u0627\u0626\u064a\u064b\u0627 \u0628\u0639\u062f \u0627\u0644\u062d\u0641\u0638)"

    invoke-virtual {v11, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 322
    invoke-virtual {v11, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 323
    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 324
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    if-eqz p1, :cond_92

    .line 327
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 328
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 329
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 330
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v11, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 333
    :cond_92
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 334
    if-nez p1, :cond_9c

    const-string v2, "\uff0b \u0625\u0636\u0627\u0641\u0629 \u0645\u0632\u0648\u062f / \u0645\u0646\u0635\u0629"

    goto :goto_9e

    :cond_9c
    const-string v2, "\u270f\ufe0f \u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0645\u0632\u0648\u062f"

    :goto_9e
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 335
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mastermod/survey/ProvidersActivity$7;

    move-object v5, v1

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v5 .. v11}, Lcom/mastermod/survey/ProvidersActivity$7;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 336
    const-string p1, "\u062d\u0641\u0638"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 363
    const-string v0, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 364
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 365
    return-void
.end method

.method private styleBtn(Landroid/widget/Button;I)V
    .registers 6

    .line 51
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 52
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 53
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 54
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 55
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 56
    const/high16 p2, 0x41200000    # 10.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 57
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 58
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41100000    # 9.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 59
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 13

    .line 63
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 64
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 65
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    const v1, -0xf4ede0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 67
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v3

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 69
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 71
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    const/high16 v2, 0x41a80000    # 21.0f

    const v5, -0xdd2c12

    const-string v6, "\ud83c\udf0d  Magic Translation"

    invoke-direct {p0, v6, v2, v5, v0}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 76
    const/16 v5, 0x11

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 77
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    const-string v2, "\u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646 \u0648\u0627\u0644\u0645\u0646\u0635\u0627\u062a (AI)"

    const/high16 v6, 0x41600000    # 14.0f

    const v7, -0x6b5c48

    const/4 v8, 0x0

    invoke-direct {p0, v2, v6, v7, v8}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 79
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 80
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 83
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 84
    invoke-virtual {p1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    const-string v2, ""

    const/high16 v7, 0x41400000    # 12.0f

    const v9, -0xe95cb6

    invoke-direct {p0, v2, v7, v9, v0}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    .line 87
    iget-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 88
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    const/high16 v7, 0x41800000    # 16.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 92
    iget-object v10, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    invoke-virtual {p1, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    .line 95
    iget-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 99
    const-string v2, "\uff0b  \u0625\u0636\u0627\u0641\u0629 \u0645\u0632\u0648\u062f / \u0645\u0646\u0635\u0629"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 100
    invoke-direct {p0, v0, v9}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 101
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 104
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 105
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    new-instance v2, Lcom/mastermod/survey/ProvidersActivity$1;

    invoke-direct {v2, p0}, Lcom/mastermod/survey/ProvidersActivity$1;-><init>(Lcom/mastermod/survey/ProvidersActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    const/high16 v0, 0x41300000    # 11.0f

    const v2, -0x9b8b75

    const-string v7, "\u064a\u062f\u0639\u0645: OpenRouter \u00b7 DeepSeek \u00b7 Groq \u00b7 OpenAI \u00b7 \u0623\u064a \u0645\u0646\u0635\u0629 \u0645\u062a\u0648\u0627\u0641\u0642\u0629 \u00b7 \u0623\u0648 \u0633\u064a\u0631\u0641\u0631 \u0645\u062d\u0644\u064a"

    invoke-direct {p0, v7, v0, v2, v8}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 115
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 116
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 119
    invoke-direct {p0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 120
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    invoke-virtual {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->setContentView(Landroid/view/View;)V

    .line 123
    invoke-direct {p0}, Lcom/mastermod/survey/ProvidersActivity;->refresh()V

    .line 124
    return-void
.end method
