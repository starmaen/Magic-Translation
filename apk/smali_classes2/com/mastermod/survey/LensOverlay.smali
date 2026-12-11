.class public final Lcom/mastermod/survey/LensOverlay;
.super Ljava/lang/Object;
.source "LensOverlay.java"


# static fields
.field private static volatile lastLoc:[I

.field private static volatile lens:Landroid/widget/FrameLayout;

.field private static volatile wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$smtranslate(Landroid/content/Context;Landroid/widget/FrameLayout;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/LensOverlay;->translate(Landroid/content/Context;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 26
    const/4 v0, 0x2

    new-array v0, v0, [I

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lastLoc:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 32
    nop

    .line 33
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 32
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public static hide()V
    .registers 2

    .line 181
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lens:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_f

    .line 182
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lens:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 185
    :cond_f
    goto :goto_11

    .line 184
    :catchall_10
    move-exception v0

    .line 186
    :goto_11
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lens:Landroid/widget/FrameLayout;

    .line 187
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .registers 11

    .line 38
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hide()V

    .line 39
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 40
    if-nez v0, :cond_e

    .line 41
    return-void

    .line 44
    :cond_e
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 45
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 46
    const v3, -0x19f0e8d6

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 47
    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 48
    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, -0xdd3aa2

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 49
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 50
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 52
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 53
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 54
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 56
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 57
    const-string v5, "\u062d\u0631\u0651\u0643 \u0627\u0644\u0639\u062f\u0633\u0629 \u0641\u0648\u0642 \u0627\u0644\u0646\u0635"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    const v5, -0x6b5c48

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 59
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v5, v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 62
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 65
    const-string v5, "\ud83d\udcf7 \u062a\u0631\u062c\u0645\u0629"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 66
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 67
    invoke-virtual {v4, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 68
    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 69
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 70
    const v9, -0xe95cb6

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 71
    invoke-static {p0, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 72
    invoke-virtual {v4, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 73
    new-instance v8, Lcom/mastermod/survey/LensOverlay$1;

    invoke-direct {v8, p0, v1}, Lcom/mastermod/survey/LensOverlay$1;-><init>(Landroid/content/Context;Landroid/widget/FrameLayout;)V

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 82
    const-string v8, "\u2715"

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 83
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 84
    invoke-virtual {v4, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 85
    const v3, -0x78e8f

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 86
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 87
    const v8, 0x33f87171

    invoke-virtual {v3, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 88
    invoke-static {p0, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 89
    invoke-virtual {v4, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 90
    new-instance v3, Lcom/mastermod/survey/LensOverlay$2;

    invoke-direct {v3}, Lcom/mastermod/survey/LensOverlay$2;-><init>()V

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 99
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 100
    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v2, Lcom/mastermod/survey/LensOverlay$3;

    invoke-direct {v2, v1, v0}, Lcom/mastermod/survey/LensOverlay$3;-><init>(Landroid/widget/FrameLayout;Landroid/view/WindowManager;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 134
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    .line 135
    const/high16 v3, 0x438c0000    # 280.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    const/16 v7, 0x8

    const/4 v8, -0x3

    const/4 v5, -0x2

    const/16 v6, 0x7f6

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 139
    const v3, 0x800033

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 140
    const/16 v3, 0x3c

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 141
    const/16 v3, 0x12c

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 142
    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    .line 144
    sput-object v1, Lcom/mastermod/survey/LensOverlay;->lens:Landroid/widget/FrameLayout;
    :try_end_12d
    .catchall {:try_start_0 .. :try_end_12d} :catchall_12e

    .line 147
    goto :goto_14a

    .line 145
    :catchall_12e
    move-exception v0

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062e\u0637\u0623 \u0641\u064a \u0641\u062a\u062d \u0627\u0644\u0639\u062f\u0633\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 148
    :goto_14a
    return-void
.end method

.method private static translate(Landroid/content/Context;Landroid/widget/FrameLayout;)V
    .registers 10

    .line 152
    const/4 v0, 0x2

    const/4 v1, 0x0

    :try_start_2
    new-array v2, v0, [I

    .line 153
    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 154
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    .line 155
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p1

    .line 156
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    .line 157
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v5, v5

    .line 158
    const/4 v6, 0x0

    cmpg-float v7, v4, v6

    if-lez v7, :cond_74

    cmpg-float v6, v5, v6

    if-lez v6, :cond_74

    if-lez v3, :cond_74

    if-gtz p1, :cond_33

    goto :goto_74

    .line 161
    :cond_33
    const/4 v6, 0x4

    new-array v6, v6, [F

    aget v7, v2, v1

    int-to-float v7, v7

    div-float/2addr v7, v4

    aput v7, v6, v1

    const/4 v7, 0x1

    aget v2, v2, v7

    int-to-float v2, v2

    div-float/2addr v2, v5

    aput v2, v6, v7

    int-to-float v2, v3

    div-float/2addr v2, v4

    aput v2, v6, v0

    int-to-float p1, p1

    div-float/2addr p1, v5

    const/4 v0, 0x3

    aput p1, v6, v0

    sput-object v6, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 163
    const-string p1, "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 \u0644\u062c\u0632\u0621 \u0645\u0646 \u0627\u0644\u0634\u0627\u0634\u0629. \u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627 \u0625\u0644\u0649 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0641\u0642\u0637\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0634\u0631\u062d."

    sput-object p1, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 165
    const-string p1, "\u2702\ufe0f \u062a\u0631\u062c\u0645\u0629 \u062c\u0632\u0626\u064a\u0629"

    invoke-static {p1}, Lcom/mastermod/survey/Svc;->setPendingLabel(Ljava/lang/String;)V

    .line 166
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hide()V

    .line 167
    invoke-static {}, Lcom/mastermod/survey/Svc;->triggerCapture()Z

    move-result p1

    if-eqz p1, :cond_6a

    .line 168
    const-string p1, "\u2702\ufe0f \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u062c\u0632\u0621 \u0648\u062a\u0631\u062c\u0645\u062a\u0647..."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_73

    .line 170
    :cond_6a
    const-string p1, "\u26a0\ufe0f \u0634\u063a\u0651\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0623\u0648\u0644\u064b\u0627 (\u0648\u0644\u064a\u0633 \u0641\u064a \u0648\u0636\u0639 \u0627\u0644\u0625\u062e\u0641\u0627\u0621)"

    invoke-static {p0, p1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 172
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_73
    .catchall {:try_start_2 .. :try_end_73} :catchall_75

    .line 176
    :goto_73
    goto :goto_90

    .line 159
    :cond_74
    :goto_74
    return-void

    .line 174
    :catchall_75
    move-exception p1

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062e\u0637\u0623: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 177
    :goto_90
    return-void
.end method
