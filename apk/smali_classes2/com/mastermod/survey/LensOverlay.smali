.class public final Lcom/mastermod/survey/LensOverlay;
.super Ljava/lang/Object;
.source "LensOverlay.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final PROMPT:Ljava/lang/String; = "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 \u0644\u062c\u0632\u0621 \u0645\u0646 \u0634\u0627\u0634\u0629. \u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627 \u0625\u0644\u0649 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0641\u0642\u0637\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d. \u0625\u0630\u0627 \u0644\u0645 \u064a\u0643\u0646 \u0647\u0646\u0627\u0643 \u0646\u0635 \u0641\u0627\u0643\u062a\u0628: \u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635."

.field private static volatile baseZoneH:I

.field private static volatile headerH:I

.field private static volatile hintView:Landroid/widget/TextView;

.field private static volatile lastCtx:Landroid/content/Context;

.field private static volatile lastTranslation:Ljava/lang/String;

.field private static volatile lensParams:Landroid/view/WindowManager$LayoutParams;

.field private static volatile lensView:Landroid/widget/LinearLayout;

.field private static volatile pendingLens:Z

.field private static volatile wm:Landroid/view/WindowManager;

.field private static volatile zoneLp:Landroid/widget/LinearLayout$LayoutParams;

.field private static volatile zoneScroll:Landroid/widget/ScrollView;

.field private static volatile zoneText:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$sfgethintView()Landroid/widget/TextView;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->hintView:Landroid/widget/TextView;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetlastCtx()Landroid/content/Context;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetlastTranslation()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastTranslation:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetlensView()Landroid/widget/LinearLayout;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetzoneScroll()Landroid/widget/ScrollView;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetzoneText()Landroid/widget/TextView;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputbaseZoneH(I)V
    .registers 1

    sput p0, Lcom/mastermod/survey/LensOverlay;->baseZoneH:I

    return-void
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

