.class public final Lcom/mastermod/survey/ProfileActivity;
.super Landroid/app/Activity;
.source "ProfileActivity.java"


# static fields
.field private static final REQ_PICK_ACCOUNT:I = 0x1e20


# instance fields
.field private statusDot:Landroid/widget/TextView;

.field private statusText:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$mpickGoogle(Lcom/mastermod/survey/ProfileActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/ProfileActivity;->pickGoogle()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private buildUi()V
    .registers 14

    .line 70
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 71
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 72
    const v2, -0xf4ede0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 73
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 75
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 76
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 77
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    const-string v4, "\ud83c\udf0d  Magic Translation"

    const v7, -0xdd2c12

    invoke-direct {p0, v4, v2, v7, v1}, Lcom/mastermod/survey/ProfileActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 82
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 83
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    const-string v1, "\u062d\u0633\u0627\u0628\u064a \u0627\u0644\u0634\u062e\u0635\u064a"

    const/high16 v4, 0x41600000    # 14.0f

    const v7, -0x6b5c48

    const/4 v8, 0x0

    invoke-direct {p0, v1, v4, v7, v8}, Lcom/mastermod/survey/ProfileActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 85
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 86
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 89
    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 90
    invoke-virtual {v0, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 95
    const/16 v7, 0x10

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 96
    const/high16 v7, 0x41800000    # 16.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v10

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v11

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v12

    invoke-virtual {v1, v9, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 98
    const v10, -0xeee3d2

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 99
    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v9, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 100
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v4

    const v10, -0xdbcbb2

    invoke-virtual {v9, v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 101
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 103
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mastermod/survey/ProfileActivity;->statusDot:Landroid/widget/TextView;

    .line 104
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41900000    # 18.0f

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v11

    invoke-direct {v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 105
    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {p0, v10}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v11

    iput v11, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 106
    iget-object v11, p0, Lcom/mastermod/survey/ProfileActivity;->statusDot:Landroid/widget/TextView;

    invoke-virtual {v1, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    const/high16 v4, 0x41500000    # 13.0f

    const v11, -0x342a1f

    const-string v12, ""

    invoke-direct {p0, v12, v4, v11, v8}, Lcom/mastermod/survey/ProfileActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/mastermod/survey/ProfileActivity;->statusText:Landroid/widget/TextView;

    .line 109
    iget-object v4, p0, Lcom/mastermod/survey/ProfileActivity;->statusText:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 116
    invoke-direct {p0, v9}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 117
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 121
    const-string v4, "\u2699\ufe0f  \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0648\u0627\u0644\u0645\u0646\u0635\u0627\u062a"

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 122
    const v4, -0x83c513

    invoke-direct {p0, v1, v4}, Lcom/mastermod/survey/ProfileActivity;->styleButton(Landroid/widget/Button;I)V

    .line 123
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 126
    invoke-direct {p0, v10}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 127
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    new-instance v4, Lcom/mastermod/survey/ProfileActivity$1;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ProfileActivity$1;-><init>(Lcom/mastermod/survey/ProfileActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 140
    const-string v4, "\ud83d\udcac  \u0645\u062d\u0627\u062f\u062b\u0629 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 141
    const v4, -0xc47d0a

    invoke-direct {p0, v1, v4}, Lcom/mastermod/survey/ProfileActivity;->styleButton(Landroid/widget/Button;I)V

    .line 142
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 145
    invoke-direct {p0, v10}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 146
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v4, Lcom/mastermod/survey/ProfileActivity$2;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ProfileActivity$2;-><init>(Lcom/mastermod/survey/ProfileActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 159
    const-string v4, "\ud83d\udd17  \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062d\u0633\u0627\u0628 Google \u2014 \u0631\u0628\u0637 \u062a\u0644\u0642\u0627\u0626\u064a"

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 160
    const v4, -0xda9c15

    invoke-direct {p0, v1, v4}, Lcom/mastermod/survey/ProfileActivity;->styleButton(Landroid/widget/Button;I)V

    .line 161
    new-instance v4, Lcom/mastermod/survey/ProfileActivity$3;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ProfileActivity$3;-><init>(Lcom/mastermod/survey/ProfileActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 170
    invoke-direct {p0, v10}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 171
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 175
    const-string v4, "\u270f\ufe0f  \u0627\u0644\u062f\u062e\u0648\u0644 \u0623\u0648 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0628\u0627\u0644\u0628\u0631\u064a\u062f \u0648\u0627\u0644\u0631\u0642\u0645 \u0627\u0644\u0633\u0631\u064a"

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 176
    const v4, -0xf15a17

    invoke-direct {p0, v1, v4}, Lcom/mastermod/survey/ProfileActivity;->styleButton(Landroid/widget/Button;I)V

    .line 177
    new-instance v4, Lcom/mastermod/survey/ProfileActivity$4;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ProfileActivity$4;-><init>(Lcom/mastermod/survey/ProfileActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 187
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 190
    invoke-direct {p0, v10}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 191
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 195
    const-string v4, "\ud83d\udeaa  \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062e\u0631\u0648\u062c"

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 196
    const v4, -0x23d9da

    invoke-direct {p0, v1, v4}, Lcom/mastermod/survey/ProfileActivity;->styleButton(Landroid/widget/Button;I)V

    .line 197
    new-instance v4, Lcom/mastermod/survey/ProfileActivity$5;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ProfileActivity$5;-><init>(Lcom/mastermod/survey/ProfileActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    const/high16 v1, 0x41300000    # 11.0f

    const v4, -0x9b8b75

    const-string v9, "\u0627\u0644\u062d\u0633\u0627\u0628 \u064a\u064f\u062d\u0641\u0638 \u062f\u0627\u062e\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0641\u0642\u0637 \u2014 \u0628\u062f\u0648\u0646 \u0628\u0648\u062a\u0627\u062a \u0623\u0648 \u0627\u0634\u062a\u0631\u0627\u0643\u0627\u062a"

    invoke-direct {p0, v9, v1, v4, v8}, Lcom/mastermod/survey/ProfileActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 215
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 216
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 219
    invoke-direct {p0, v7}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 220
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    invoke-virtual {p0, v3}, Lcom/mastermod/survey/ProfileActivity;->setContentView(Landroid/view/View;)V

    .line 223
    invoke-direct {p0}, Lcom/mastermod/survey/ProfileActivity;->refresh()V

    .line 224
    return-void
.end method

.method private dp(F)I
    .registers 4

    .line 33
    nop

    .line 34
    invoke-virtual {p0}, Lcom/mastermod/survey/ProfileActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 33
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 38
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 39
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 41
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 42
    if-eqz p4, :cond_15

    .line 43
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 45
    :cond_15
    return-object v0
.end method

.method private pickGoogle()V
    .registers 15

    .line 260
    const-string v0, "com.google"

    const-string v1, "newChooseAccountIntent"

    .line 262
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

    .line 265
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

    .line 273
    goto :goto_86

    .line 267
    :catchall_4c
    move-exception v10

    .line 268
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

    .line 271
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

    .line 274
    :goto_86
    if-eqz v10, :cond_8e

    .line 275
    const/16 v0, 0x1e20

    invoke-virtual {p0, v10, v0}, Lcom/mastermod/survey/ProfileActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 276
    return-void

    .line 278
    :cond_8e
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0627\u062e\u062a\u064a\u0627\u0631 \u062d\u0633\u0627\u0628 Google"

    invoke-static {p0, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_97
    .catchall {:try_start_4d .. :try_end_97} :catchall_98

    .line 283
    goto :goto_a2

    .line 279
    :catchall_98
    move-exception v0

    .line 280
    const-string v0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u062d\u0633\u0627\u0628 Google \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632 \u2014 \u0627\u0633\u062a\u062e\u062f\u0645 \u0627\u0644\u0628\u0631\u064a\u062f \u0623\u0648 \u0627\u0644\u062f\u062e\u0648\u0644 \u0643\u0636\u064a\u0641"

    invoke-static {p0, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 282
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 284
    :goto_a2
    return-void
.end method

.method private refresh()V
    .registers 6

    .line 228
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->isLoggedIn()Z

    move-result v0

    .line 229
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->getType()Ljava/lang/String;

    move-result-object v1

    .line 230
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->getEmail()Ljava/lang/String;

    move-result-object v2

    .line 231
    const v3, -0xe95cb6

    if-eqz v0, :cond_35

    const-string v4, "google"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_35

    .line 232
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ProfileActivity;->setDot(I)V

    .line 233
    iget-object v0, p0, Lcom/mastermod/survey/ProfileActivity;->statusText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83d\udfe2  \u0645\u0631\u062a\u0628\u0637 \u0628\u062d\u0633\u0627\u0628 Google\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_78

    .line 234
    :cond_35
    if-eqz v0, :cond_4d

    const-string v4, "guest"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 235
    const v0, -0xa61f5

    invoke-direct {p0, v0}, Lcom/mastermod/survey/ProfileActivity;->setDot(I)V

    .line 236
    iget-object v0, p0, Lcom/mastermod/survey/ProfileActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\ud83d\udfe1  \u062a\u0633\u062a\u062e\u062f\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0643\u0636\u064a\u0641"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_78

    .line 237
    :cond_4d
    if-eqz v0, :cond_6b

    .line 238
    invoke-direct {p0, v3}, Lcom/mastermod/survey/ProfileActivity;->setDot(I)V

    .line 239
    iget-object v0, p0, Lcom/mastermod/survey/ProfileActivity;->statusText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83d\udfe2  \u0645\u0633\u062c\u0644 \u2014 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_78

    .line 241
    :cond_6b
    const v0, -0x9b8b75

    invoke-direct {p0, v0}, Lcom/mastermod/survey/ProfileActivity;->setDot(I)V

    .line 242
    iget-object v0, p0, Lcom/mastermod/survey/ProfileActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u26aa  \u063a\u064a\u0631 \u0645\u0633\u062c\u0644 \u2014 \u0627\u062e\u062a\u0631 \u0637\u0631\u064a\u0642\u0629 \u0627\u0644\u062f\u062e\u0648\u0644"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_78
    .catchall {:try_start_0 .. :try_end_78} :catchall_79

    .line 245
    :goto_78
    goto :goto_7a

    .line 244
    :catchall_79
    move-exception v0

    .line 246
    :goto_7a
    return-void
.end method

.method private setDot(I)V
    .registers 4

    .line 250
    :try_start_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 251
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 252
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 253
    iget-object p1, p0, Lcom/mastermod/survey/ProfileActivity;->statusDot:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 255
    goto :goto_13

    .line 254
    :catchall_12
    move-exception p1

    .line 256
    :goto_13
    return-void
.end method

.method private styleButton(Landroid/widget/Button;I)V
    .registers 6

    .line 49
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 50
    const/high16 v0, 0x41580000    # 13.5f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 51
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 52
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 53
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 54
    const/high16 p2, 0x41400000    # 12.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 55
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/mastermod/survey/ProfileActivity;->dp(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 57
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 288
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 289
    const/16 v0, 0x1e20

    if-ne p1, v0, :cond_2c

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2c

    if-eqz p3, :cond_2c

    .line 290
    const-string p1, "authAccount"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 291
    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_2c

    .line 292
    const-string p2, "google"

    invoke-static {p2, p1}, Lcom/mastermod/survey/LoginManager;->login(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    const-string p1, "\u2705 \u062a\u0645 \u0627\u0644\u0631\u0628\u0637 \u0628\u062d\u0633\u0627\u0628 Google"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 294
    invoke-direct {p0}, Lcom/mastermod/survey/ProfileActivity;->refresh()V

    .line 297
    :cond_2c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 63
    :try_start_3
    invoke-direct {p0}, Lcom/mastermod/survey/ProfileActivity;->buildUi()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 66
    goto :goto_27

    .line 64
    :catchall_7
    move-exception p1

    .line 65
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

    .line 67
    :goto_27
    return-void
.end method
