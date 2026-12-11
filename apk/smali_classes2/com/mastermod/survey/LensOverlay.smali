.class public final Lcom/mastermod/survey/LensOverlay;
.super Ljava/lang/Object;
.source "LensOverlay.java"


# static fields
.field private static volatile headerH:I

.field private static volatile lastCtx:Landroid/content/Context;

.field private static volatile lastTranslation:Ljava/lang/String;

.field private static volatile lensParams:Landroid/view/WindowManager$LayoutParams;

.field private static volatile lensView:Landroid/widget/LinearLayout;

.field private static volatile pendingLens:Z

.field private static volatile resultText:Landroid/widget/TextView;

.field private static volatile resultView:Landroid/widget/LinearLayout;

.field private static volatile wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$sfgetlastTranslation()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastTranslation:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputheaderH(I)V
    .registers 1

    sput p0, Lcom/mastermod/survey/LensOverlay;->headerH:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputlastTranslation(Ljava/lang/String;)V
    .registers 1

    sput-object p0, Lcom/mastermod/survey/LensOverlay;->lastTranslation:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$smappendResult(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/LensOverlay;->appendResult(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdp(Landroid/content/Context;F)I
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smerrMessage(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->errMessage(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smshowResult(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtranslate(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/mastermod/survey/LensOverlay;->translate(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 39
    const-string v0, ""

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lastTranslation:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method private static appendResult(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 512
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    .line 513
    if-nez v0, :cond_9

    .line 514
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 515
    return-void

    .line 517
    :cond_9
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/mastermod/survey/LensOverlay$12;

    invoke-direct {v1, v0, p1}, Lcom/mastermod/survey/LensOverlay$12;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    .line 524
    goto :goto_1c

    .line 523
    :catchall_1b
    move-exception p0

    .line 525
    :goto_1c
    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 55
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 56
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 57
    invoke-static {p2, p1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 58
    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 50
    nop

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 50
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static errMessage(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 338
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 339
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 340
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 342
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 343
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0632\u0648\u062f \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 345
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 346
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0632\u0648\u062f"

    return-object p0

    .line 348
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 349
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 351
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 352
    const-string p0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u0632\u0648\u062f \u0623\u0648 \u0646\u0645\u0648\u0630\u062c \u0645\u0641\u0639\u0651\u0644 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    return-object p0

    .line 354
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    return-object p0
.end method

.method public static hide()V
    .registers 2

    .line 244
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_f

    .line 245
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 248
    :cond_f
    goto :goto_11

    .line 247
    :catchall_10
    move-exception v0

    .line 249
    :goto_11
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    .line 250
    return-void
.end method

.method public static hideResult()V
    .registers 2

    .line 529
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->resultView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_f

    .line 530
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->resultView:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 533
    :cond_f
    goto :goto_11

    .line 532
    :catchall_10
    move-exception v0

    .line 534
    :goto_11
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->resultView:Landroid/widget/LinearLayout;

    .line 535
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    .line 536
    return-void
.end method

.method public static onCaptured([B)Z
    .registers 12

    .line 292
    sget-boolean v0, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 293
    return v1

    .line 295
    :cond_6
    sput-boolean v1, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 296
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 297
    const/4 v2, 0x1

    if-nez v0, :cond_e

    .line 298
    return v2

    .line 300
    :cond_e
    if-eqz p0, :cond_47

    array-length v3, p0

    if-nez v3, :cond_14

    goto :goto_47

    .line 304
    :cond_14
    const-string v3, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026"

    invoke-static {v0, v3, v2}, Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 306
    :try_start_19
    const-string v4, "fast"

    const-string v6, "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 \u0644\u062c\u0632\u0621 \u0645\u0646 \u0634\u0627\u0634\u0629. \u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627 \u0625\u0644\u0649 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0641\u0642\u0637\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d. \u0625\u0630\u0627 \u0644\u0645 \u064a\u0643\u0646 \u0647\u0646\u0627\u0643 \u0646\u0635 \u0641\u0627\u0643\u062a\u0628: \u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635."

    const-string v8, ""

    new-instance v9, Lcom/mastermod/survey/LensOverlay$6;

    invoke-direct {v9, v0}, Lcom/mastermod/survey/LensOverlay$6;-><init>(Landroid/content/Context;)V

    new-instance v10, Lcom/mastermod/survey/LensOverlay$7;

    invoke-direct {v10, v0}, Lcom/mastermod/survey/LensOverlay$7;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    move-object v7, p0

    invoke-static/range {v4 .. v10}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_2e
    .catchall {:try_start_19 .. :try_end_2e} :catchall_2f

    .line 333
    goto :goto_46

    .line 331
    :catchall_2f
    move-exception p0

    .line 332
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u274c \u062e\u0637\u0623: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v1}, Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 334
    :goto_46
    return v2

    .line 301
    :cond_47
    :goto_47
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629 \u2014 \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    invoke-static {v0, p0, v1}, Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 302
    return v2
.end method

.method public static show(Landroid/content/Context;)V
    .registers 23

    .line 65
    move-object/from16 v7, p0

    const/4 v8, 0x1

    :try_start_3
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hide()V

    .line 66
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hideResult()V

    .line 67
    sput-object v7, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 68
    const-string v0, "window"

    invoke-virtual {v7, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 69
    if-nez v0, :cond_16

    .line 70
    return-void

    .line 73
    :cond_16
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 74
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 75
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 76
    const v2, 0x550f172a

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 77
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v7, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 78
    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v7, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, -0xdd3aa2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 79
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 80
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v9, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 83
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    const/16 v4, 0x10

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    const v4, -0x19f0e8d6

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 87
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v7, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v7, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v10, v5, v11, v12, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 89
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    const-string v6, "\u2702\ufe0f \u062d\u0631\u0651\u0643 \u0648\u0648\u0633\u0651\u0639 \u0627\u0644\u0625\u0637\u0627\u0631 \u0641\u0648\u0642 \u0627\u0644\u0646\u0635"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    const v6, -0x791054

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    const/high16 v11, 0x41380000    # 11.5f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 93
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 94
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v12, v3, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 96
    invoke-virtual {v10, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 99
    const-string v12, "\ud83d\udcf7 \u062a\u0631\u062c\u0645\u0629"

    invoke-virtual {v5, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 100
    invoke-virtual {v5, v11}, Landroid/widget/Button;->setTextSize(F)V

    .line 101
    invoke-virtual {v5, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 102
    const/4 v12, -0x1

    invoke-virtual {v5, v12}, Landroid/widget/Button;->setTextColor(I)V

    .line 103
    const v13, -0xe95cb6

    const/high16 v15, 0x41300000    # 11.0f

    invoke-static {v13, v15, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 104
    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v13, v8, v2, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 105
    new-instance v2, Lcom/mastermod/survey/LensOverlay$1;

    invoke-direct {v2, v7, v9, v10}, Lcom/mastermod/survey/LensOverlay$1;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 114
    const-string v5, "\u2715"

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 115
    invoke-virtual {v2, v11}, Landroid/widget/Button;->setTextSize(F)V

    .line 116
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 117
    const v3, -0x78e8f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 118
    const v3, 0x33f87171

    invoke-static {v3, v15, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v3, v5, v6, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 120
    new-instance v1, Lcom/mastermod/survey/LensOverlay$2;

    invoke-direct {v1}, Lcom/mastermod/survey/LensOverlay$2;-><init>()V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 129
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v7, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 130
    invoke-virtual {v10, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 138
    const v2, 0x2222c55e

    invoke-static {v2, v4, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 139
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 140
    const/high16 v2, 0x42dc0000    # 110.0f

    invoke-static {v7, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v5, v12, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 141
    invoke-static {v7, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 142
    invoke-virtual {v9, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    const-string v1, "\u2921"

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    const v1, -0x791054

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 148
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 149
    const/16 v1, 0x11

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 150
    const v1, -0x19e95cb6

    invoke-static {v1, v4, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 151
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42080000    # 34.0f

    invoke-static {v7, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v7, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 152
    const v2, 0x800005

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 153
    const/high16 v2, -0x3e000000    # -32.0f

    invoke-static {v7, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 154
    invoke-virtual {v9, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v11, Landroid/view/WindowManager$LayoutParams;

    .line 157
    const/high16 v1, 0x43a00000    # 320.0f

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v17

    const/16 v20, 0x8

    const/16 v21, -0x3

    const/16 v18, -0x2

    const/16 v19, 0x7f6

    move-object/from16 v16, v11

    invoke-direct/range {v16 .. v21}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 161
    const v1, 0x800033

    iput v1, v11, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 162
    const/16 v1, 0x32

    iput v1, v11, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 163
    const/16 v1, 0xf0

    iput v1, v11, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 166
    new-instance v1, Lcom/mastermod/survey/LensOverlay$3;

    invoke-direct {v1, v11, v0, v9}, Lcom/mastermod/survey/LensOverlay$3;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 193
    new-instance v12, Lcom/mastermod/survey/LensOverlay$4;

    move-object v1, v12

    move-object v2, v11

    move-object v3, v5

    move-object/from16 v4, p0

    move-object v5, v0

    move-object v6, v9

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/LensOverlay$4;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/widget/LinearLayout$LayoutParams;Landroid/content/Context;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 225
    invoke-interface {v0, v9, v11}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    .line 227
    sput-object v9, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    .line 228
    sput-object v11, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    .line 230
    const/high16 v0, 0x42300000    # 44.0f

    invoke-static {v7, v0}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/mastermod/survey/LensOverlay;->headerH:I

    .line 231
    new-instance v0, Lcom/mastermod/survey/LensOverlay$5;

    invoke-direct {v0, v10, v7}, Lcom/mastermod/survey/LensOverlay$5;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_1f8
    .catchall {:try_start_3 .. :try_end_1f8} :catchall_1f9

    .line 239
    goto :goto_215

    .line 237
    :catchall_1f9
    move-exception v0

    .line 238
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

    invoke-static {v7, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 240
    :goto_215
    return-void
.end method

.method private static showResult(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 23

    .line 361
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x1

    :try_start_5
    const-string v0, "window"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 362
    if-nez v0, :cond_10

    .line 363
    return-void

    .line 365
    :cond_10
    sget-object v4, Lcom/mastermod/survey/LensOverlay;->resultView:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_1e

    .line 366
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    if-eqz v0, :cond_1d

    .line 367
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    :cond_1d
    return-void

    .line 371
    :cond_1e
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 372
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 373
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 374
    const v6, -0xdf4ede0

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 375
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v1, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 376
    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v1, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    const v7, -0xdd3aa2

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 377
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 378
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v1, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v1, v8}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v1, v8}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v6, v9, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 380
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 381
    const-string v6, "\u2702\ufe0f  \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 382
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 383
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 384
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 385
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 387
    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 388
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 389
    const/high16 v8, 0x43340000    # 180.0f

    invoke-static {v1, v8}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 390
    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v1, v8}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 391
    invoke-static {v1, v8}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 392
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v8, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    invoke-virtual {v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 393
    sget-object v8, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    const v10, -0x1d1710

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 394
    sget-object v8, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 395
    sget-object v8, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 396
    sget-object v8, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 397
    sget-object v8, Lcom/mastermod/survey/LensOverlay;->resultText:Landroid/widget/TextView;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v1, v10}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v10}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v1, v10}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v1, v10}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v8, v11, v12, v13, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 398
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 400
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 401
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 403
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 404
    const-string v10, "\ud83d\udccb \u0646\u0633\u062e \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 405
    const/high16 v10, 0x41380000    # 11.5f

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 406
    invoke-virtual {v8, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 407
    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 408
    const v9, -0xe95cb6

    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {v9, v11, v1}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 409
    new-instance v9, Lcom/mastermod/survey/LensOverlay$8;

    invoke-direct {v9, v1}, Lcom/mastermod/survey/LensOverlay$8;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 420
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v9, v7, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 422
    const/high16 v14, 0x40a00000    # 5.0f

    invoke-static {v1, v14}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 423
    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 426
    const-string v9, "\u2702\ufe0f \u0645\u0646\u0637\u0642\u0629 \u0623\u062e\u0631\u0649"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 427
    invoke-virtual {v8, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 428
    invoke-virtual {v8, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 429
    const v9, -0x791054

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 430
    const v9, 0x3322c55e

    invoke-static {v9, v11, v1}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 431
    new-instance v9, Lcom/mastermod/survey/LensOverlay$9;

    invoke-direct {v9, v1}, Lcom/mastermod/survey/LensOverlay$9;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 438
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 440
    invoke-static {v1, v14}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 441
    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 443
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 444
    const-string v9, "\u2715"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 445
    invoke-virtual {v8, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 446
    invoke-virtual {v8, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 447
    const v9, -0x78e8f

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 448
    const v9, 0x33f87171

    invoke-static {v9, v11, v1}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 449
    new-instance v9, Lcom/mastermod/survey/LensOverlay$10;

    invoke-direct {v9}, Lcom/mastermod/survey/LensOverlay$10;-><init>()V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 455
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 460
    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    .line 461
    const/high16 v7, 0x43a00000    # 320.0f

    invoke-static {v1, v7}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v15

    const/16 v18, 0x8

    const/16 v19, -0x3

    const/16 v16, -0x2

    const/16 v17, 0x7f6

    move-object v14, v6

    invoke-direct/range {v14 .. v19}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 464
    const v7, 0x800033

    iput v7, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 465
    const/16 v7, 0x32

    iput v7, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 466
    const/16 v7, 0x104

    iput v7, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 469
    new-instance v7, Lcom/mastermod/survey/LensOverlay$11;

    invoke-direct {v7, v4, v0}, Lcom/mastermod/survey/LensOverlay$11;-><init>(Landroid/widget/LinearLayout;Landroid/view/WindowManager;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 496
    invoke-interface {v0, v4, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    sput-object v4, Lcom/mastermod/survey/LensOverlay;->resultView:Landroid/widget/LinearLayout;
    :try_end_1b3
    .catchall {:try_start_5 .. :try_end_1b3} :catchall_1bd

    .line 501
    const/16 v1, 0x20

    :try_start_1b5
    iput v1, v6, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 502
    invoke-interface {v0, v4, v6}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1ba
    .catchall {:try_start_1b5 .. :try_end_1ba} :catchall_1bb

    .line 504
    goto :goto_1bc

    .line 503
    :catchall_1bb
    move-exception v0

    .line 507
    :goto_1bc
    goto :goto_1d8

    .line 505
    :catchall_1bd
    move-exception v0

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u274c "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 508
    :goto_1d8
    return-void
.end method

.method private static translate(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 12

    .line 256
    const/4 p2, 0x2

    const/4 v0, 0x0

    :try_start_2
    new-array v1, p2, [I

    .line 257
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 258
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v2

    .line 259
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result p1

    .line 260
    sget v3, Lcom/mastermod/survey/LensOverlay;->headerH:I

    if-lez v3, :cond_16

    sget v3, Lcom/mastermod/survey/LensOverlay;->headerH:I

    goto :goto_1c

    :cond_16
    const/high16 v3, 0x42300000    # 44.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 261
    :goto_1c
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    .line 262
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v5, v5

    .line 263
    const/4 v6, 0x0

    cmpg-float v7, v4, v6

    if-lez v7, :cond_8f

    cmpg-float v6, v5, v6

    if-lez v6, :cond_8f

    if-lez v2, :cond_8f

    if-gt p1, v3, :cond_40

    goto :goto_8f

    .line 267
    :cond_40
    const/4 v6, 0x4

    new-array v6, v6, [F

    aget v7, v1, v0

    int-to-float v7, v7

    div-float/2addr v7, v4

    aput v7, v6, v0

    const/4 v7, 0x1

    aget v1, v1, v7

    add-int/2addr v1, v3

    .line 268
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {p0, v8}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    add-int/2addr v1, v8

    int-to-float v1, v1

    div-float/2addr v1, v5

    aput v1, v6, v7

    int-to-float v1, v2

    div-float/2addr v1, v4

    aput v1, v6, p2

    sub-int/2addr p1, v3

    .line 269
    const/high16 p2, 0x41400000    # 12.0f

    invoke-static {p0, p2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    div-float/2addr p1, v5

    const/4 p2, 0x3

    aput p1, v6, p2

    sput-object v6, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 270
    const/4 p1, 0x0

    sput-object p1, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 271
    sput-boolean v7, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 272
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hide()V

    .line 273
    invoke-static {}, Lcom/mastermod/survey/Svc;->triggerCapture()Z

    move-result p1

    if-eqz p1, :cond_83

    .line 274
    const-string p1, "\u2702\ufe0f \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u062c\u0632\u0621 \u0648\u062a\u0631\u062c\u0645\u062a\u0647\u2026"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_8e

    .line 276
    :cond_83
    sput-boolean v0, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 277
    const-string p1, "\u26a0\ufe0f \u0634\u063a\u0651\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0623\u0648\u0644\u064b\u0627 (\u0648\u0644\u064a\u0633 \u0641\u064a \u0648\u0636\u0639 \u0627\u0644\u0625\u062e\u0641\u0627\u0621)"

    invoke-static {p0, p1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 279
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_8e
    .catchall {:try_start_2 .. :try_end_8e} :catchall_90

    .line 284
    :goto_8e
    goto :goto_ad

    .line 264
    :cond_8f
    :goto_8f
    return-void

    .line 281
    :catchall_90
    move-exception p1

    .line 282
    sput-boolean v0, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 283
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 285
    :goto_ad
    return-void
.end method
