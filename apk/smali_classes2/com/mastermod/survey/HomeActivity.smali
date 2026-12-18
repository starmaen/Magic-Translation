.class public final Lcom/mastermod/survey/HomeActivity;
.super Landroid/app/Activity;
.source "HomeActivity.java"


# static fields
.field private static final ACTION_BALL:Ljava/lang/String; = "ball"

.field private static final ACTION_LENS:Ljava/lang/String; = "lens"

.field private static final PENDING:Ljava/lang/String; = "pending_action"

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

    .line 213
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 214
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 215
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

    .line 216
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 217
    const v4, -0xeee3d2

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 218
    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 219
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v4

    const v5, -0xdbcbb2

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 220
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 222
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 223
    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 225
    new-instance p5, Landroid/view/View;

    invoke-direct {p5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 226
    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, p4, v3}, Lcom/mastermod/survey/HomeActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    invoke-virtual {p5, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 227
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x42180000    # 38.0f

    invoke-direct {p0, v5}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v5

    invoke-direct {p4, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v5

    iput v5, p4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 229
    const/16 v5, 0x10

    iput v5, p4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 231
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 233
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 234
    invoke-virtual {v6, p5, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 238
    new-instance p5, Landroid/widget/TextView;

    invoke-direct {p5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 239
    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    const p2, -0x1d1710

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 241
    const/high16 p2, 0x41780000    # 15.5f

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 242
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 243
    invoke-virtual {p4, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 245
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    const p3, -0x6b5c48

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 247
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 248
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p5, -0x1

    const/4 v1, -0x2

    invoke-direct {p3, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 250
    invoke-direct {p0, v3}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v3

    iput v3, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 251
    invoke-virtual {p4, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v7, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 260
    const/high16 p3, 0x41200000    # 10.0f

    invoke-direct {p0, p3}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 261
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    return-void
.end method

.method private bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 44
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 45
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 46
    invoke-direct {p0, p2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 47
    return-object v0
.end method

.method private buildUi()V
    .registers 12

    .line 82
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 83
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 84
    const v1, -0xf4ede0

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 85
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

    .line 86
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 88
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {v7, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 90
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v0, v8, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 94
    const-string v2, "\ud83c\udf0d  Magic Translation"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    const v2, -0xdd2c12

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 97
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 98
    const/16 v10, 0x11

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 99
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 102
    const-string v2, "\u0627\u062e\u062a\u0631 \u0623\u062f\u0627\u0629 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u2014 \u0643\u0644 \u0623\u062f\u0627\u0629 \u062a\u0639\u0645\u0644 \u0648\u062d\u062f\u0647\u0627"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    const v2, -0x6b5c48

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 105
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 106
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 108
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 109
    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 110
    invoke-virtual {v6, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v5, Lcom/mastermod/survey/HomeActivity$1;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$1;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\u2702\ufe0f  \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629 (\u0639\u062f\u0633\u0629)"

    const-string v3, "\u0625\u0637\u0627\u0631 \u0641\u0648\u0642 \u0623\u064a \u0646\u0635 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629 \u2014 \u064a\u0639\u0645\u0644 \u0628\u062f\u0648\u0646 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const v4, -0xe95cb6

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 123
    new-instance v5, Lcom/mastermod/survey/HomeActivity$2;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$2;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\uddbc\ufe0f  \u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u0631\u0629"

    const-string v3, "\u0627\u062e\u062a\u0631 \u0635\u0648\u0631\u0629 \u0645\u0646 \u0627\u0644\u062c\u0647\u0627\u0632 \u0648\u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627"

    const v4, -0xf15a17

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 133
    new-instance v5, Lcom/mastermod/survey/HomeActivity$3;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$3;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\udcc4  \u062a\u0631\u062c\u0645\u0629 \u0648\u062b\u064a\u0642\u0629"

    const-string v3, "PDF \u0623\u0648 DOCX \u0623\u0648 TXT \u2014 \u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0635\u0641\u062d\u0627\u062a \u0648\u0627\u0644\u0641\u0642\u0631\u0627\u062a"

    const v4, -0x83c513

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 143
    new-instance v5, Lcom/mastermod/survey/HomeActivity$4;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$4;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\u270d\ufe0f  \u062a\u0631\u062c\u0645\u0629 \u0646\u0635\u064a\u0629"

    const-string v3, "\u0627\u0643\u062a\u0628 \u0623\u0648 \u0627\u0644\u0635\u0642 \u0627\u0644\u0646\u0635 \u0648\u062a\u0631\u062c\u0645\u0647 \u0645\u0639 \u0627\u0644\u0646\u0637\u0642 \u0648\u0627\u0644\u0646\u0633\u062e \u0648\u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629"

    const v4, -0xa61f5

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 153
    new-instance v5, Lcom/mastermod/survey/HomeActivity$5;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$5;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\udcac  \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0648\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    const-string v3, "\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0644\u0644\u062f\u0631\u062f\u0634\u0629 \u0648\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0643\u0627\u0645\u0644\u0629"

    const v4, -0xccbeab

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 162
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    .line 163
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    const v1, -0x791054

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 165
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 167
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 168
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 169
    iget-object v1, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    new-instance v5, Lcom/mastermod/survey/HomeActivity$6;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$6;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\u2699\ufe0f  \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0648\u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    const-string v3, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0648\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0648\u0627\u0644\u0645\u0646\u0635\u0627\u062a"

    const v4, -0xb8aa97

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 185
    new-instance v5, Lcom/mastermod/survey/HomeActivity$7;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/HomeActivity$7;-><init>(Lcom/mastermod/survey/HomeActivity;)V

    const-string v2, "\ud83d\udc64  \u062d\u0633\u0627\u0628\u064a \u0627\u0644\u0634\u062e\u0635\u064a"

    const-string v3, "\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062d\u0633\u0627\u0628"

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/HomeActivity;->addCard(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 197
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 198
    const-string v1, "Magic Translation"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    const v1, -0xb8aa97

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 201
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 202
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 204
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/HomeActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 205
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    invoke-virtual {p0, v7}, Lcom/mastermod/survey/HomeActivity;->setContentView(Landroid/view/View;)V

    .line 208
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 209
    return-void
.end method

.method private dp(F)I
    .registers 4

    .line 39
    nop

    .line 40
    invoke-virtual {p0}, Lcom/mastermod/survey/HomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 39
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private openTranslate(Ljava/lang/String;)V
    .registers 4

    .line 268
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 269
    const-string v1, "mode"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 270
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 273
    goto :goto_1b

    .line 271
    :catchall_10
    move-exception p1

    .line 272
    const-string p1, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0623\u062f\u0627\u0629 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 274
    :goto_1b
    return-void
.end method

.method private requestOverlay()V
    .registers 6

    .line 320
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    .line 321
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

    .line 322
    const/16 v1, 0x2261

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_28

    .line 327
    goto :goto_36

    .line 323
    :catchall_28
    move-exception v0

    .line 324
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 325
    const-string v0, "\u0627\u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0648\u0641\u0639\u0651\u0644 \u00ab\u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 326
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 328
    :goto_36
    return-void
.end method

.method private startBall()V
    .registers 3

    .line 310
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mastermod.survey.FloatingService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 311
    const-string v0, "\u062a\u0645 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    .line 314
    goto :goto_24

    .line 312
    :catchall_19
    move-exception v0

    .line 313
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 315
    :goto_24
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 316
    return-void
.end method

.method private startLens()V
    .registers 5

    .line 277
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 278
    const-string v0, "lens"

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 279
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->requestOverlay()V

    .line 280
    return-void

    .line 283
    :cond_e
    const/4 v0, 0x1

    :try_start_f
    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->show(Landroid/content/Context;)V

    .line 284
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->moveTaskToBack(Z)Z
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_16

    .line 287
    goto :goto_35

    .line 285
    :catchall_16
    move-exception v1

    .line 286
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

    .line 288
    :goto_35
    return-void
.end method

.method private toggleBall()V
    .registers 3

    .line 291
    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 293
    :try_start_6
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mastermod.survey.FloatingService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/HomeActivity;->stopService(Landroid/content/Intent;)Z

    .line 294
    const-string v0, "\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1e
    .catchall {:try_start_6 .. :try_end_1e} :catchall_1f

    .line 296
    goto :goto_20

    .line 295
    :catchall_1f
    move-exception v0

    .line 297
    :goto_20
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 298
    return-void

    .line 300
    :cond_24
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 301
    const-string v0, "ball"

    iput-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 302
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->requestOverlay()V

    .line 303
    return-void

    .line 305
    :cond_32
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->startBall()V

    .line 306
    return-void
.end method

.method private updateBallStatus()V
    .registers 3

    .line 351
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 352
    return-void

    .line 355
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->ballStatus:Landroid/widget/TextView;

    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 356
    const-string v1, "\u25cf \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u062a\u0639\u0645\u0644 \u0627\u0644\u0622\u0646 \u2014 \u0627\u0636\u063a\u0637 \u0644\u0644\u0625\u064a\u0642\u0627\u0641"

    goto :goto_12

    .line 357
    :cond_10
    const-string v1, "\u25cb \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0645\u062a\u0648\u0642\u0641\u0629 \u2014 \u0627\u0636\u063a\u0637 \u0644\u0644\u062a\u0634\u063a\u064a\u0644"

    .line 355
    :goto_12
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_16

    .line 359
    goto :goto_17

    .line 358
    :catchall_16
    move-exception v0

    .line 360
    :goto_17
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    .line 332
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 333
    const/16 p2, 0x2261

    if-eq p1, p2, :cond_8

    .line 334
    return-void

    .line 336
    :cond_8
    iget-object p1, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 337
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 338
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_1e

    .line 339
    const-string p1, "\u064a\u0644\u0632\u0645 \u0625\u0630\u0646 \u00ab\u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a\u00bb \u0644\u0647\u0630\u0647 \u0627\u0644\u0623\u062f\u0627\u0629"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 340
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 341
    return-void

    .line 343
    :cond_1e
    const-string p2, "lens"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 344
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->startLens()V

    goto :goto_35

    .line 345
    :cond_2a
    const-string p2, "ball"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 346
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->startBall()V

    .line 348
    :cond_35
    :goto_35
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    :try_start_3
    invoke-virtual {p0}, Lcom/mastermod/survey/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->init(Landroid/content/Context;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    .line 56
    goto :goto_c

    .line 55
    :catchall_b
    move-exception v0

    .line 57
    :goto_c
    if-eqz p1, :cond_16

    .line 58
    const-string v0, "pending_action"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    .line 61
    :cond_16
    :try_start_16
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->buildUi()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    .line 64
    goto :goto_3a

    .line 62
    :catchall_1a
    move-exception p1

    .line 63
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

    .line 65
    :goto_3a
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 77
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 78
    invoke-direct {p0}, Lcom/mastermod/survey/HomeActivity;->updateBallStatus()V

    .line 79
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 69
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 70
    iget-object v0, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 71
    const-string v0, "pending_action"

    iget-object v1, p0, Lcom/mastermod/survey/HomeActivity;->pendingAction:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    :cond_e
    return-void
.end method
