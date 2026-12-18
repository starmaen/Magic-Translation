.class public final Lcom/mastermod/survey/ProvidersActivity;
.super Landroid/app/Activity;
.source "ProvidersActivity.java"


# instance fields
.field private activeLine:Landroid/widget/TextView;

.field private expandedId:Ljava/lang/String;

.field private listWrap:Landroid/widget/LinearLayout;


# direct methods
.method static bridge synthetic -$$Nest$fputexpandedId(Lcom/mastermod/survey/ProvidersActivity;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity;->expandedId:Ljava/lang/String;

    return-void
.end method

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
    .registers 2

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mastermod/survey/ProvidersActivity;->expandedId:Ljava/lang/String;

    return-void
.end method

.method private bg(IIF)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 52
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 53
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 54
    invoke-direct {p0, p3}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 55
    if-eqz p2, :cond_1b

    .line 56
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 58
    :cond_1b
    return-object v0
.end method

.method private buildPlatform(Lcom/mastermod/survey/ProviderStore$Provider;Z)Landroid/view/View;
    .registers 19

    .line 156
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    iget-object v3, v0, Lcom/mastermod/survey/ProvidersActivity;->expandedId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 158
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v5}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v5

    invoke-virtual {v3, v6, v8, v9, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 161
    if-eqz p2, :cond_32

    const v5, -0xf1d5e4

    goto :goto_35

    :cond_32
    const v5, -0xeee3d2

    .line 162
    :goto_35
    const v6, -0xe95cb6

    const v8, -0xdbcbb2

    if-eqz p2, :cond_3f

    move v9, v6

    goto :goto_40

    :cond_3f
    move v9, v8

    .line 161
    :goto_40
    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v0, v5, v9, v10}, Lcom/mastermod/survey/ProvidersActivity;->bg(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 165
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 166
    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 167
    const/16 v10, 0x10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 168
    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v10}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v10

    invoke-virtual {v5, v11, v12, v13, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 170
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 171
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 172
    invoke-virtual {v11, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 173
    if-eqz p2, :cond_7c

    goto :goto_7f

    :cond_7c
    const v6, -0xb8aa97

    :goto_7f
    invoke-virtual {v11, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 174
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41500000    # 13.0f

    invoke-direct {v0, v11}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v14

    invoke-direct {v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 176
    const/high16 v13, 0x41100000    # 9.0f

    invoke-direct {v0, v13}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v13

    iput v13, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 177
    invoke-virtual {v5, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    iget-boolean v6, v1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v6, :cond_a6

    const-string v6, "\u2b50 "

    goto :goto_a8

    :cond_a6
    const-string v6, "\ud83d\udd17 "

    :goto_a8
    iget-object v10, v1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v10, 0x41680000    # 14.5f

    const/4 v13, -0x1

    invoke-direct {v0, v6, v10, v13, v4}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 180
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v9, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 182
    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    invoke-direct/range {p0 .. p1}, Lcom/mastermod/survey/ProvidersActivity;->modelSummary(Lcom/mastermod/survey/ProviderStore$Provider;)Ljava/lang/String;

    move-result-object v6

    const v10, -0x6b5c48

    const/high16 v12, 0x41300000    # 11.0f

    invoke-direct {v0, v6, v12, v10, v9}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 185
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    if-eqz v2, :cond_e2

    const-string v6, "  \u25b4"

    goto :goto_e4

    :cond_e2
    const-string v6, "  \u25be"

    :goto_e4
    const v10, -0xdd2c12

    invoke-direct {v0, v6, v11, v10, v4}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 188
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    new-instance v6, Lcom/mastermod/survey/ProvidersActivity$2;

    invoke-direct {v6, v0, v2, v1}, Lcom/mastermod/survey/ProvidersActivity$2;-><init>(Lcom/mastermod/survey/ProvidersActivity;ZLcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    const v5, -0xa61f5

    const/high16 v6, 0x41000000    # 8.0f

    if-eqz v2, :cond_1c0

    .line 203
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 205
    invoke-direct {v0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v13

    const/high16 v14, 0x40000000    # 2.0f

    invoke-direct {v0, v14}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v14

    invoke-virtual {v2, v10, v15, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 206
    const v10, -0xf4eadc

    invoke-direct {v0, v10, v8, v7}, Lcom/mastermod/survey/ProvidersActivity;->bg(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 208
    iget-boolean v7, v1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v7, :cond_169

    .line 209
    sget-object v7, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 210
    const-string v8, "auto"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_147

    sget-object v7, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_145

    goto :goto_147

    :cond_145
    move v7, v9

    goto :goto_148

    :cond_147
    :goto_147
    move v7, v4

    .line 209
    :goto_148
    const-string v8, "\u2699\ufe0f  \u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u064a\u062e\u062a\u0627\u0631 \u0627\u0644\u0623\u0633\u0631\u0639 (fallback chain)"

    invoke-direct {v0, v1, v8, v7, v4}, Lcom/mastermod/survey/ProvidersActivity;->modelRow(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    sget-object v7, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v8, v7

    move v10, v9

    :goto_155
    if-ge v10, v8, :cond_1b0

    aget-object v11, v7, v10

    .line 212
    sget-object v12, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    invoke-direct {v0, v1, v11, v12, v4}, Lcom/mastermod/survey/ProvidersActivity;->modelRow(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    add-int/lit8 v10, v10, 0x1

    goto :goto_155

    .line 215
    :cond_169
    iget-object v4, v1, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    invoke-direct {v0, v4}, Lcom/mastermod/survey/ProvidersActivity;->parseModels(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 216
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_192

    .line 217
    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0646\u0645\u0627\u0630\u062c \u0628\u0639\u062f \u2014 \u0627\u0636\u063a\u0637 \u00ab\u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c\u00bb \u0623\u0648 \u0639\u062f\u0651\u0644 \u0627\u0644\u0645\u0646\u0635\u0629"

    invoke-direct {v0, v4, v12, v5, v9}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 219
    invoke-direct {v0, v11}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v11}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v11

    invoke-virtual {v4, v7, v8, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 220
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    goto :goto_1b0

    .line 222
    :cond_192
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_196
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1b0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 223
    iget-object v8, v1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    invoke-direct {v0, v1, v7, v8, v9}, Lcom/mastermod/survey/ProvidersActivity;->modelRow(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    goto :goto_196

    .line 228
    :cond_1b0
    :goto_1b0
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 231
    invoke-direct {v0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 232
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    :cond_1c0
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 238
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 241
    invoke-direct {v0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 243
    iget-boolean v6, v1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-nez v6, :cond_274

    .line 244
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 245
    const-string v7, "\ud83d\udd04 \u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 246
    const v7, -0xf15a17

    invoke-direct {v0, v6, v7}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 247
    new-instance v8, Lcom/mastermod/survey/ProvidersActivity$3;

    invoke-direct {v8, v0, v1}, Lcom/mastermod/survey/ProvidersActivity$3;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v8, v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 255
    const/high16 v10, 0x40a00000    # 5.0f

    invoke-direct {v0, v10}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 256
    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 259
    const-string v8, "\ud83e\uddea \u0627\u062e\u062a\u0628\u0627\u0631"

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 260
    invoke-direct {v0, v6, v7}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 261
    new-instance v7, Lcom/mastermod/survey/ProvidersActivity$4;

    invoke-direct {v7, v0, v1}, Lcom/mastermod/survey/ProvidersActivity$4;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v7, v9, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 269
    invoke-direct {v0, v10}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 270
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 273
    const-string v7, "\u270f\ufe0f \u062a\u0639\u062f\u064a\u0644"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 274
    invoke-direct {v0, v6, v5}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 275
    new-instance v5, Lcom/mastermod/survey/ProvidersActivity$5;

    invoke-direct {v5, v0, v1}, Lcom/mastermod/survey/ProvidersActivity$5;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {v6, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v5, v9, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 283
    invoke-direct {v0, v10}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 284
    invoke-virtual {v2, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 287
    const-string v6, "\ud83d\uddd1"

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 288
    const v6, -0x23d9da

    invoke-direct {v0, v5, v6}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 289
    new-instance v6, Lcom/mastermod/survey/ProvidersActivity$6;

    invoke-direct {v6, v0, v1}, Lcom/mastermod/survey/ProvidersActivity$6;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 306
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v1, v9, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    goto :goto_297

    .line 309
    :cond_274
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 310
    const-string v5, "\ud83d\udd11 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0645\u0641\u062a\u0627\u062d Gemini"

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 311
    const v5, -0xb8aa97

    invoke-direct {v0, v1, v5}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 312
    new-instance v5, Lcom/mastermod/survey/ProvidersActivity$7;

    invoke-direct {v5, v0}, Lcom/mastermod/survey/ProvidersActivity$7;-><init>(Lcom/mastermod/survey/ProvidersActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 322
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v5, v9, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    :goto_297
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    return-object v3
.end method

.method private doTest(Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 4

    .line 398
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064a \u0627\u0644\u0627\u062e\u062a\u0628\u0627\u0631\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 399
    new-instance v0, Lcom/mastermod/survey/ProvidersActivity$9;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$9;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-static {p1, v0}, Lcom/mastermod/survey/ProviderStore;->test(Lcom/mastermod/survey/ProviderStore$Provider;Lcom/mastermod/survey/ProviderStore$Callback;)V

    .line 417
    return-void
.end method

.method private dp(F)I
    .registers 4

    .line 36
    nop

    .line 37
    invoke-virtual {p0}, Lcom/mastermod/survey/ProvidersActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 36
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private fetchAndPick(Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 4

    .line 492
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064a \u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 493
    new-instance v0, Lcom/mastermod/survey/ProvidersActivity$11;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$11;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-static {p0, p1, v0}, Lcom/mastermod/survey/ProviderStore;->fetchModels(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;Lcom/mastermod/survey/ProviderStore$Callback;)V

    .line 529
    return-void
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 41
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 42
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 44
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    if-eqz p4, :cond_15

    .line 46
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 48
    :cond_15
    return-object v0
.end method

.method private modelRow(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;ZZ)Landroid/view/View;
    .registers 11

    .line 340
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 341
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 342
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 343
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 344
    if-eqz p3, :cond_2b

    const v2, -0xebcae1

    goto :goto_2c

    :cond_2b
    move v2, v1

    :goto_2c
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v2, v1, v3}, Lcom/mastermod/survey/ProvidersActivity;->bg(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    if-eqz p3, :cond_3b

    const v2, -0x791054

    goto :goto_3e

    :cond_3b
    const v2, -0x342a1f

    :goto_3e
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, p2, v3, v2, p3}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 347
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 349
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    if-eqz p3, :cond_60

    .line 352
    const p3, -0xe95cb6

    const/4 v1, 0x1

    const-string v2, "\u2714"

    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {p0, v2, v3, p3, v1}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 355
    :cond_60
    new-instance p3, Lcom/mastermod/survey/ProvidersActivity$8;

    invoke-direct {p3, p0, p4, p2, p1}, Lcom/mastermod/survey/ProvidersActivity$8;-><init>(Lcom/mastermod/survey/ProvidersActivity;ZLjava/lang/String;Lcom/mastermod/survey/ProviderStore$Provider;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 376
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 379
    const/high16 p2, 0x40000000    # 2.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 380
    return-object v0
.end method

.method private modelSummary(Lcom/mastermod/survey/ProviderStore$Provider;)Ljava/lang/String;
    .registers 3

    .line 331
    iget-boolean v0, p1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v0, :cond_7

    .line 332
    const-string p1, "Gemini"

    return-object p1

    .line 334
    :cond_7
    iget-object v0, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    if-eqz v0, :cond_16

    iget-object v0, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16

    iget-object p1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    goto :goto_18

    :cond_16
    const-string p1, "(\u0628\u062f\u0648\u0646 \u0646\u0645\u0648\u0630\u062c)"

    .line 335
    :goto_18
    return-object p1
.end method

.method private parseModels(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 384
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 386
    :try_start_5
    new-instance v1, Lorg/json/JSONArray;

    if-nez p1, :cond_b

    const-string p1, "[]"

    :cond_b
    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 387
    const/4 p1, 0x0

    :goto_f
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p1, v2, :cond_1f

    .line 388
    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_20

    .line 387
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    .line 391
    :cond_1f
    goto :goto_21

    .line 390
    :catchall_20
    move-exception p1

    .line 392
    :goto_21
    return-object v0
.end method

.method private refresh()V
    .registers 8

    .line 136
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 137
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->activeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object v2

    .line 139
    iget-object v3, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    iget-object v4, v2, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    .line 140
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

    goto :goto_41

    .line 141
    :cond_32
    const-string v5, "builtin"

    iget-object v2, v2, Lcom/mastermod/survey/ProviderStore$Provider;->format:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    const-string v2, "  \u2022  \u062a\u0644\u0642\u0627\u0626\u064a"

    goto :goto_41

    :cond_3f
    const-string v2, ""

    :goto_41
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u25cf  \u0627\u0644\u0646\u0634\u0637 \u0627\u0644\u0622\u0646: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 139
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 144
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_64
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mastermod/survey/ProviderStore$Provider;

    .line 145
    iget-object v3, v2, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 146
    iget-object v4, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v3}, Lcom/mastermod/survey/ProvidersActivity;->buildPlatform(Lcom/mastermod/survey/ProviderStore$Provider;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_7f
    .catchall {:try_start_0 .. :try_end_7f} :catchall_81

    .line 147
    goto :goto_64

    .line 150
    :cond_80
    goto :goto_a1

    .line 148
    :catchall_81
    move-exception v0

    .line 149
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062e\u0637\u0623: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 151
    :goto_a1
    return-void
.end method

.method private showEditor(Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 14

    .line 420
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 421
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 422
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

    .line 424
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 425
    const-string v1, "\u0627\u0633\u0645 \u0627\u0644\u0645\u0646\u0635\u0629 (\u0645\u062b\u0627\u0644: OpenRouter)"

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 426
    const/4 v1, -0x1

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 427
    const v2, -0x9b8b75

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 428
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    new-instance v9, Landroid/widget/EditText;

    invoke-direct {v9, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 431
    const-string v3, "\u0627\u0644\u0631\u0627\u0628\u0637 (Base URL) \u2014 \u0645\u062b\u0627\u0644: https://openrouter.ai/api/v1"

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 432
    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 433
    invoke-virtual {v9, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 434
    const/16 v3, 0x11

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 435
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 437
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 438
    const-string v3, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d (API Key)"

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 439
    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 440
    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 441
    const/16 v3, 0x81

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 442
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 444
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 445
    const-string v3, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c (\u0627\u062e\u062a\u064a\u0627\u0631\u064a \u2014 \u064a\u064f\u062c\u0644\u0628 \u062a\u0644\u0642\u0627\u0626\u064a\u064b\u0627)"

    invoke-virtual {v11, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 446
    invoke-virtual {v11, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 447
    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 448
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 450
    if-eqz p1, :cond_92

    .line 451
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 452
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 453
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 454
    iget-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v11, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 457
    :cond_92
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 458
    if-nez p1, :cond_9c

    const-string v2, "\uff0b \u0625\u0636\u0627\u0641\u0629 \u0645\u0646\u0635\u0629 \u062c\u062f\u064a\u062f\u0629"

    goto :goto_9e

    :cond_9c
    const-string v2, "\u270f\ufe0f \u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0645\u0646\u0635\u0629"

    :goto_9e
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 459
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mastermod/survey/ProvidersActivity$10;

    move-object v5, v1

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v5 .. v11}, Lcom/mastermod/survey/ProvidersActivity$10;-><init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 460
    const-string p1, "\u062d\u0641\u0638"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 487
    const-string v0, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 488
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 489
    return-void
.end method

.method private styleBtn(Landroid/widget/Button;I)V
    .registers 6

    .line 62
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 63
    const/high16 v0, 0x41380000    # 11.5f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 64
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 65
    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, p2, v0, v1}, Lcom/mastermod/survey/ProvidersActivity;->bg(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result p2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 67
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 11

    .line 71
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 72
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    const v1, -0xf4ede0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 75
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v3

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 79
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    const/high16 v2, 0x41a80000    # 21.0f

    const v5, -0xdd2c12

    const-string v6, "\ud83c\udf0d  Magic Translation"

    invoke-direct {p0, v6, v2, v5, v0}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 84
    const/16 v5, 0x11

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 85
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    const-string v2, "\u0627\u0644\u0645\u0646\u0635\u0627\u062a \u0648\u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646 \u2014 \u0627\u0636\u063a\u0637 \u0639\u0644\u0649 \u0627\u0644\u0645\u0646\u0635\u0629 \u0644\u0639\u0631\u0636 \u0646\u0645\u0627\u0630\u062c\u0647\u0627"

    const/high16 v6, 0x41480000    # 12.5f

    const v7, -0x6b5c48

    const/4 v8, 0x0

    invoke-direct {p0, v2, v6, v7, v8}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 87
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 88
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 92
    invoke-virtual {p1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    const v2, -0xe95cb6

    const-string v6, ""

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v6, v7, v2, v0}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    .line 95
    iget-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 96
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 99
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 100
    iget-object v6, p0, Lcom/mastermod/survey/ProvidersActivity;->activeLine:Landroid/widget/TextView;

    invoke-virtual {p1, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    .line 103
    iget-object v2, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 104
    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity;->listWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 107
    const-string v2, "\uff0b  \u0625\u0636\u0627\u0641\u0629 \u0645\u0646\u0635\u0629 \u062c\u062f\u064a\u062f\u0629"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 108
    const v2, -0x83c513

    invoke-direct {p0, v0, v2}, Lcom/mastermod/survey/ProvidersActivity;->styleBtn(Landroid/widget/Button;I)V

    .line 109
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 112
    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 113
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v2, Lcom/mastermod/survey/ProvidersActivity$1;

    invoke-direct {v2, p0}, Lcom/mastermod/survey/ProvidersActivity$1;-><init>(Lcom/mastermod/survey/ProvidersActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    const/high16 v0, 0x41280000    # 10.5f

    const v2, -0x9b8b75

    const-string v6, "\u0627\u0644\u0645\u0646\u0635\u0627\u062a \u0627\u0644\u0645\u062f\u0639\u0648\u0645\u0629: Google Gemini \u00b7 OpenRouter \u00b7 DeepSeek \u00b7 Groq \u00b7 OpenAI \u00b7 \u0623\u064a \u0648\u0627\u062c\u0647\u0629 \u0645\u062a\u0648\u0627\u0641\u0642\u0629"

    invoke-direct {p0, v6, v0, v2, v8}, Lcom/mastermod/survey/ProvidersActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 123
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 124
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 127
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProvidersActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 128
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    invoke-virtual {p0, v1}, Lcom/mastermod/survey/ProvidersActivity;->setContentView(Landroid/view/View;)V

    .line 131
    invoke-direct {p0}, Lcom/mastermod/survey/ProvidersActivity;->refresh()V

    .line 132
    return-void
.end method
