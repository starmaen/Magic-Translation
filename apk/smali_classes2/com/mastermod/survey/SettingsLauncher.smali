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
    .registers 1

    .line 26
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 89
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

    .line 31
    const v0, 0x1020002

    :try_start_3
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 32
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_93

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_16

    goto/16 :goto_93

    .line 35
    :cond_16
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 37
    instance-of v2, v0, Landroid/widget/ScrollView;

    if-eqz v2, :cond_39

    .line 38
    move-object v2, v0

    check-cast v2, Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v2

    if-nez v2, :cond_2b

    .line 39
    return-void

    .line 41
    :cond_2b
    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 42
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-nez v2, :cond_36

    .line 43
    return-void

    .line 45
    :cond_36
    check-cast v0, Landroid/view/ViewGroup;

    .line 46
    goto :goto_3f

    :cond_39
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_92

    .line 47
    check-cast v0, Landroid/view/ViewGroup;

    .line 51
    :goto_3f
    move v2, v1

    :goto_40
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_94

    const-string v4, "providers_inject_btn"

    if-ge v2, v3, :cond_5a

    .line 52
    :try_start_48
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 53
    return-void

    .line 51
    :cond_57
    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    .line 56
    :cond_5a
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 57
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 58
    const-string v3, "\ud83d\udd0c  \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646 \u0648\u0627\u0644\u0645\u0646\u0635\u0627\u062a (AI)"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 59
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 60
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 61
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 62
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 63
    const v4, -0xe95cb6

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 64
    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 65
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    new-instance v3, Lcom/mastermod/survey/SettingsLauncher$1;

    invoke-direct {v3, p0}, Lcom/mastermod/survey/SettingsLauncher$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
    :try_end_91
    .catchall {:try_start_48 .. :try_end_91} :catchall_94

    .line 77
    goto :goto_95

    .line 49
    :cond_92
    return-void

    .line 33
    :cond_93
    :goto_93
    return-void

    .line 76
    :catchall_94
    move-exception p0

    .line 78
    :goto_95
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 83
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/SettingsLauncher;->activity:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/SettingsLauncher;->activity:Landroid/app/Activity;

    const-class v2, Lcom/mastermod/survey/GeminiSettings;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 85
    goto :goto_10

    .line 84
    :catchall_f
    move-exception p1

    .line 86
    :goto_10
    return-void
.end method