.method static bridge synthetic -$$Nest$smappendZone(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->appendZone(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smbg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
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

.method static bridge synthetic -$$Nest$smfit()V
    .registers 0

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->fit()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetHint(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->setHint(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetZone(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->setZone(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtranslate(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/LensOverlay;->translate(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    .line 52
    const-string v0, ""

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lastTranslation:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    return-void
.end method

.method private static appendZone(Ljava/lang/String;)V
    .registers 3

    .line 486
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$13;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LensOverlay$13;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 498
    return-void
.end method

.method public static beforeCapture()V
    .registers 2

    .line 311
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$7;

    invoke-direct {v1}, Lcom/mastermod/survey/LensOverlay$7;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 322
    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 64
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 65
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 66
    invoke-static {p2, p1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 67
    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 59
    nop

    .line 60
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 59
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static errMessage(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 435
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 436
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 437
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 439
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 440
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0632\u0648\u062f \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 442
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 443
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0632\u0648\u062f"

    return-object p0

    .line 445
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 446
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 448
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 449
    const-string p0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u0632\u0648\u062f \u0623\u0648 \u0646\u0645\u0648\u0630\u062c \u0645\u0641\u0639\u0651\u0644 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    return-object p0

    .line 451
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    return-object p0
.end method

.method private static fit()V
    .registers 4

    .line 503
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 504
    if-eqz v0, :cond_7c

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    if-eqz v1, :cond_7c

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    if-eqz v1, :cond_7c

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_7c

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_7c

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v1, :cond_7c

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-nez v1, :cond_1d

    goto :goto_7c

    .line 508
    :cond_1d
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getWidth()I

    move-result v1

    .line 509
    if-gtz v1, :cond_30

    .line 510
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    .line 512
    :cond_30
    sget-object v2, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    .line 513
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 514
    const/4 v3, 0x0

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 512
    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->measure(II)V

    .line 515
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    .line 516
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v3, 0x43200000    # 160.0f

    invoke-static {v0, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v2, v0

    .line 517
    sget v0, Lcom/mastermod/survey/LensOverlay;->baseZoneH:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 518
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    iget v1, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq v0, v1, :cond_7b

    .line 519
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 520
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    sget-object v2, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_7b
    .catchall {:try_start_0 .. :try_end_7b} :catchall_7d

    .line 523
    :cond_7b
    goto :goto_7e

    .line 506
    :cond_7c
    :goto_7c
    return-void

    .line 522
    :catchall_7d
    move-exception v0

    .line 524
    :goto_7e
    return-void
.end method

.method public static hide()V
    .registers 2

    .line 290
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_f

    .line 291
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 294
    :cond_f
    goto :goto_11

    .line 293
    :catchall_10
    move-exception v0

    .line 295
    :goto_11
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    .line 296
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    .line 297
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    .line 298
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    .line 299
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    .line 300
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->hintView:Landroid/widget/TextView;

    .line 301
    return-void
.end method

.method public static hideResult()V
    .registers 0

    .line 305
    return-void
.end method

.method public static onCaptured([B)Z
    .registers 11

    .line 385
    sget-boolean v0, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 386
    return v1

    .line 388
    :cond_6
    sput-boolean v1, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 389
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 390
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->restoreVisible()V

    .line 391
    const/4 v2, 0x1

    if-eqz v0, :cond_5f

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_15

    goto :goto_5f

    .line 394
    :cond_15
    if-eqz p0, :cond_56

    array-length v0, p0

    if-nez v0, :cond_1b

    goto :goto_56

    .line 399
    :cond_1b
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026"

    invoke-static {v0}, Lcom/mastermod/survey/LensOverlay;->setZone(Ljava/lang/String;)V

    .line 400
    new-array v0, v2, [Z

    aput-boolean v2, v0, v1

    .line 402
    :try_start_24
    const-string v3, "fast"

    const-string v5, "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 \u0644\u062c\u0632\u0621 \u0645\u0646 \u0634\u0627\u0634\u0629. \u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627 \u0625\u0644\u0649 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0641\u0642\u0637\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d. \u0625\u0630\u0627 \u0644\u0645 \u064a\u0643\u0646 \u0647\u0646\u0627\u0643 \u0646\u0635 \u0641\u0627\u0643\u062a\u0628: \u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635."

    const-string v7, ""

    new-instance v8, Lcom/mastermod/survey/LensOverlay$9;

    invoke-direct {v8, v0}, Lcom/mastermod/survey/LensOverlay$9;-><init>([Z)V

    new-instance v9, Lcom/mastermod/survey/LensOverlay$10;

    invoke-direct {v9}, Lcom/mastermod/survey/LensOverlay$10;-><init>()V

    const/4 v4, 0x0

    move-object v6, p0

    invoke-static/range {v3 .. v9}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_39
    .catchall {:try_start_24 .. :try_end_39} :catchall_3a

    .line 430
    goto :goto_55

    .line 428
    :catchall_3a
    move-exception p0

    .line 429
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u274c \u062e\u0637\u0623: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->setZone(Ljava/lang/String;)V

    .line 431
    :goto_55
    return v2

    .line 395
    :cond_56
    :goto_56
    const/4 p0, 0x0

    sput-object p0, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 396
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629 \u2014 \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->setZone(Ljava/lang/String;)V

    .line 397
    return v2

    .line 392
    :cond_5f
    :goto_5f
    return v2
.end method

.method private static restoreVisible()V
    .registers 2

    .line 325
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$8;

    invoke-direct {v1}, Lcom/mastermod/survey/LensOverlay$8;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 336
    return-void
.end method

.method private static setHint(Ljava/lang/String;)V
    .registers 3

    .line 457
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$11;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LensOverlay$11;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 465
    return-void
.end method

.method private static setZone(Ljava/lang/String;)V
    .registers 3

    .line 468
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$12;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LensOverlay$12;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 483
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .registers 23

    .line 74
    move-object/from16 v7, p0

    const/4 v8, 0x1

    :try_start_3
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hide()V

    .line 75
    sput-object v7, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 76
    const-string v0, "window"

    invoke-virtual {v7, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 77
    if-nez v0, :cond_13

    .line 78
    return-void

    .line 81
    :cond_13
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 82
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 84
    const v2, 0x550f172a

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 85
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v7, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 86
    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v7, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, -0xdd3aa2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 87
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 88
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

    .line 91
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 92
    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 93
    const/16 v4, 0x10

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 94
    const v4, -0x19f0e8d6

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 95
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

    .line 97
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 98
    const-string v6, "\u2702\ufe0f \u062d\u0631\u0651\u0643 \u0648\u0648\u0633\u0651\u0639 \u0627\u0644\u0625\u0637\u0627\u0631 \u0641\u0648\u0642 \u0627\u0644\u0646\u0635"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    const v6, -0x791054

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 100
    const/high16 v11, 0x41380000    # 11.5f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 101
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 102
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 103
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v12, v3, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 105
    invoke-virtual {v10, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    sput-object v5, Lcom/mastermod/survey/LensOverlay;->hintView:Landroid/widget/TextView;

    .line 108
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 109
    const-string v12, "\ud83d\udcf7 \u062a\u0631\u062c\u0645\u0629"

    invoke-virtual {v5, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 110
    invoke-virtual {v5, v11}, Landroid/widget/Button;->setTextSize(F)V

    .line 111
    invoke-virtual {v5, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 112
    const/4 v12, -0x1

    invoke-virtual {v5, v12}, Landroid/widget/Button;->setTextColor(I)V

    .line 113
    const v13, -0xe95cb6

    const/high16 v15, 0x41300000    # 11.0f

    invoke-static {v13, v15, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 114
    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v13, v8, v2, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 115
    new-instance v2, Lcom/mastermod/survey/LensOverlay$1;

    invoke-direct {v2, v7, v9}, Lcom/mastermod/survey/LensOverlay$1;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 124
    const-string v5, "\ud83d\udccb"

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 125
    invoke-virtual {v2, v11}, Landroid/widget/Button;->setTextSize(F)V

    .line 126
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 127
    invoke-virtual {v2, v12}, Landroid/widget/Button;->setTextColor(I)V

    .line 128
    const v5, 0x3322c55e

    invoke-static {v5, v15, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 129
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v7, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v7, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v6, v8, v13, v5}, Landroid/widget/Button;->setPadding(IIII)V

    .line 130
    new-instance v5, Lcom/mastermod/survey/LensOverlay$2;

    invoke-direct {v5, v7}, Lcom/mastermod/survey/LensOverlay$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 144
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v7, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 145
    invoke-virtual {v10, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 148
    const-string v5, "\u2715"

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 149
    invoke-virtual {v2, v11}, Landroid/widget/Button;->setTextSize(F)V

    .line 150
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 151
    const v3, -0x78e8f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 152
    const v3, 0x33f87171

    invoke-static {v3, v15, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v2, v3, v5, v8, v11}, Landroid/widget/Button;->setPadding(IIII)V

    .line 154
    new-instance v3, Lcom/mastermod/survey/LensOverlay$3;

    invoke-direct {v3}, Lcom/mastermod/survey/LensOverlay$3;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 163
    invoke-static {v7, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 164
    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 172
    const v3, 0x2222c55e

    invoke-static {v3, v4, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 173
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 174
    const v5, -0x1d1710

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 176
    const v5, 0x800003

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 177
    const/4 v5, 0x2

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 178
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v7, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v7, v5}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v3, v8, v11, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 179
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v12, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 182
    const/high16 v1, 0x42dc0000    # 110.0f

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v5, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 183
    invoke-static {v7, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 184
    invoke-virtual {v9, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    sput-object v5, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    .line 186
    sput-object v2, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    .line 187
    sput-object v3, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    .line 188
    iget v1, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    sput v1, Lcom/mastermod/survey/LensOverlay;->baseZoneH:I

    .line 191
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 192
    const-string v1, "\u2921"

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    const v1, -0x791054

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 194
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 195
    const/16 v1, 0x11

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 196
    const v1, -0x19e95cb6

    invoke-static {v1, v4, v7}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 197
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42080000    # 34.0f

    invoke-static {v7, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v7, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 198
    const v2, 0x800005

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 199
    const/high16 v2, -0x3e000000    # -32.0f

    invoke-static {v7, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 200
    invoke-virtual {v9, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance v11, Landroid/view/WindowManager$LayoutParams;

    .line 203
    const/high16 v1, 0x43a00000    # 320.0f

    invoke-static {v7, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v17

    const/16 v20, 0x8

    const/16 v21, -0x3

    const/16 v18, -0x2

    const/16 v19, 0x7f6

    move-object/from16 v16, v11

    invoke-direct/range {v16 .. v21}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 207
    const v1, 0x800033

    iput v1, v11, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 208
    const/16 v1, 0x32

    iput v1, v11, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 209
    const/16 v1, 0xf0

    iput v1, v11, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 212
    new-instance v1, Lcom/mastermod/survey/LensOverlay$4;

    invoke-direct {v1, v11, v0, v9}, Lcom/mastermod/survey/LensOverlay$4;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 239
    new-instance v12, Lcom/mastermod/survey/LensOverlay$5;

    move-object v1, v12

    move-object v2, v11

    move-object v3, v5

    move-object/from16 v4, p0

    move-object v5, v0

    move-object v6, v9

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/LensOverlay$5;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/widget/LinearLayout$LayoutParams;Landroid/content/Context;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 272
    invoke-interface {v0, v9, v11}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    .line 274
    sput-object v9, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    .line 275
    sput-object v11, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    .line 276
    const/high16 v0, 0x42300000    # 44.0f

    invoke-static {v7, v0}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/mastermod/survey/LensOverlay;->headerH:I

    .line 277
    new-instance v0, Lcom/mastermod/survey/LensOverlay$6;

    invoke-direct {v0, v10, v7}, Lcom/mastermod/survey/LensOverlay$6;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_283
    .catchall {:try_start_3 .. :try_end_283} :catchall_284

    .line 285
    goto :goto_2a4

    .line 283
    :catchall_284
    move-exception v0

    .line 284
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062e\u0637\u0623 \u0641\u064a \u0641\u062a\u062d \u0627\u0644\u0639\u062f\u0633\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v7, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 286
    :goto_2a4
    return-void
.end method

.method private static translate(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 15

    .line 340
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_3
    new-array v3, v0, [I

    .line 341
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 342
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v4

    .line 343
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v5

    .line 344
    sget v6, Lcom/mastermod/survey/LensOverlay;->headerH:I

    if-lez v6, :cond_17

    sget v6, Lcom/mastermod/survey/LensOverlay;->headerH:I

    goto :goto_1d

    :cond_17
    const/high16 v6, 0x42300000    # 44.0f

    invoke-static {p0, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 345
    :goto_1d
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v7, v7

    .line 346
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v8, v8

    .line 347
    const/4 v9, 0x0

    cmpg-float v10, v7, v9

    if-lez v10, :cond_a4

    cmpg-float v9, v8, v9

    if-lez v9, :cond_a4

    if-lez v4, :cond_a4

    if-gt v5, v6, :cond_41

    goto :goto_a4

    .line 351
    :cond_41
    const/4 v9, 0x4

    new-array v10, v9, [F

    aget v11, v3, v2

    int-to-float v11, v11

    div-float/2addr v11, v7

    aput v11, v10, v2

    const/4 v11, 0x1

    aget v3, v3, v11

    add-int/2addr v3, v6

    .line 352
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {p0, v12}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v12

    add-int/2addr v3, v12

    int-to-float v3, v3

    div-float/2addr v3, v8

    aput v3, v10, v11

    int-to-float v3, v4

    div-float/2addr v3, v7

    aput v3, v10, v0

    sub-int/2addr v5, v6

    .line 353
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v5, v0

    int-to-float v0, v5

    div-float/2addr v0, v8

    const/4 v3, 0x3

    aput v0, v10, v3

    sput-object v10, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 354
    sput-object v1, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 355
    sput-boolean v11, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 356
    const-string v0, "\u2702\ufe0f \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u062c\u0632\u0621 \u0648\u062a\u0631\u062c\u0645\u062a\u0647\u2026"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 358
    nop

    .line 359
    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 360
    invoke-virtual {p1, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 361
    invoke-static {}, Lcom/mastermod/survey/Svc;->triggerCapture()Z

    move-result v0

    .line 362
    if-nez v0, :cond_8e

    .line 363
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_8e

    .line 359
    :cond_8d
    move v0, v2

    .line 366
    :cond_8e
    :goto_8e
    if-nez v0, :cond_a3

    invoke-static {p0}, Lcom/mastermod/survey/CaptureService;->request(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_a3

    .line 367
    sput-boolean v2, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 368
    sput-object v1, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 369
    const-string p1, "\u26a0\ufe0f \u062a\u0639\u0630\u0651\u0631 \u0628\u062f\u0621 \u0627\u0644\u0627\u0644\u062a\u0642\u0627\u0637"

    invoke-static {p0, p1, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_a3
    .catchall {:try_start_3 .. :try_end_a3} :catchall_a5

    .line 376
    :cond_a3
    goto :goto_cb

    .line 348
    :cond_a4
    :goto_a4
    return-void

    .line 371
    :catchall_a5
    move-exception p1

    .line 372
    sput-boolean v2, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 373
    sput-object v1, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 374
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->restoreVisible()V

    .line 375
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

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 377
    :goto_cb
    return-void
.end method
