.class public final Lcom/mastermod/survey/SettingsLauncher;
.super Ljava/lang/Object;
.source "SettingsLauncher.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/mastermod/survey/SettingsLauncher;->activity:Landroid/app/Activity;

    .line 21
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 13

    .line 25
    const v0, 0x1020002

    :try_start_3
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 26
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_c

    .line 27
    return-void

    .line 29
    :cond_c
    check-cast v0, Landroid/view/ViewGroup;

    .line 30
    const/4 v1, 0x0

    move v2, v1

    :goto_10
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_c6

    const-string v4, "gemini_settings_btn"

    if-ge v2, v3, :cond_2a

    .line 31
    :try_start_18
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    .line 32
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    .line 33
    return-void

    .line 30
    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 36
    :cond_2a
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 38
    const-string v3, "\u2699\ufe0f  \u0625\u0639\u062f\u0627\u062f\u0627\u062a Gemini"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 39
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 40
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 41
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 42
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 43
    const v6, -0x19eee3d2

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 44
    const/high16 v7, 0x41b00000    # 22.0f

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 45
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {p0, v8}, Lcom/mastermod/survey/SettingsLauncher;->dp(Landroid/content/Context;F)I

    move-result v9

    const v10, -0xdd2c12

    invoke-virtual {v5, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 46
    invoke-virtual {v2, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 47
    new-instance v5, Lcom/mastermod/survey/SettingsLauncher;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/SettingsLauncher;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x51

    const/4 v10, -0x2

    invoke-direct {v5, v10, v10, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 53
    const/high16 v11, 0x42900000    # 72.0f

    invoke-static {p0, v11}, Lcom/mastermod/survey/SettingsLauncher;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 54
    invoke-virtual {v0, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v5, "gemini_providers_btn"

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 59
    const-string v5, "\ud83d\udd0c  \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 60
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 61
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 62
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 63
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 64
    invoke-virtual {v1, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 65
    invoke-virtual {v1, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 66
    invoke-static {p0, v8}, Lcom/mastermod/survey/SettingsLauncher;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, -0xe95cb6

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 67
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 68
    new-instance v1, Lcom/mastermod/survey/SettingsLauncher$1;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/SettingsLauncher$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v10, v10, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 81
    const/high16 v3, 0x43020000    # 130.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/SettingsLauncher;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 82
    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_c5
    .catchall {:try_start_18 .. :try_end_c5} :catchall_c6

    .line 84
    goto :goto_c7

    .line 83
    :catchall_c6
    move-exception p0

    .line 85
    :goto_c7
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 148
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static injectProvidersButton(Landroid/app/Activity;)V
    .registers 6

    .line 90
    const v0, 0x1020002

    :try_start_3
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 91
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_93

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_16

    goto/16 :goto_93

    .line 94
    :cond_16
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 96
    instance-of v2, v0, Landroid/widget/ScrollView;

    if-eqz v2, :cond_39

    .line 97
    move-object v2, v0

    check-cast v2, Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v2

    if-nez v2, :cond_2b

    .line 98
    return-void

    .line 100
    :cond_2b
    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 101
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-nez v2, :cond_36

    .line 102
    return-void

    .line 104
    :cond_36
    check-cast v0, Landroid/view/ViewGroup;

    .line 105
    goto :goto_3f

    :cond_39
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_92

    .line 106
    check-cast v0, Landroid/view/ViewGroup;

    .line 110
    :goto_3f
    move v2, v1

    :goto_40
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_94

    const-string v4, "providers_inject_btn"

    if-ge v2, v3, :cond_5a

    .line 111
    :try_start_48
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 112
    return-void

    .line 110
    :cond_57
    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    .line 115
    :cond_5a
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 117
    const-string v3, "\ud83d\udd0c  \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646 \u0648\u0627\u0644\u0645\u0646\u0635\u0627\u062a (AI)"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 118
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 119
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 120
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 121
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 122
    const v4, -0xe95cb6

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 123
    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 124
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 125
    new-instance v3, Lcom/mastermod/survey/SettingsLauncher$2;

    invoke-direct {v3, p0}, Lcom/mastermod/survey/SettingsLauncher$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
    :try_end_91
    .catchall {:try_start_48 .. :try_end_91} :catchall_94

    .line 136
    goto :goto_95

    .line 108
    :cond_92
    return-void

    .line 92
    :cond_93
    :goto_93
    return-void

    .line 135
    :catchall_94
    move-exception p0

    .line 137
    :goto_95
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 142
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/SettingsLauncher;->activity:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/SettingsLauncher;->activity:Landroid/app/Activity;

    const-class v2, Lcom/mastermod/survey/GeminiSettings;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 144
    goto :goto_10

    .line 143
    :catchall_f
    move-exception p1

    .line 145
    :goto_10
    return-void
.end method
