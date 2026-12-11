.class public final Lcom/mastermod/survey/GeminiSettings;
.super Landroid/app/Activity;
.source "GeminiSettings.java"


# static fields
.field private static final GRAY:I = -0x9b8b75

.field private static final GREEN:I = -0xe95cb6

.field private static final RED:I = -0x23d9da

.field private static final YELLOW:I = -0xa61f5


# instance fields
.field private keyInput:Landroid/widget/EditText;

.field private modelGroup:Landroid/widget/RadioGroup;

.field private statusDot:Landroid/view/View;

.field private statusText:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetstatusText(Lcom/mastermod/survey/GeminiSettings;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/GeminiSettings;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpingModel(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/GeminiSettings;->pingModel(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpingModelsList(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiSettings;->pingModelsList(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrunTest(Lcom/mastermod/survey/GeminiSettings;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->runTest()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveNow(Lcom/mastermod/survey/GeminiSettings;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->saveNow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDot(Lcom/mastermod/survey/GeminiSettings;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiSettings;->setDot(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatus(Lcom/mastermod/survey/GeminiSettings;ILjava/lang/String;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mastermod/survey/GeminiSettings;->setStatus(ILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private buildUi()V
    .registers 17

    .line 76
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 77
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 78
    const v3, -0xf4ede0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 79
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 82
    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 83
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    const/high16 v5, 0x41b00000    # 22.0f

    const v8, -0xdd2c12

    const-string v9, "\ud83c\udf0d  Magic Translation"

    invoke-direct {v0, v9, v5, v8, v2}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 88
    const/16 v8, 0x11

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 89
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    const-string v5, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    const/high16 v9, 0x41500000    # 13.0f

    const v10, -0x6b5c48

    const/4 v11, 0x0

    invoke-direct {v0, v5, v9, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 91
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 92
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 94
    const/high16 v10, 0x41900000    # 18.0f

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 95
    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    const-string v5, "\u0645\u0641\u062a\u0627\u062d Gemini API"

    const/high16 v8, 0x41700000    # 15.0f

    const v12, -0x1d1710

    invoke-direct {v0, v5, v8, v12, v2}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    .line 100
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 101
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v5, v12}, Landroid/widget/EditText;->setTextColor(I)V

    .line 102
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    const v13, -0xb8aa97

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 103
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    const-string v13, "\u0627\u0644\u0635\u0642 \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0647\u0646\u0627 (AIza... \u0623\u0648 AQ....)"

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    const/16 v13, 0x91

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setInputType(I)V

    .line 105
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->currentKey()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setTextSize(F)V

    .line 107
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 108
    const v13, -0xe1d6c5

    invoke-virtual {v5, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 109
    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v5, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 110
    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v0, v14}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v15

    const v2, -0xccbeab

    invoke-virtual {v5, v15, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 111
    iget-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 112
    iget-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v3

    invoke-virtual {v2, v15, v8, v12, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 113
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 115
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 116
    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 117
    iget-object v8, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v1, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 122
    const/16 v8, 0x10

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 123
    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v13

    invoke-virtual {v2, v8, v12, v15, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 124
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 125
    const v12, -0xeee3d2

    invoke-virtual {v8, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 126
    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v8, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 127
    invoke-direct {v0, v14}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    const v13, -0xdbcbb2

    invoke-virtual {v8, v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 128
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 130
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/mastermod/survey/GeminiSettings;->statusDot:Landroid/view/View;

    .line 131
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v10

    invoke-direct {v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 132
    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 133
    const v10, -0x9b8b75

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->setDot(I)V

    .line 134
    iget-object v12, v0, Lcom/mastermod/survey/GeminiSettings;->statusDot:Landroid/view/View;

    invoke-virtual {v2, v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    const-string v8, "\u26aa \u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0641\u062d\u0635 \u0628\u0639\u062f"

    const v12, -0x342a1f

    invoke-direct {v0, v8, v9, v12, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/mastermod/survey/GeminiSettings;->statusText:Landroid/widget/TextView;

    .line 137
    iget-object v8, v0, Lcom/mastermod/survey/GeminiSettings;->statusText:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 142
    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v5

    iput v5, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 143
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 147
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 150
    const-string v8, "\ud83d\udd0c  \u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 151
    const v8, -0xf15a17

    invoke-direct {v0, v5, v8}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 152
    new-instance v8, Lcom/mastermod/survey/GeminiSettings$1;

    invoke-direct {v8, v0}, Lcom/mastermod/survey/GeminiSettings$1;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 160
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 161
    invoke-virtual {v2, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 164
    const-string v8, "\ud83d\udcbe  \u062d\u0641\u0638"

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 165
    const v8, -0xe95cb6

    invoke-direct {v0, v5, v8}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 166
    new-instance v8, Lcom/mastermod/survey/GeminiSettings$2;

    invoke-direct {v8, v0}, Lcom/mastermod/survey/GeminiSettings$2;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 175
    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 176
    invoke-virtual {v2, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 180
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {v0, v8}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 181
    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    const-string v2, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c"

    const/4 v5, 0x1

    const/high16 v8, 0x41700000    # 15.0f

    const v9, -0x1d1710

    invoke-direct {v0, v2, v8, v9, v5}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    const-string v2, "\u0627\u062e\u062a\u064a\u0627\u0631 \u064a\u062f\u0648\u064a \u0623\u0648 \u0648\u0636\u0639 \u062a\u0644\u0642\u0627\u0626\u064a (fallback chain)"

    const/high16 v5, 0x41300000    # 11.0f

    invoke-direct {v0, v2, v5, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 186
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 188
    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 189
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    new-instance v2, Landroid/widget/RadioGroup;

    invoke-direct {v2, v0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->modelGroup:Landroid/widget/RadioGroup;

    .line 192
    iget-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->modelGroup:Landroid/widget/RadioGroup;

    const/4 v8, 0x1

    invoke-virtual {v2, v8}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 194
    sget-object v2, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 195
    const-string v8, "\u2699\ufe0f  \u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u064a\u062e\u062a\u0627\u0631 \u0627\u0644\u0623\u0633\u0631\u0639 \u0648\u064a\u0642\u0648\u0645 \u0628\u0627\u0644\u062a\u0628\u062f\u064a\u0644 \u0639\u0646\u062f \u0627\u0644\u062e\u0637\u0623 (\u0645\u0648\u0635\u0649 \u0628\u0647)"

    invoke-direct {v0, v8}, Lcom/mastermod/survey/GeminiSettings;->makeRadio(Ljava/lang/String;)Landroid/widget/RadioButton;

    move-result-object v8

    .line 196
    const-string v9, "auto"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_23f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_23d

    goto :goto_23f

    :cond_23d
    move v9, v11

    goto :goto_240

    :cond_23f
    :goto_23f
    const/4 v9, 0x1

    :goto_240
    invoke-virtual {v8, v9}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 197
    iget-object v9, v0, Lcom/mastermod/survey/GeminiSettings;->modelGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v9, v8}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 199
    move v8, v11

    :goto_249
    sget-object v9, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v9, v9

    if-ge v8, v9, :cond_265

    .line 200
    sget-object v9, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v9, v9, v8

    .line 201
    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->makeRadio(Ljava/lang/String;)Landroid/widget/RadioButton;

    move-result-object v12

    .line 202
    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v12, v9}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 203
    iget-object v9, v0, Lcom/mastermod/survey/GeminiSettings;->modelGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v9, v12}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 199
    add-int/lit8 v8, v8, 0x1

    goto :goto_249

    .line 206
    :cond_265
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 208
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {v0, v8}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v9

    iput v9, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 209
    iget-object v8, v0, Lcom/mastermod/survey/GeminiSettings;->modelGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v1, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    const-string v2, "\u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629"

    const/4 v8, 0x1

    const/high16 v9, 0x41700000    # 15.0f

    const v12, -0x1d1710

    invoke-direct {v0, v2, v9, v12, v8}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    const-string v2, "\u0639\u062f\u0633\u0629 \u0635\u063a\u064a\u0631\u0629 \u062a\u0645\u0631\u0651\u0631\u0647\u0627 \u0641\u0648\u0642 \u0627\u0644\u0646\u0635 \u0627\u0644\u0645\u0631\u0627\u062f \u062a\u0631\u062c\u0645\u062a\u0647 \u0641\u0642\u0637 \u2014 \u0648\u062a\u0638\u0647\u0631 \u0623\u064a\u0636\u064b\u0627 \u0643\u062e\u064a\u0627\u0631 \u2702\ufe0f \u062f\u0627\u062e\u0644 \u0634\u0631\u064a\u0637 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    invoke-direct {v0, v2, v5, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 214
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 216
    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v3

    iput v3, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 217
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 219
    const-string v3, "\u2702\ufe0f  \u0641\u062a\u062d \u0627\u0644\u0639\u062f\u0633\u0629 \u0627\u0644\u0622\u0646"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 220
    const v3, -0xdd3aa2

    invoke-direct {v0, v2, v3}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 221
    new-instance v3, Lcom/mastermod/survey/GeminiSettings$3;

    invoke-direct {v3, v0}, Lcom/mastermod/survey/GeminiSettings$3;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 229
    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v0, v6}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 230
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    const-string v2, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0648\u0627\u0644\u0627\u062e\u062a\u064a\u0627\u0631 \u064a\u064f\u062d\u0641\u0638\u0627\u0646 \u062f\u0627\u062e\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0641\u0642\u0637.\n\u0644\u0644\u0623\u0648\u0627\u0645\u0631 \u062f\u0627\u062e\u0644 \u0627\u0644\u0634\u0627\u062a: /\u0646\u0645\u0627\u0630\u062c \u2014 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u2014 /\u062a\u0644\u0642\u0627\u0626\u064a"

    invoke-direct {v0, v2, v5, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 235
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    invoke-virtual {v0, v4}, Lcom/mastermod/survey/GeminiSettings;->setContentView(Landroid/view/View;)V

    .line 238
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/SettingsLauncher;->injectProvidersButton(Landroid/app/Activity;)V

    .line 239
    return-void
.end method

.method private chosenModel()Ljava/lang/String;
    .registers 4

    .line 280
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings;->modelGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v0

    .line 281
    const-string v1, "auto"

    if-gtz v0, :cond_b

    .line 282
    return-object v1

    .line 284
    :cond_b
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/GeminiSettings;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    .line 285
    invoke-virtual {v0}, Landroid/widget/RadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 286
    if-nez v0, :cond_19

    move-object v0, v1

    goto :goto_21

    :cond_19
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 287
    :goto_21
    const-string v2, "\u2699\ufe0f"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_30

    goto :goto_31

    :cond_30
    move-object v1, v0

    :cond_31
    :goto_31
    return-object v1
.end method

.method private dp(F)I
    .registers 4

    .line 60
    nop

    .line 61
    invoke-virtual {p0}, Lcom/mastermod/survey/GeminiSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 60
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 65
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 66
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 68
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    if-eqz p4, :cond_15

    .line 70
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 72
    :cond_15
    return-object v0
.end method

.method private makeRadio(Ljava/lang/String;)Landroid/widget/RadioButton;
    .registers 6

    .line 253
    new-instance v0, Landroid/widget/RadioButton;

    invoke-direct {v0, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 255
    const p1, -0x1d1710

    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 256
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 257
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/RadioButton;->setPadding(IIII)V

    .line 258
    return-object v0
.end method

.method private pingModel(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .line 384
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 385
    const-string v1, "text"

    const-string v2, "\u0645\u0631\u062d\u0628\u0627"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 386
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 387
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 388
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 389
    const-string v2, "role"

    const-string v3, "user"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 390
    const-string v2, "parts"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 391
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 392
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 393
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 394
    const-string v2, "contents"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 396
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://generativelanguage.googleapis.com/v1beta/models/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ":generateContent?key="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 397
    invoke-virtual {v1, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    sget-object p2, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 399
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    invoke-virtual {p2, v0, v1}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 400
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 401
    sget-object p2, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_7b
    .catchall {:try_start_0 .. :try_end_7b} :catchall_88

    .line 403
    :try_start_7b
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p2
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_83

    .line 405
    :try_start_7f
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 403
    return p2

    .line 405
    :catchall_83
    move-exception p2

    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 406
    throw p2
    :try_end_88
    .catchall {:try_start_7f .. :try_end_88} :catchall_88

    .line 407
    :catchall_88
    move-exception p1

    .line 408
    const/4 p1, 0x0

    return p1
.end method

.method private pingModelsList(Ljava/lang/String;)I
    .registers 5

    .line 367
    :try_start_0
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://generativelanguage.googleapis.com/v1beta/models?pageSize=1&key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 368
    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 369
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object p1

    .line 370
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 371
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_3b

    .line 373
    :try_start_2e
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v0
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_36

    .line 375
    :try_start_32
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 373
    return v0

    .line 375
    :catchall_36
    move-exception v0

    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 376
    throw v0
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3b

    .line 377
    :catchall_3b
    move-exception p1

    .line 378
    const/4 p1, 0x0

    return p1
.end method

.method private runTest()V
    .registers 6

    .line 299
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 300
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->chosenModel()Ljava/lang/String;

    move-result-object v1

    .line 301
    const-string v2, "\ud83d\udfe1  \u062c\u0627\u0631\u064d \u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 ..."

    const v3, -0x21976

    const v4, -0xa61f5

    invoke-direct {p0, v4, v2, v3}, Lcom/mastermod/survey/GeminiSettings;->setStatus(ILjava/lang/String;I)V

    .line 302
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mastermod/survey/GeminiSettings$5;

    invoke-direct {v3, p0, v0, v1}, Lcom/mastermod/survey/GeminiSettings$5;-><init>(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 362
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 363
    return-void
.end method

.method private saveNow()V
    .registers 2

    .line 291
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 292
    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->applyKey(Ljava/lang/String;)V

    .line 293
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->chosenModel()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 294
    return-void
.end method

.method private setDot(I)V
    .registers 4

    .line 262
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 263
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 264
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 265
    iget-object p1, p0, Lcom/mastermod/survey/GeminiSettings;->statusDot:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 266
    return-void
.end method

.method private setStatus(ILjava/lang/String;I)V
    .registers 5

    .line 269
    new-instance v0, Lcom/mastermod/survey/GeminiSettings$4;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/mastermod/survey/GeminiSettings$4;-><init>(Lcom/mastermod/survey/GeminiSettings;ILjava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/GeminiSettings;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 277
    return-void
.end method

.method private styleButton(Landroid/widget/Button;I)V
    .registers 6

    .line 242
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 243
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 244
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 245
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 246
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 247
    const/high16 p2, 0x41400000    # 12.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 248
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 249
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result p2

    invoke-virtual {p1, v1, v2, v0, p2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 250
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    :try_start_3
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->buildUi()V

    .line 53
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->runTest()V
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    .line 56
    goto :goto_26

    .line 54
    :catchall_a
    move-exception p1

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623 \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 57
    :goto_26
    return-void
.end method
