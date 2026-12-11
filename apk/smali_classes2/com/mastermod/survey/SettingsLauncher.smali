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
    .registers 6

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
    .catchall {:try_start_3 .. :try_end_14} :catchall_7e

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
    const/4 v1, -0x1

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 42
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 43
    const v3, -0x19eee3d2

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 44
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 45
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/SettingsLauncher;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, -0xdd2c12

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 46
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 47
    new-instance v1, Lcom/mastermod/survey/SettingsLauncher;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/SettingsLauncher;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x51

    const/4 v4, -0x2

    invoke-direct {v1, v4, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 53
    const/high16 v3, 0x42900000    # 72.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/SettingsLauncher;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 54
    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_7d
    .catchall {:try_start_18 .. :try_end_7d} :catchall_7e

    .line 56
    goto :goto_7f

    .line 55
    :catchall_7e
    move-exception p0

    .line 57
    :goto_7f
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 68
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


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 62
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/SettingsLauncher;->activity:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/SettingsLauncher;->activity:Landroid/app/Activity;

    const-class v2, Lcom/mastermod/survey/GeminiSettings;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 64
    goto :goto_10

    .line 63
    :catchall_f
    move-exception p1

    .line 65
    :goto_10
    return-void
.end method
