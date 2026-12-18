.class public final Lcom/mastermod/survey/LoginGateActivity;
.super Landroid/app/Activity;
.source "LoginGateActivity.java"


# static fields
.field private static final REQ_PICK_ACCOUNT:I = 0x1e1f

.field private static final SECRET:Ljava/lang/String; = "maen@maen@1741965"


# instance fields
.field private emailInput:Landroid/widget/EditText;

.field private passInput:Landroid/widget/EditText;

.field private pinInput:Landroid/widget/EditText;


# direct methods
.method static bridge synthetic -$$Nest$mdoEmailLogin(Lcom/mastermod/survey/LoginGateActivity;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginGateActivity;->doEmailLogin(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishLogin(Lcom/mastermod/survey/LoginGateActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/LoginGateActivity;->finishLogin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickGoogle(Lcom/mastermod/survey/LoginGateActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/LoginGateActivity;->pickGoogle()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private ViewGroup1()I
    .registers 2

    .line 72
    const/4 v0, -0x1

    return v0
.end method

.method private buildUi()V
    .registers 14

    .line 97
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 98
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 99
    const v2, -0xf4ede0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 100
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 102
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 104
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    const-string v4, "\ud83c\udf0d  Magic Translation"

    const v7, -0xdd2c12

    invoke-direct {p0, v4, v2, v7, v1}, Lcom/mastermod/survey/LoginGateActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 109
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 110
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    const-string v1, "\u0627\u0644\u062f\u062e\u0648\u0644 \u0648\u0627\u0644\u0627\u0634\u062a\u0631\u0627\u0643"

    const/high16 v4, 0x41600000    # 14.0f

    const v7, -0x6b5c48

    const/4 v8, 0x0

    invoke-direct {p0, v1, v4, v7, v8}, Lcom/mastermod/survey/LoginGateActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 112
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 113
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 116
    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {p0, v9}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 117
    invoke-virtual {v0, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 121
    const-string v7, "\ud83d\udd17  \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062d\u0633\u0627\u0628 Google \u2014 \u062a\u0641\u0639\u064a\u0644 \u062a\u0644\u0642\u0627\u0626\u064a"

    invoke-virtual {v1, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 122
    const v7, -0xda9c15

    invoke-direct {p0, v1, v7}, Lcom/mastermod/survey/LoginGateActivity;->styleButton(Landroid/widget/Button;I)V

    .line 123
    new-instance v7, Lcom/mastermod/survey/LoginGateActivity$1;

    invoke-direct {v7, p0}, Lcom/mastermod/survey/LoginGateActivity$1;-><init>(Lcom/mastermod/survey/LoginGateActivity;)V

    invoke-virtual {v1, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    const-string v1, "\u2014  \u0623\u0648 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0628\u0627\u0644\u0628\u0631\u064a\u062f  \u2014"

    const/high16 v7, 0x41400000    # 12.0f

    const v9, -0x9b8b75

    invoke-direct {p0, v1, v7, v9, v8}, Lcom/mastermod/survey/LoginGateActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 133
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 134
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 137
    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 138
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 139
    invoke-virtual {v0, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    const-string v1, "\u0627\u0644\u0628\u0631\u064a\u062f \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a"

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->emailInput:Landroid/widget/EditText;

    .line 143
    iget-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->emailInput:Landroid/widget/EditText;

    const/16 v7, 0x21

    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 144
    const-string v1, "\u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631"

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->passInput:Landroid/widget/EditText;

    .line 145
    iget-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->passInput:Landroid/widget/EditText;

    const/16 v7, 0x81

    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 146
    const-string v1, "\u0627\u0644\u0631\u0642\u0645 \u0627\u0644\u0633\u0631\u064a (\u062a\u062d\u062a \u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631)"

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->pinInput:Landroid/widget/EditText;

    .line 147
    iget-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->pinInput:Landroid/widget/EditText;

    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 148
    iget-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->emailInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    iget-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->passInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    iget-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->pinInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 155
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 156
    const-string v10, "\u062f\u062e\u0648\u0644"

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 157
    const v10, -0xe95cb6

    invoke-direct {p0, v7, v10}, Lcom/mastermod/survey/LoginGateActivity;->styleButton(Landroid/widget/Button;I)V

    .line 158
    new-instance v10, Lcom/mastermod/survey/LoginGateActivity$2;

    invoke-direct {v10, p0}, Lcom/mastermod/survey/LoginGateActivity$2;-><init>(Lcom/mastermod/survey/LoginGateActivity;)V

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 166
    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 167
    invoke-virtual {v1, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 170
    const-string v10, "\u062a\u0633\u062c\u064a\u0644"

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 171
    const v10, -0xf15a17

    invoke-direct {p0, v7, v10}, Lcom/mastermod/survey/LoginGateActivity;->styleButton(Landroid/widget/Button;I)V

    .line 172
    new-instance v10, Lcom/mastermod/survey/LoginGateActivity$3;

    invoke-direct {v10, p0}, Lcom/mastermod/survey/LoginGateActivity$3;-><init>(Lcom/mastermod/survey/LoginGateActivity;)V

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 178
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v8, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 180
    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 181
    invoke-virtual {v1, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 185
    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 186
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 187
    invoke-virtual {v0, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 191
    const-string v7, "\ud83d\udc64  \u0627\u0644\u062f\u062e\u0648\u0644 \u0643\u0636\u064a\u0641"

    invoke-virtual {v1, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 192
    const v7, -0xccbeab

    invoke-direct {p0, v1, v7}, Lcom/mastermod/survey/LoginGateActivity;->styleButton(Landroid/widget/Button;I)V

    .line 193
    new-instance v7, Lcom/mastermod/survey/LoginGateActivity$4;

    invoke-direct {v7, p0}, Lcom/mastermod/survey/LoginGateActivity$4;-><init>(Lcom/mastermod/survey/LoginGateActivity;)V

    invoke-virtual {v1, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    const-string v1, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0648\u0627\u0644\u062d\u0633\u0627\u0628 \u064a\u064f\u062d\u0641\u0638\u0627\u0646 \u062f\u0627\u062e\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0641\u0642\u0637"

    const/high16 v7, 0x41300000    # 11.0f

    invoke-direct {p0, v1, v7, v9, v8}, Lcom/mastermod/survey/LoginGateActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 202
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 203
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 206
    invoke-direct {p0, v4}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 207
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    invoke-virtual {p0, v3}, Lcom/mastermod/survey/LoginGateActivity;->setContentView(Landroid/view/View;)V

    .line 210
    return-void
.end method

.method private doEmailLogin(Z)V
    .registers 8

    .line 256
    iget-object v0, p0, Lcom/mastermod/survey/LoginGateActivity;->emailInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 257
    iget-object v1, p0, Lcom/mastermod/survey/LoginGateActivity;->passInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 258
    iget-object v2, p0, Lcom/mastermod/survey/LoginGateActivity;->pinInput:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 259
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_3b

    .line 260
    const-string p1, "\u0623\u062f\u062e\u0644 \u0627\u0644\u0628\u0631\u064a\u062f \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a"

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 261
    return-void

    .line 263
    :cond_3b
    const-string v3, "maen@maen@1741965"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v5, 0x1

    if-nez v1, :cond_4a

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    :cond_4a
    move v4, v5

    .line 264
    :cond_4b
    if-nez v4, :cond_57

    .line 265
    const-string p1, "\u274c \u0627\u0644\u0631\u0642\u0645 \u0627\u0644\u0633\u0631\u064a/\u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631 \u063a\u064a\u0631 \u0635\u062d\u064a\u062d\u0629"

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 267
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 268
    return-void

    .line 270
    :cond_57
    if-eqz p1, :cond_5c

    const-string p1, "register"

    goto :goto_5e

    :cond_5c
    const-string p1, "email"

    :goto_5e
    invoke-direct {p0, p1, v0}, Lcom/mastermod/survey/LoginGateActivity;->finishLogin(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    return-void
.end method

.method private dp(F)I
    .registers 4

    .line 36
    nop

    .line 37
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginGateActivity;->getResources()Landroid/content/res/Resources;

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

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .registers 6

    .line 52
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 53
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 54
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 55
    const p1, -0xb8aa97

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 56
    const p1, -0x1d1710

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 57
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 58
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 59
    const v1, -0xe1d6c5

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 60
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 61
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v2

    const v3, -0xccbeab

    invoke-virtual {p1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 62
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 63
    const/high16 p1, 0x41600000    # 14.0f

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, p1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 64
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 65
    invoke-direct {p0}, Lcom/mastermod/survey/LoginGateActivity;->ViewGroup1()I

    move-result v1

    invoke-direct {p0}, Lcom/mastermod/survey/LoginGateActivity;->ViewGroup1()I

    move-result v2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 66
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 67
    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 68
    return-object v0
.end method

.method private finishLogin(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 274
    invoke-static {p1, p2}, Lcom/mastermod/survey/LoginManager;->login(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :try_start_3
    new-instance p1, Landroid/content/Intent;

    const-string p2, "com.mastermod.survey.HomeActivity"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 277
    const p2, 0x10008000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 278
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/LoginGateActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_18

    .line 280
    goto :goto_19

    .line 279
    :catchall_18
    move-exception p1

    .line 281
    :goto_19
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginGateActivity;->finish()V

    .line 282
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

.method private pickGoogle()V
    .registers 15

    .line 216
    const-string v0, "com.google"

    const-string v1, "newChooseAccountIntent"

    .line 218
    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    :try_start_c
    const-class v10, Landroid/accounts/AccountManager;

    const/4 v11, 0x7

    new-array v12, v11, [Ljava/lang/Class;

    const-class v13, Landroid/accounts/Account;

    aput-object v13, v12, v7

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v8

    const-class v13, [Ljava/lang/String;

    aput-object v13, v12, v5

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v4

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v3

    const-class v13, [Ljava/lang/String;

    aput-object v13, v12, v2

    const-class v13, Landroid/os/Bundle;

    aput-object v13, v12, v6

    invoke-virtual {v10, v1, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 221
    new-array v11, v11, [Ljava/lang/Object;

    aput-object v9, v11, v7

    aput-object v9, v11, v8

    new-array v12, v8, [Ljava/lang/String;

    aput-object v0, v12, v7

    aput-object v12, v11, v5

    aput-object v9, v11, v4

    aput-object v9, v11, v3

    aput-object v9, v11, v2

    aput-object v9, v11, v6

    invoke-virtual {v10, v9, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/Intent;
    :try_end_4b
    .catchall {:try_start_c .. :try_end_4b} :catchall_4c

    .line 229
    goto :goto_86

    .line 223
    :catchall_4c
    move-exception v10

    .line 224
    :try_start_4d
    const-class v10, Landroid/accounts/AccountManager;

    new-array v11, v6, [Ljava/lang/Class;

    const-class v12, Landroid/accounts/Account;

    aput-object v12, v11, v7

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, v8

    const-class v12, [Ljava/lang/String;

    aput-object v12, v11, v5

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, v4

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, v3

    const-class v12, Landroid/os/Bundle;

    aput-object v12, v11, v2

    invoke-virtual {v10, v1, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 227
    new-array v6, v6, [Ljava/lang/Object;

    aput-object v9, v6, v7

    aput-object v9, v6, v8

    new-array v10, v8, [Ljava/lang/String;

    aput-object v0, v10, v7

    aput-object v10, v6, v5

    aput-object v9, v6, v4

    aput-object v9, v6, v3

    aput-object v9, v6, v2

    invoke-virtual {v1, v9, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/content/Intent;

    .line 230
    :goto_86
    if-eqz v10, :cond_8e

    .line 231
    const/16 v0, 0x1e1f

    invoke-virtual {p0, v10, v0}, Lcom/mastermod/survey/LoginGateActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 232
    return-void

    .line 234
    :cond_8e
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0627\u062e\u062a\u064a\u0627\u0631 \u062d\u0633\u0627\u0628 Google"

    invoke-static {p0, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_97
    .catchall {:try_start_4d .. :try_end_97} :catchall_98

    .line 239
    goto :goto_a2

    .line 235
    :catchall_98
    move-exception v0

    .line 236
    const-string v0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u062d\u0633\u0627\u0628 Google \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632 \u2014 \u0627\u0633\u062a\u062e\u062f\u0645 \u0627\u0644\u0628\u0631\u064a\u062f \u0623\u0648 \u0627\u0644\u062f\u062e\u0648\u0644 \u0643\u0636\u064a\u0641"

    invoke-static {p0, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 238
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 240
    :goto_a2
    return-void
.end method

.method private styleButton(Landroid/widget/Button;I)V
    .registers 6

    .line 76
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 77
    const/high16 v0, 0x41580000    # 13.5f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 78
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 79
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 80
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 81
    const/high16 p2, 0x41400000    # 12.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 82
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 83
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/mastermod/survey/LoginGateActivity;->dp(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 84
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 244
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 245
    const/16 v0, 0x1e1f

    if-ne p1, v0, :cond_1f

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1f

    if-eqz p3, :cond_1f

    .line 246
    const-string p1, "authAccount"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 247
    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_1f

    .line 248
    const-string p2, "google"

    invoke-direct {p0, p2, p1}, Lcom/mastermod/survey/LoginGateActivity;->finishLogin(Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    :cond_1f
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 88
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 90
    :try_start_3
    invoke-direct {p0}, Lcom/mastermod/survey/LoginGateActivity;->buildUi()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 93
    goto :goto_27

    .line 91
    :catchall_7
    move-exception p1

    .line 92
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623: "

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

    .line 94
    :goto_27
    return-void
.end method
