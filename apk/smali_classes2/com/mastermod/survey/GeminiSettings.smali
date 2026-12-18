.class public final Lcom/mastermod/survey/GeminiSettings;
.super Landroid/app/Activity;
.source "GeminiSettings.java"


# static fields
.field private static final GRAY:I = -0x9b8b75

.field private static final GREEN:I = -0xe95cb6

.field private static final RED:I = -0x23d9da

.field private static final REQ_CAPTURE:I = 0x1e21

.field private static final YELLOW:I = -0xa61f5


# instance fields
.field private activeSummary:Landroid/widget/TextView;

.field private keyInput:Landroid/widget/EditText;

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

.method static bridge synthetic -$$Nest$mstartLens(Lcom/mastermod/survey/GeminiSettings;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->startLens()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private buildUi()V
    .registers 18

    .line 77
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    const v3, -0xf4ede0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 80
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

    .line 82
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 84
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    const/high16 v5, 0x41b00000    # 22.0f

    const v8, -0xdd2c12

    const-string v9, "\ud83c\udf0d  Magic Translation"

    invoke-direct {v0, v9, v5, v8, v2}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 89
    const/16 v8, 0x11

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 90
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    const-string v5, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    const/high16 v9, 0x41500000    # 13.0f

    const v10, -0x6b5c48

    const/4 v11, 0x0

    invoke-direct {v0, v5, v9, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 92
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 93
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 95
    const/high16 v10, 0x41900000    # 18.0f

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 96
    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    const-string v5, "\u0645\u0641\u062a\u0627\u062d Gemini API"

    const/high16 v8, 0x41700000    # 15.0f

    const v12, -0x1d1710

    invoke-direct {v0, v5, v8, v12, v2}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    .line 101
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 102
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v5, v12}, Landroid/widget/EditText;->setTextColor(I)V

    .line 103
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    const v13, -0xb8aa97

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 104
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    const-string v13, "\u0627\u0644\u0635\u0642 \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0647\u0646\u0627 (AIza... \u0623\u0648 AQ....)"

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 105
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    const/16 v13, 0x91

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setInputType(I)V

    .line 106
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->currentKey()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v5, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setTextSize(F)V

    .line 108
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 109
    const v13, -0xe1d6c5

    invoke-virtual {v5, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 110
    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v5, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 111
    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v0, v14}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v15

    const v2, -0xccbeab

    invoke-virtual {v5, v15, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 112
    iget-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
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

    .line 114
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 116
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 117
    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 118
    iget-object v8, v0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v1, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    const/16 v8, 0x10

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v12

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v3

    invoke-virtual {v2, v8, v12, v15, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 125
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 126
    const v8, -0xeee3d2

    invoke-virtual {v3, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 127
    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v3, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 128
    invoke-direct {v0, v14}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    const v12, -0xdbcbb2

    invoke-virtual {v3, v8, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 129
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mastermod/survey/GeminiSettings;->statusDot:Landroid/view/View;

    .line 132
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v10

    invoke-direct {v3, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 133
    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {v0, v8}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v10

    iput v10, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 134
    const v10, -0x9b8b75

    invoke-direct {v0, v10}, Lcom/mastermod/survey/GeminiSettings;->setDot(I)V

    .line 135
    iget-object v12, v0, Lcom/mastermod/survey/GeminiSettings;->statusDot:Landroid/view/View;

    invoke-virtual {v2, v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    const-string v3, "\u26aa \u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0641\u062d\u0635 \u0628\u0639\u062f"

    const v12, -0x342a1f

    invoke-direct {v0, v3, v9, v12, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/mastermod/survey/GeminiSettings;->statusText:Landroid/widget/TextView;

    .line 138
    iget-object v3, v0, Lcom/mastermod/survey/GeminiSettings;->statusText:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 144
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 148
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 150
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 151
    const-string v5, "\ud83d\udd0c  \u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 152
    const v5, -0xf15a17

    invoke-direct {v0, v3, v5}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 153
    new-instance v9, Lcom/mastermod/survey/GeminiSettings$1;

    invoke-direct {v9, v0}, Lcom/mastermod/survey/GeminiSettings$1;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v3, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 161
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 162
    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 165
    const-string v9, "\ud83d\udcbe  \u062d\u0641\u0638"

    invoke-virtual {v3, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 166
    const v9, -0xe95cb6

    invoke-direct {v0, v3, v9}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 167
    new-instance v15, Lcom/mastermod/survey/GeminiSettings$2;

    invoke-direct {v15, v0}, Lcom/mastermod/survey/GeminiSettings$2;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v3, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v11, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 176
    invoke-direct {v0, v12}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    iput v8, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 177
    invoke-virtual {v2, v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 181
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {v0, v8}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v15

    iput v15, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 182
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    const-string v2, "\u0627\u0644\u0645\u0646\u0635\u0629 \u0648\u0627\u0644\u0646\u0645\u0648\u0630\u062c"

    const/4 v3, 0x1

    const/high16 v8, 0x41700000    # 15.0f

    const v15, -0x1d1710

    invoke-direct {v0, v2, v8, v15, v3}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    const-string v2, ""

    invoke-direct {v0, v2, v13, v9, v3}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->activeSummary:Landroid/widget/TextView;

    .line 187
    iget-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->activeSummary:Landroid/widget/TextView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    invoke-direct {v0, v12}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v9

    invoke-direct {v0, v3}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v13

    invoke-virtual {v2, v8, v9, v3, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 188
    iget-object v2, v0, Lcom/mastermod/survey/GeminiSettings;->activeSummary:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 189
    const-string v2, "\u0627\u0644\u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0645\u0648\u062d\u0651\u062f: \u0643\u0644 \u0645\u0646\u0635\u0629 \u062a\u0639\u0631\u0636 \u0646\u0645\u0627\u0630\u062c\u0647\u0627 \u0639\u0646\u062f \u0627\u0644\u0636\u063a\u0637 \u0639\u0644\u064a\u0647\u0627"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {v0, v2, v3, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 190
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 192
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 193
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 196
    const-string v8, "\ud83c\udf10  \u0627\u0644\u0645\u0646\u0635\u0627\u062a \u0648\u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646 \u2014 \u0627\u0636\u063a\u0637 \u0644\u0644\u0627\u062e\u062a\u064a\u0627\u0631"

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 197
    const v8, -0x83c513

    invoke-direct {v0, v2, v8}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 198
    new-instance v8, Lcom/mastermod/survey/GeminiSettings$3;

    invoke-direct {v8, v0}, Lcom/mastermod/survey/GeminiSettings$3;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 210
    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 211
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    const-string v2, "\u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629"

    const/4 v8, 0x1

    const/high16 v9, 0x41700000    # 15.0f

    const v13, -0x1d1710

    invoke-direct {v0, v2, v9, v13, v8}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    const-string v2, "\u0639\u062f\u0633\u0629 \u0635\u063a\u064a\u0631\u0629 \u062a\u0645\u0631\u0651\u0631\u0647\u0627 \u0641\u0648\u0642 \u0627\u0644\u0646\u0635 \u0627\u0644\u0645\u0631\u0627\u062f \u062a\u0631\u062c\u0645\u062a\u0647 \u0641\u0642\u0637 \u2014 \u0648\u062a\u0638\u0647\u0631 \u0623\u064a\u0636\u064b\u0627 \u0643\u062e\u064a\u0627\u0631 \u2702\ufe0f \u062f\u0627\u062e\u0644 \u0634\u0631\u064a\u0637 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    invoke-direct {v0, v2, v3, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 216
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 218
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 219
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 221
    const-string v8, "\u2702\ufe0f  \u0641\u062a\u062d \u0627\u0644\u0639\u062f\u0633\u0629 \u0627\u0644\u0622\u0646"

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 222
    const v8, -0xdd3aa2

    invoke-direct {v0, v2, v8}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 223
    new-instance v8, Lcom/mastermod/survey/GeminiSettings$4;

    invoke-direct {v8, v0}, Lcom/mastermod/survey/GeminiSettings$4;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 231
    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 232
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    const-string v2, "\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0635\u0648\u0631 \u0648\u0627\u0644\u0648\u062b\u0627\u0626\u0642 \u0648\u0627\u0644\u0646\u0635\u0648\u0635"

    const/4 v8, 0x1

    const/high16 v9, 0x41700000    # 15.0f

    const v13, -0x1d1710

    invoke-direct {v0, v2, v9, v13, v8}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    const-string v2, "\u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u0631\u0629 \u0645\u0646 \u0627\u0644\u062c\u0647\u0627\u0632\u060c \u0623\u0648 \u0648\u062b\u064a\u0642\u0629 PDF / DOCX / TXT\u060c \u0623\u0648 \u0646\u0635 \u0645\u0643\u062a\u0648\u0628 \u2014 \u0643\u0644 \u0623\u062f\u0627\u0629 \u062a\u0639\u0645\u0644 \u0648\u062d\u062f\u0647\u0627"

    invoke-direct {v0, v2, v3, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 237
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 239
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 240
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 242
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 243
    const-string v8, "\ud83d\uddbc\ufe0f \u0635\u0648\u0631\u0629"

    const-string v9, "image"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "\ud83d\udcc4 \u0648\u062b\u064a\u0642\u0629"

    const-string v13, "doc"

    filled-new-array {v9, v13}, [Ljava/lang/String;

    move-result-object v9

    const-string v13, "\u270d\ufe0f \u0646\u0635"

    const-string v15, "text"

    filled-new-array {v13, v15}, [Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x3

    new-array v15, v15, [[Ljava/lang/String;

    aput-object v8, v15, v11

    const/4 v8, 0x1

    aput-object v9, v15, v8

    const/4 v8, 0x2

    aput-object v13, v15, v8

    .line 244
    const v8, -0x83c513

    const v9, -0xa61f5

    filled-new-array {v5, v8, v9}, [I

    move-result-object v5

    .line 245
    move v8, v11

    :goto_30f
    const/4 v9, 0x3

    if-ge v8, v9, :cond_345

    .line 246
    aget-object v9, v15, v8

    const/4 v13, 0x1

    aget-object v9, v9, v13

    .line 247
    new-instance v13, Landroid/widget/Button;

    invoke-direct {v13, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 248
    aget-object v16, v15, v8

    aget-object v3, v16, v11

    invoke-virtual {v13, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 249
    aget v3, v5, v8

    invoke-direct {v0, v13, v3}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 250
    new-instance v3, Lcom/mastermod/survey/GeminiSettings$5;

    invoke-direct {v3, v0, v9}, Lcom/mastermod/survey/GeminiSettings$5;-><init>(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 263
    if-lez v8, :cond_33d

    .line 264
    invoke-direct {v0, v12}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v9

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 266
    :cond_33d
    invoke-virtual {v2, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    add-int/lit8 v8, v8, 0x1

    const/high16 v3, 0x41300000    # 11.0f

    goto :goto_30f

    .line 268
    :cond_345
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 270
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 271
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    const-string v2, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0627\u0644\u0630\u0643\u064a\u0629"

    const/4 v3, 0x1

    const/high16 v5, 0x41700000    # 15.0f

    const v8, -0x1d1710

    invoke-direct {v0, v2, v5, v8, v3}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    const-string v2, "\u0646\u0627\u0641\u0630\u0629 \u062f\u0631\u062f\u0634\u0629 \u0643\u0627\u0645\u0644\u0629 \u0645\u0639 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0645\u0641\u0639\u0651\u0644 \u2014 \u0623\u0633\u0626\u0644\u0629 \u0639\u0627\u0645\u0629 \u0648\u062a\u0631\u062c\u0645\u0627\u062a \u0645\u0633\u062a\u0642\u0644\u0629"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {v0, v2, v3, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 276
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 278
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 279
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 281
    const-string v3, "\ud83d\udcac  \u0641\u062a\u062d \u0645\u062d\u0627\u062f\u062b\u0629 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 282
    const v3, -0xc47d0a

    invoke-direct {v0, v2, v3}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 283
    new-instance v3, Lcom/mastermod/survey/GeminiSettings$6;

    invoke-direct {v3, v0}, Lcom/mastermod/survey/GeminiSettings$6;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 292
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 294
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 295
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 298
    const-string v3, "\ud83c\udf99\ufe0f  \u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u062a\u064a\u0629 \u0628\u064a\u0646 \u0637\u0631\u0641\u064a\u0646"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 299
    const v3, -0x13b767

    invoke-direct {v0, v2, v3}, Lcom/mastermod/survey/GeminiSettings;->styleButton(Landroid/widget/Button;I)V

    .line 300
    new-instance v3, Lcom/mastermod/survey/GeminiSettings$7;

    invoke-direct {v3, v0}, Lcom/mastermod/survey/GeminiSettings$7;-><init>(Lcom/mastermod/survey/GeminiSettings;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 309
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 311
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v5}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 312
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    const-string v2, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0648\u0627\u0644\u0627\u062e\u062a\u064a\u0627\u0631 \u064a\u064f\u062d\u0641\u0638\u0627\u0646 \u062f\u0627\u062e\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0641\u0642\u0637.\n\u0644\u0644\u0623\u0648\u0627\u0645\u0631 \u062f\u0627\u062e\u0644 \u0627\u0644\u0634\u0627\u062a: /\u0646\u0645\u0627\u0630\u062c \u2014 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u2014 /\u062a\u0644\u0642\u0627\u0626\u064a\nMagic Translation \u2014 \u0627\u0644\u0625\u0635\u062f\u0627\u0631 8.0"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {v0, v2, v3, v10, v11}, Lcom/mastermod/survey/GeminiSettings;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 318
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    invoke-virtual {v0, v4}, Lcom/mastermod/survey/GeminiSettings;->setContentView(Landroid/view/View;)V

    .line 321
    invoke-direct/range {p0 .. p0}, Lcom/mastermod/survey/GeminiSettings;->refreshActive()V

    .line 322
    return-void
.end method

.method private chosenModel()Ljava/lang/String;
    .registers 3

    .line 399
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 400
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    :cond_a
    const-string v0, "auto"

    :cond_c
    return-object v0
.end method

.method private dp(F)I
    .registers 4

    .line 61
    nop

    .line 62
    invoke-virtual {p0}, Lcom/mastermod/survey/GeminiSettings;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 61
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 66
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 67
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 69
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    if-eqz p4, :cond_15

    .line 71
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 73
    :cond_15
    return-object v0
.end method

.method private makeRadio(Ljava/lang/String;)Landroid/widget/RadioButton;
    .registers 6

    .line 372
    new-instance v0, Landroid/widget/RadioButton;

    invoke-direct {v0, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 373
    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 374
    const p1, -0x1d1710

    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 375
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 376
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

    .line 377
    return-object v0
.end method

.method private openLens()V
    .registers 5

    .line 340
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->show(Landroid/content/Context;)V

    .line 341
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/GeminiSettings;->moveTaskToBack(Z)Z
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_8

    .line 344
    goto :goto_27

    .line 342
    :catchall_8
    move-exception v1

    .line 343
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0627\u0644\u0639\u062f\u0633\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 345
    :goto_27
    return-void
.end method

.method private pingModel(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .line 515
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 516
    const-string v1, "text"

    const-string v2, "\u0645\u0631\u062d\u0628\u0627"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 517
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 518
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 519
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 520
    const-string v2, "role"

    const-string v3, "user"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 521
    const-string v2, "parts"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 522
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 523
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 524
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 525
    const-string v2, "contents"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 527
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

    .line 528
    invoke-virtual {v1, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    sget-object p2, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 530
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    invoke-virtual {p2, v0, v1}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 531
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 532
    sget-object p2, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_7b
    .catchall {:try_start_0 .. :try_end_7b} :catchall_88

    .line 534
    :try_start_7b
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p2
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_83

    .line 536
    :try_start_7f
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 534
    return p2

    .line 536
    :catchall_83
    move-exception p2

    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 537
    throw p2
    :try_end_88
    .catchall {:try_start_7f .. :try_end_88} :catchall_88

    .line 538
    :catchall_88
    move-exception p1

    .line 539
    const/4 p1, 0x0

    return p1
.end method

.method private pingModelsList(Ljava/lang/String;)I
    .registers 5

    .line 498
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

    .line 499
    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 500
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object p1

    .line 501
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 502
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_3b

    .line 504
    :try_start_2e
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v0
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_36

    .line 506
    :try_start_32
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 504
    return v0

    .line 506
    :catchall_36
    move-exception v0

    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 507
    throw v0
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3b

    .line 508
    :catchall_3b
    move-exception p1

    .line 509
    const/4 p1, 0x0

    return p1
.end method

.method private refreshActive()V
    .registers 6

    .line 410
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object v0

    .line 411
    iget-object v1, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    if-eqz v1, :cond_13

    iget-object v1, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_13

    iget-object v1, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    goto :goto_26

    .line 412
    :cond_13
    const-string v1, "auto"

    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->chosenModel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "\u062a\u0644\u0642\u0627\u0626\u064a"

    goto :goto_26

    :cond_22
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->chosenModel()Ljava/lang/String;

    move-result-object v1

    .line 413
    :goto_26
    iget-object v2, p0, Lcom/mastermod/survey/GeminiSettings;->activeSummary:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u25cf  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  \u2022  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_4a
    .catchall {:try_start_0 .. :try_end_4a} :catchall_4b

    .line 415
    goto :goto_4c

    .line 414
    :catchall_4b
    move-exception v0

    .line 416
    :goto_4c
    return-void
.end method

.method private runTest()V
    .registers 6

    .line 430
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 431
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->chosenModel()Ljava/lang/String;

    move-result-object v1

    .line 432
    const-string v2, "\ud83d\udfe1  \u062c\u0627\u0631\u064d \u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 ..."

    const v3, -0x21976

    const v4, -0xa61f5

    invoke-direct {p0, v4, v2, v3}, Lcom/mastermod/survey/GeminiSettings;->setStatus(ILjava/lang/String;I)V

    .line 433
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mastermod/survey/GeminiSettings$9;

    invoke-direct {v3, p0, v0, v1}, Lcom/mastermod/survey/GeminiSettings$9;-><init>(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 493
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 494
    return-void
.end method

.method private saveNow()V
    .registers 2

    .line 404
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 405
    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->applyKey(Ljava/lang/String;)V

    .line 406
    return-void
.end method

.method private setDot(I)V
    .registers 4

    .line 381
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 382
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 383
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 384
    iget-object p1, p0, Lcom/mastermod/survey/GeminiSettings;->statusDot:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 385
    return-void
.end method

.method private setStatus(ILjava/lang/String;I)V
    .registers 5

    .line 388
    new-instance v0, Lcom/mastermod/survey/GeminiSettings$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/mastermod/survey/GeminiSettings$8;-><init>(Lcom/mastermod/survey/GeminiSettings;ILjava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/GeminiSettings;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 396
    return-void
.end method

.method private startLens()V
    .registers 3

    .line 327
    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-static {}, Lcom/mastermod/survey/CaptureService;->isActive()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_26

    .line 332
    :cond_d
    :try_start_d
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mastermod/survey/CapturePermissionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0x1e21

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/GeminiSettings;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_1a

    .line 335
    goto :goto_25

    .line 333
    :catchall_1a
    move-exception v0

    .line 334
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u0637\u0644\u0628 \u0625\u0630\u0646 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 336
    :goto_25
    return-void

    .line 328
    :cond_26
    :goto_26
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->openLens()V

    .line 329
    return-void
.end method

.method private styleButton(Landroid/widget/Button;I)V
    .registers 6

    .line 361
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 362
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 363
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 364
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 365
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 366
    const/high16 p2, 0x41400000    # 12.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiSettings;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 367
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 368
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

    .line 369
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    .line 349
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 350
    const/16 p3, 0x1e21

    if-ne p1, p3, :cond_18

    .line 351
    const/4 p1, -0x1

    if-ne p2, p1, :cond_e

    .line 352
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->openLens()V

    goto :goto_18

    .line 354
    :cond_e
    const-string p1, "\u064a\u0644\u0632\u0645 \u0627\u0644\u0633\u0645\u0627\u062d \u0628\u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629 \u0644\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 355
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 358
    :cond_18
    :goto_18
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 51
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    :try_start_3
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->buildUi()V

    .line 54
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->runTest()V
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    .line 57
    goto :goto_2a

    .line 55
    :catchall_a
    move-exception p1

    .line 56
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623 \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 58
    :goto_2a
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 420
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 422
    :try_start_3
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiSettings;->refreshActive()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 424
    goto :goto_8

    .line 423
    :catchall_7
    move-exception v0

    .line 425
    :goto_8
    return-void
.end method
