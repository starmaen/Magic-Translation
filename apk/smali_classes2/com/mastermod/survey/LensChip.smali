.class public final Lcom/mastermod/survey/LensChip;
.super Ljava/lang/Object;
.source "LensChip.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method public static attach(Landroid/widget/LinearLayout;)V
    .registers 11

    .line 22
    if-eqz p0, :cond_135

    :try_start_2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_135

    .line 25
    :cond_a
    nop

    .line 26
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 27
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 28
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_1d

    .line 29
    check-cast v1, Landroid/widget/LinearLayout;

    .line 30
    goto :goto_21

    .line 26
    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_20
    const/4 v1, 0x0

    .line 33
    :goto_21
    if-nez v1, :cond_24

    .line 34
    return-void

    .line 36
    :cond_24
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 37
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/4 v3, 0x1

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    float-to-int v2, v2

    .line 38
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v3, v5, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    .line 40
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 41
    const-string v5, "\u2702\ufe0f \u062a\u0631\u062c\u0645\u0629 \u062c\u0632\u0626\u064a\u0629"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    const v5, -0x791054

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 43
    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 44
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 45
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 46
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 47
    const v7, 0x3322c55e

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 48
    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v0

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 49
    float-to-int v0, v0

    const v8, -0xdd3aa2

    invoke-virtual {v6, v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 50
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 51
    new-instance v6, Lcom/mastermod/survey/LensChip$1;

    invoke-direct {v6}, Lcom/mastermod/survey/LensChip$1;-><init>()V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 63
    div-int/lit8 v9, v2, 0x2

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 64
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v4, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    const-string v6, "\ud83d\udcac \u0645\u062d\u0627\u062f\u062b\u0629 \u0643\u0627\u0645\u0644\u0629"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const v6, -0x6c3a03

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 72
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 73
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 74
    const v9, 0x333b82f6

    invoke-virtual {v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 75
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 76
    const v9, -0x9f5a06

    invoke-virtual {v6, v0, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 77
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 78
    new-instance v6, Lcom/mastermod/survey/LensChip$2;

    invoke-direct {v6}, Lcom/mastermod/survey/LensChip$2;-><init>()V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 90
    div-int/lit8 v9, v2, 0x2

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 91
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    const-string p0, "\u2699\ufe0f"

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    const p0, -0x342a1f

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 98
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 99
    invoke-virtual {v4, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 100
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 101
    const v3, 0x3394a3b8

    invoke-virtual {p0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 102
    invoke-virtual {p0, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 103
    const v3, -0x6b5c48

    invoke-virtual {p0, v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 104
    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 105
    new-instance p0, Lcom/mastermod/survey/LensChip$3;

    invoke-direct {p0}, Lcom/mastermod/survey/LensChip$3;-><init>()V

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 121
    div-int/lit8 v2, v2, 0x2

    iput v2, p0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 122
    invoke-virtual {v1, v4, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_132
    .catchall {:try_start_2 .. :try_end_132} :catchall_133

    .line 124
    goto :goto_134

    .line 123
    :catchall_133
    move-exception p0

    .line 125
    :goto_134
    return-void

    .line 23
    :cond_135
    :goto_135
    return-void
.end method
