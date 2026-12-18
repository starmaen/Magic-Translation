.class public final Lcom/mastermod/survey/HomeActivity;
.super Landroid/app/Activity;
.source "HomeActivity.java"


# static fields
.field private static final ACTION_BALL:Ljava/lang/String; = "ball"

.field private static final ACTION_LENS:Ljava/lang/String; = "lens"

.field private static final PENDING:Ljava/lang/String; = "pending_action"

.field private static final REQ_CAPTURE:I = 0x1e21

.field private static final REQ_OVERLAY:I = 0x2261


# instance fields
.field private ballStatus:Landroid/widget/TextView;

.field private pendingAction:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$mopenTranslate(Lcom/mastermod/survey/HomeActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/HomeActivity;->openTranslate(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartLens(Lcom/mastermod/survey/HomeActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->startLens()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggleBall(Lcom/mastermod/survey/HomeActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->toggleBall()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V
    .registers 14

    .line 242
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 243
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 244
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 245
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 246
    const v4, -0xeee3d2

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 247
    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 248
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v4

    const v5, -0xdbcbb2

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 249
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 250
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 251
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 252
    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    new-instance p5, Landroid/view/View;

    invoke-direct {p5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 255
    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, p4, v3}, Lcom/mastermod/survey/HomeActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    invoke-virtual {p5, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 256
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x42180000    # 38.0f

    invoke-direct {p0, v5}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v5

    invoke-direct {p4, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 257
    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v5

    iput v5, p4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 258
    const/16 v5, 0x10

    iput v5, p4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 260
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 261
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 262
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 263
    invoke-virtual {v6, p5, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 266
    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 267
    new-instance p5, Landroid/widget/TextView;

    invoke-direct {p5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 268
    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    const p2, -0x1d1710

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 270
    const/high16 p2, 0x41780000    # 15.5f

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 271
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 272
    invoke-virtual {p4, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 273
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 274
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 275
    const p3, -0x6b5c48

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 276
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 277
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p5, -0x1

    const/4 v1, -0x2

    invoke-direct {p3, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 279
    invoke-direct {p0, v3}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v3

    iput v3, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 280
    invoke-virtual {p4, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v7, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 289
    const/high16 p3, 0x41200000    # 10.0f

    invoke-direct {p0, p3}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 290
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    return-void
.end method

.method private bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 45
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 46
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 47
    invoke-direct {p0, p2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 48
    return-object v0
.end method

.method private buildUi()V
    .registers 12

    .line 83
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    const v1, -0xf4ede0

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 86
    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {p0, v3}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v5

    invoke-virtual {v6, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 87
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 89
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 90
    invoke-virtual {v7, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 91
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v0, v8, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    const-string v2, "\ud83c\udf0d  Magic Translation"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    const v2, -0xdd2c12

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 98
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 99
    const/16 v10, 0x11

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 100
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    const-string v2, "\u0627\u062e\u062a\u0631 \u0623\u062f\u0627\u0629 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u2014 \u0643\u0644 \u0623\u062f\u0627\u0629 \u062a\u0639\u0645\u0644 \u0648\u062d\u062f\u0647\u0627"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    const v2, -0x6b5c48

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 105
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 106
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 107
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 109
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 110
    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 111
    invoke-virtual {v6, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v5, Lcom/mastermod/survey/HomeActivity$1;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$1;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\u2702\ufe0f  \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629 (\u0639\u062f\u0633\u0629)"

    const-string v3, "\u0625\u0637\u0627\u0631 \u0641\u0648\u0642 \u0623\u064a \u0646\u0635 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629 \u2014 \u064a\u0639\u0645\u0644 \u0628\u062f\u0648\u0646 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const v4, -0xe95cb6

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 124
    new-instance v5, Lcom/mastermod/survey/HomeActivity$2;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$2;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\uddbc\ufe0f  \u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u0631\u0629"

    const-string v3, "\u0627\u062e\u062a\u0631 \u0635\u0648\u0631\u0629 \u0645\u0646 \u0627\u0644\u062c\u0647\u0627\u0632 \u0648\u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627"

    const v4, -0xf15a17

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 134
    new-instance v5, Lcom/mastermod/survey/HomeActivity$3;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$3;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\udcc4  \u062a\u0631\u062c\u0645\u0629 \u0648\u062b\u064a\u0642\u0629"

    const-string v3, "PDF \u0623\u0648 DOCX \u0623\u0648 TXT \u2014 \u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0635\u0641\u062d\u0627\u062a \u0648\u0627\u0644\u0641\u0642\u0631\u0627\u062a"

    const v4, -0x83c513

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 144
    new-instance v5, Lcom/mastermod/survey/HomeActivity$4;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$4;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\u270d\ufe0f  \u062a\u0631\u062c\u0645\u0629 \u0646\u0635\u064a\u0629"

    const-string v3, "\u0627\u0643\u062a\u0628 \u0623\u0648 \u0627\u0644\u0635\u0642 \u0627\u0644\u0646\u0635 \u0648\u062a\u0631\u062c\u0645\u0647 \u0645\u0639 \u0627\u0644\u0646\u0637\u0642 \u0648\u0627\u0644\u0646\u0633\u062e \u0648\u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629"

    const v4, -0xa61f5

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 154
    new-instance v5, Lcom/mastermod/survey/HomeActivity$5;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$5;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83e\udd16  \u0645\u062d\u0627\u062f\u062b\u0629 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    const-string v3, "\u0634\u0627\u0634\u0629 \u062f\u0631\u062f\u0634\u0629 \u0645\u0633\u062a\u0642\u0644\u0629 \u0645\u0639 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0645\u0641\u0639\u0651\u0644 \u2014 \u0623\u0633\u0626\u0644\u0629 \u0639\u0627\u0645\u0629 \u0648\u062a\u0631\u062c\u0645\u0627\u062a"

    const v4, -0xc47d0a

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 168
    new-instance v5, Lcom/mastermod/survey/HomeActivity$6;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$6;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83c\udf99\ufe0f  \u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u062a\u064a\u0629 \u0628\u064a\u0646 \u0637\u0631\u0641\u064a\u0646"

    const-string v3, "\u0643\u0644 \u0637\u0631\u0641 \u064a\u062a\u062d\u062f\u062b \u0623\u0648 \u064a\u0643\u062a\u0628 \u0628\u0644\u063a\u062a\u0647 \u0648\u0627\u0644\u0622\u062e\u0631 \u064a\u0642\u0631\u0623 \u0648\u064a\u0633\u0645\u0639 \u0628\u0644\u063a\u062a\u0647"

    const v4, -0x13b767

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 182
    new-instance v5, Lcom/mastermod/survey/HomeActivity$7;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$7;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\udcac  \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0648\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    const-string v3, "\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0644\u0644\u062f\u0631\u062f\u0634\u0629 \u0648\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0643\u0627\u0645\u0644\u0629"

    const v4, -0xccbeab

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 191
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    .line 192
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    const v1, -0x791054

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 193
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 194
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 196
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 197
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 198
    iget-object v1, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v5, Lcom/mastermod/survey/HomeActivity$8;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$8;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\u2699\ufe0f  \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0648\u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    const-string v3, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0648\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0648\u0627\u0644\u0645\u0646\u0635\u0627\u062a"

    const v4, -0xb8aa97

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 214
    new-instance v5, Lcom/mastermod/survey/HomeActivity$9;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$9;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\udc64  \u062d\u0633\u0627\u0628\u064a \u0627\u0644\u0634\u062e\u0635\u064a"

    const-string v3, "\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062d\u0633\u0627\u0628"

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 226
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 227
    const-string v1, "Magic Translation"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    const v1, -0xb8aa97

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 230
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 231
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 233
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 234
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    invoke-virtual {p0, v7}, Lcom/mastermod/survey/HomeActivity;->setContentView(Landroid/view/View;)V

    .line 237
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 238
    return-void
.end method

.method private dp(F)I
    .registers 4

    .line 40
    nop

    .line 41
    invoke-virtual {p0}, Lcom/mastermod/survey/HomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 40
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private openLens()V
    .registers 5

    .line 326
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->show(Landroid/content/Context;)V

    .line 327
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->moveTaskToBack(Z)Z
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_8

    .line 330
    goto :goto_27

    .line 328
    :catchall_8
    move-exception v1

    .line 329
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

    .line 331
    :goto_27
    return-void
.end method

.method private openTranslate(Ljava/lang/String;)V
    .registers 4

    .line 297
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 298
    const-string v1, "mode"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 299
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 302
    goto :goto_1b

    .line 300
    :catchall_10
    move-exception p1

    .line 301
    const-string p1, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0623\u062f\u0627\u0629 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 303
    :goto_1b
    return-void
.end method

.method private requestOverlay()V
    .registers 6

    .line 363
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    .line 364
    invoke-virtual {p0}, Lcom/mastermod/survey/HomeActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 365
    const/16 v1, 0x2261

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_28

    .line 370
    goto :goto_36

    .line 366
    :catchall_28
    move-exception v0

    .line 367
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 368
    const-string v0, "\u0627\u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0648\u0641\u0639\u0651\u0644 \u00ab\u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 369
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 371
    :goto_36
    return-void
.end method

.method private startBall()V
    .registers 3

    .line 353
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mastermod.survey.FloatingService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 354
    const-string v0, "\u062a\u0645 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    .line 357
    goto :goto_24

    .line 355
    :catchall_19
    move-exception v0

    .line 356
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 358
    :goto_24
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 359
    return-void
.end method

.method private startLens()V
    .registers 3

    .line 306
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 307
    const-string v0, "lens"

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 308
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->requestOverlay()V

    .line 309
    return-void

    .line 311
    :cond_e
    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v0

    if-nez v0, :cond_34

    invoke-static {}, Lcom/mastermod/survey/CaptureService;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_34

    .line 318
    :cond_1b
    :try_start_1b
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mastermod/survey/CapturePermissionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0x1e21

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_28

    .line 321
    goto :goto_33

    .line 319
    :catchall_28
    move-exception v0

    .line 320
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u0637\u0644\u0628 \u0625\u0630\u0646 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 322
    :goto_33
    return-void

    .line 312
    :cond_34
    :goto_34
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->openLens()V

    .line 313
    return-void
.end method

.method private toggleBall()V
    .registers 3

    .line 334
    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 336
    :try_start_6
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mastermod.survey.FloatingService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->stopService(Landroid/content/Intent;)Z

    .line 337
    const-string v0, "\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1e
    .catchall {:try_start_6 .. :try_end_1e} :catchall_1f

    .line 339
    goto :goto_20

    .line 338
    :catchall_1f
    move-exception v0

    .line 340
    :goto_20
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 341
    return-void

    .line 343
    :cond_24
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 344
    const-string v0, "ball"

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 345
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->requestOverlay()V

    .line 346
    return-void

    .line 348
    :cond_32
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->startBall()V

    .line 349
    return-void
.end method

.method private updateBallStatus()V
    .registers 3

    .line 403
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 404
    return-void

    .line 407
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 408
    const-string v1, "\u25cf \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u062a\u0639\u0645\u0644 \u0627\u0644\u0622\u0646 \u2014 \u0627\u0636\u063a\u0637 \u0644\u0644\u0625\u064a\u0642\u0627\u0641"

    goto :goto_12

    .line 409
    :cond_10
    const-string v1, "\u25cb \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0645\u062a\u0648\u0642\u0641\u0629 \u2014 \u0627\u0636\u063a\u0637 \u0644\u0644\u062a\u0634\u063a\u064a\u0644"

    .line 407
    :goto_12
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_16

    .line 411
    goto :goto_17

    .line 410
    :catchall_16
    move-exception v0

    .line 412
    :goto_17
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 375
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 376
    const/16 p3, 0x1e21

    const/4 v0, 0x1

    if-ne p1, p3, :cond_19

    .line 377
    const/4 p1, -0x1

    if-ne p2, p1, :cond_f

    .line 378
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->openLens()V

    goto :goto_18

    .line 380
    :cond_f
    const-string p1, "\u064a\u0644\u0632\u0645 \u0627\u0644\u0633\u0645\u0627\u062d \u0628\u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629 \u0644\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 381
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 383
    :goto_18
    return-void

    .line 385
    :cond_19
    const/16 p2, 0x2261

    if-eq p1, p2, :cond_1e

    .line 386
    return-void

    .line 388
    :cond_1e
    iget-object p1, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 389
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 390
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_33

    .line 391
    const-string p1, "\u064a\u0644\u0632\u0645 \u0625\u0630\u0646 \u00ab\u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a\u00bb \u0644\u0647\u0630\u0647 \u0627\u0644\u0623\u062f\u0627\u0629"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 392
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 393
    return-void

    .line 395
    :cond_33
    const-string p2, "lens"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3f

    .line 396
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->startLens()V

    goto :goto_4a

    .line 397
    :cond_3f
    const-string p2, "ball"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 398
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->startBall()V

    .line 400
    :cond_4a
    :goto_4a
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    :try_start_3
    invoke-virtual {p0}, Lcom/mastermod/survey/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->init(Landroid/content/Context;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    .line 57
    goto :goto_c

    .line 56
    :catchall_b
    move-exception v0

    .line 58
    :goto_c
    if-eqz p1, :cond_16

    .line 59
    const-string v0, "pending_action"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 62
    :cond_16
    :try_start_16
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->buildUi()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    .line 65
    goto :goto_3a

    .line 63
    :catchall_1a
    move-exception p1

    .line 64
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623 \u0641\u064a \u0627\u0644\u0648\u0627\u062c\u0647\u0629: "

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

    .line 66
    :goto_3a
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 78
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 79
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 80
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 71
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 72
    const-string v0, "pending_action"

    iget-object v1, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :cond_e
    return-void
.end method
