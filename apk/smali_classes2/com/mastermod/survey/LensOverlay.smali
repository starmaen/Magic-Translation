.class public final Lcom/mastermod/survey/LensOverlay;
.super Ljava/lang/Object;
.source "LensOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/LensOverlay$DragMove;,
        Lcom/mastermod/survey/LensOverlay$ResizeDrag;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final PROMPT:Ljava/lang/String; = "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 \u0644\u062c\u0632\u0621 \u0645\u0646 \u0634\u0627\u0634\u0629. \u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627 \u0625\u0644\u0649 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0641\u0642\u0637\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d. \u0625\u0630\u0627 \u0644\u0645 \u064a\u0643\u0646 \u0647\u0646\u0627\u0643 \u0646\u0635 \u0641\u0627\u0643\u062a\u0628: \u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635."

.field private static volatile baseZoneH:I

.field private static volatile collapsed:Z

.field private static volatile headerH:I

.field private static volatile hintView:Landroid/widget/TextView;

.field private static volatile lastCtx:Landroid/content/Context;

.field private static volatile lastTranslation:Ljava/lang/String;

.field private static volatile lensParams:Landroid/view/WindowManager$LayoutParams;

.field private static volatile lensView:Landroid/widget/LinearLayout;

.field private static volatile pendingLens:Z

.field private static volatile tabParams:Landroid/view/WindowManager$LayoutParams;

.field private static volatile tabView:Landroid/view/View;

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

.method static bridge synthetic -$$Nest$sfgettabParams()Landroid/view/WindowManager$LayoutParams;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->tabParams:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgettabView()Landroid/view/View;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetwm()Landroid/view/WindowManager;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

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

.method static bridge synthetic -$$Nest$smcollapse()V
    .registers 0

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->collapse()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdp(Landroid/content/Context;F)I
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdpStatic(Landroid/content/Context;F)I
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/LensOverlay;->dpStatic(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smerrMessage(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->errMessage(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smexpand()V
    .registers 0

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->expand()V

    return-void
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

    .line 55
    const-string v0, ""

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lastTranslation:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    return-void
.end method

.method private static appendZone(Ljava/lang/String;)V
    .registers 3

    .line 619
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$14;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LensOverlay$14;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 631
    return-void
.end method

.method public static beforeCapture()V
    .registers 2

    .line 444
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$8;

    invoke-direct {v1}, Lcom/mastermod/survey/LensOverlay$8;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 455
    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 67
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 68
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 69
    invoke-static {p2, p1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 70
    return-object v0
.end method

.method private static buildTab(Landroid/content/Context;)Landroid/view/View;
    .registers 7

    .line 375
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 376
    const-string v1, "\u25c0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 378
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 379
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 380
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 381
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 382
    const v2, -0xe95cb6

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 383
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    .line 384
    const/16 v3, 0x8

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v2, v3, v4

    const/4 v4, 0x1

    aput v2, v3, v4

    const/4 v4, 0x2

    const/4 v5, 0x0

    aput v5, v3, v4

    const/4 v4, 0x3

    aput v5, v3, v4

    const/4 v4, 0x4

    aput v5, v3, v4

    const/4 v4, 0x5

    aput v5, v3, v4

    const/4 v4, 0x6

    aput v2, v3, v4

    const/4 v4, 0x7

    aput v2, v3, v4

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 385
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 386
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setElevation(F)V

    .line 387
    const/high16 v1, 0x42b00000    # 88.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 388
    new-instance v2, Lcom/mastermod/survey/LensOverlay$7;

    invoke-direct {v2, p0, v1}, Lcom/mastermod/survey/LensOverlay$7;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 433
    return-object v0
.end method

.method private static collapse()V
    .registers 8

    .line 320
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 321
    if-eqz v0, :cond_6b

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_6b

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_6c

    if-nez v1, :cond_d

    goto :goto_6b

    .line 325
    :cond_d
    :try_start_d
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v2, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_15

    .line 327
    goto :goto_16

    .line 326
    :catchall_15
    move-exception v1

    .line 328
    :goto_16
    :try_start_16
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    if-nez v1, :cond_20

    .line 329
    invoke-static {v0}, Lcom/mastermod/survey/LensOverlay;->buildTab(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    sput-object v1, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    .line 331
    :cond_20
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->tabParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v1, :cond_5c

    .line 332
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    .line 333
    const/high16 v2, 0x41d00000    # 26.0f

    invoke-static {v0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v2, 0x42b00000    # 88.0f

    invoke-static {v0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    const/16 v6, 0x8

    const/4 v7, -0x3

    const/16 v5, 0x7f6

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 337
    const/16 v2, 0x35

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 338
    const/4 v2, 0x0

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 339
    const/high16 v2, 0x42a00000    # 80.0f

    invoke-static {v0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 340
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v0, v0, 0x3

    .line 339
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 341
    sput-object v1, Lcom/mastermod/survey/LensOverlay;->tabParams:Landroid/view/WindowManager$LayoutParams;
    :try_end_5c
    .catchall {:try_start_16 .. :try_end_5c} :catchall_6c

    .line 344
    :cond_5c
    :try_start_5c
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    sget-object v2, Lcom/mastermod/survey/LensOverlay;->tabParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_65
    .catchall {:try_start_5c .. :try_end_65} :catchall_66

    .line 346
    goto :goto_67

    .line 345
    :catchall_66
    move-exception v0

    .line 347
    :goto_67
    const/4 v0, 0x1

    :try_start_68
    sput-boolean v0, Lcom/mastermod/survey/LensOverlay;->collapsed:Z
    :try_end_6a
    .catchall {:try_start_68 .. :try_end_6a} :catchall_6c

    .line 349
    goto :goto_6d

    .line 322
    :cond_6b
    :goto_6b
    return-void

    .line 348
    :catchall_6c
    move-exception v0

    .line 350
    :goto_6d
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 62
    nop

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 62
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static dpStatic(Landroid/content/Context;F)I
    .registers 3

    .line 776
    nop

    .line 777
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 776
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static errMessage(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 568
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 569
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 570
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 572
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 573
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0632\u0648\u062f \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 575
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 576
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0632\u0648\u062f"

    return-object p0

    .line 578
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 579
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 581
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 582
    const-string p0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u0632\u0648\u062f \u0623\u0648 \u0646\u0645\u0648\u0630\u062c \u0645\u0641\u0639\u0651\u0644 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    return-object p0

    .line 584
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    return-object p0
.end method

.method private static expand()V
    .registers 4

    .line 355
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_d

    goto :goto_2e

    .line 358
    :cond_d
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_2f

    if-eqz v0, :cond_1a

    .line 360
    :try_start_11
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_19

    .line 362
    goto :goto_1a

    .line 361
    :catchall_19
    move-exception v0

    .line 365
    :cond_1a
    :goto_1a
    const/4 v0, 0x0

    :try_start_1b
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 366
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v2, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    sget-object v3, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_29
    .catchall {:try_start_1b .. :try_end_29} :catchall_2a

    .line 368
    goto :goto_2b

    .line 367
    :catchall_2a
    move-exception v1

    .line 369
    :goto_2b
    :try_start_2b
    sput-boolean v0, Lcom/mastermod/survey/LensOverlay;->collapsed:Z
    :try_end_2d
    .catchall {:try_start_2b .. :try_end_2d} :catchall_2f

    .line 371
    goto :goto_30

    .line 356
    :cond_2e
    :goto_2e
    return-void

    .line 370
    :catchall_2f
    move-exception v0

    .line 372
    :goto_30
    return-void
.end method

.method private static fit()V
    .registers 4

    .line 783
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 784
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

    .line 788
    :cond_1d
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getWidth()I

    move-result v1

    .line 789
    if-gtz v1, :cond_30

    .line 790
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    .line 792
    :cond_30
    sget-object v2, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    .line 793
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 794
    const/4 v3, 0x0

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 792
    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->measure(II)V

    .line 795
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v0, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    .line 796
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v3, 0x43200000    # 160.0f

    invoke-static {v0, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v2, v0

    .line 797
    sget v0, Lcom/mastermod/survey/LensOverlay;->baseZoneH:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 798
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    iget v1, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq v0, v1, :cond_7b

    .line 799
    sget-object v1, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 800
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    sget-object v2, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_7b
    .catchall {:try_start_0 .. :try_end_7b} :catchall_7d

    .line 803
    :cond_7b
    goto :goto_7e

    .line 786
    :cond_7c
    :goto_7c
    return-void

    .line 802
    :catchall_7d
    move-exception v0

    .line 804
    :goto_7e
    return-void
.end method

.method public static hide()V
    .registers 2

    .line 293
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_f

    .line 294
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 297
    :cond_f
    goto :goto_11

    .line 296
    :catchall_10
    move-exception v0

    .line 299
    :goto_11
    :try_start_11
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_20

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    if-eqz v0, :cond_20

    .line 300
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_21

    .line 303
    :cond_20
    goto :goto_22

    .line 302
    :catchall_21
    move-exception v0

    .line 304
    :goto_22
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    .line 305
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    .line 306
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    .line 307
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->tabParams:Landroid/view/WindowManager$LayoutParams;

    .line 308
    const/4 v1, 0x0

    sput-boolean v1, Lcom/mastermod/survey/LensOverlay;->collapsed:Z

    .line 309
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    .line 310
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    .line 311
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    .line 312
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->hintView:Landroid/widget/TextView;

    .line 313
    return-void
.end method

.method public static hideResult()V
    .registers 0

    .line 438
    return-void
.end method

.method public static onCaptured([B)Z
    .registers 11

    .line 518
    sget-boolean v0, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 519
    return v1

    .line 521
    :cond_6
    sput-boolean v1, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 522
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 523
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->restoreVisible()V

    .line 524
    const/4 v2, 0x1

    if-eqz v0, :cond_5f

    sget-object v0, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_15

    goto :goto_5f

    .line 527
    :cond_15
    if-eqz p0, :cond_56

    array-length v0, p0

    if-nez v0, :cond_1b

    goto :goto_56

    .line 532
    :cond_1b
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026"

    invoke-static {v0}, Lcom/mastermod/survey/LensOverlay;->setZone(Ljava/lang/String;)V

    .line 533
    new-array v0, v2, [Z

    aput-boolean v2, v0, v1

    .line 535
    :try_start_24
    const-string v3, "fast"

    const-string v5, "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 \u0644\u062c\u0632\u0621 \u0645\u0646 \u0634\u0627\u0634\u0629. \u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627 \u0625\u0644\u0649 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0641\u0642\u0637\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d. \u0625\u0630\u0627 \u0644\u0645 \u064a\u0643\u0646 \u0647\u0646\u0627\u0643 \u0646\u0635 \u0641\u0627\u0643\u062a\u0628: \u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635."

    const-string v7, ""

    new-instance v8, Lcom/mastermod/survey/LensOverlay$10;

    invoke-direct {v8, v0}, Lcom/mastermod/survey/LensOverlay$10;-><init>([Z)V

    new-instance v9, Lcom/mastermod/survey/LensOverlay$11;

    invoke-direct {v9}, Lcom/mastermod/survey/LensOverlay$11;-><init>()V

    const/4 v4, 0x0

    move-object v6, p0

    invoke-static/range {v3 .. v9}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_39
    .catchall {:try_start_24 .. :try_end_39} :catchall_3a

    .line 563
    goto :goto_55

    .line 561
    :catchall_3a
    move-exception p0

    .line 562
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

    .line 564
    :goto_55
    return v2

    .line 528
    :cond_56
    :goto_56
    const/4 p0, 0x0

    sput-object p0, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 529
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629 \u2014 \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    invoke-static {p0}, Lcom/mastermod/survey/LensOverlay;->setZone(Ljava/lang/String;)V

    .line 530
    return v2

    .line 525
    :cond_5f
    :goto_5f
    return v2
.end method

.method private static restoreVisible()V
    .registers 2

    .line 458
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$9;

    invoke-direct {v1}, Lcom/mastermod/survey/LensOverlay$9;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 469
    return-void
.end method

.method private static setHint(Ljava/lang/String;)V
    .registers 3

    .line 590
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$12;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LensOverlay$12;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 598
    return-void
.end method

.method private static setZone(Ljava/lang/String;)V
    .registers 3

    .line 601
    sget-object v0, Lcom/mastermod/survey/LensOverlay;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LensOverlay$13;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LensOverlay$13;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 616
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .registers 23

    .line 77
    move-object/from16 v8, p0

    const/4 v9, 0x1

    :try_start_3
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hide()V

    .line 78
    sput-object v8, Lcom/mastermod/survey/LensOverlay;->lastCtx:Landroid/content/Context;

    .line 79
    const-string v0, "window"

    invoke-virtual {v8, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 80
    if-nez v0, :cond_13

    .line 81
    return-void

    .line 84
    :cond_13
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 87
    const v2, 0x550f172a

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 88
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v8, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 89
    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v8, v3}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    const v5, -0xdd3aa2

    invoke-virtual {v1, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 90
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 91
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v10, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 94
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    const/16 v4, 0x10

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 97
    const v4, -0x19f0e8d6

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v8, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v8, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v11, v5, v7, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 100
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 101
    const-string v7, "\u2702\ufe0f \u062d\u0631\u0651\u0643 \u0648\u0648\u0633\u0651\u0639 \u0627\u0644\u0625\u0637\u0627\u0631 \u0641\u0648\u0642 \u0627\u0644\u0646\u0635"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    const v7, -0x791054

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    const/high16 v13, 0x41380000    # 11.5f

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 105
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 106
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v14, v12, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 108
    invoke-virtual {v11, v5, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    sput-object v5, Lcom/mastermod/survey/LensOverlay;->hintView:Landroid/widget/TextView;

    .line 111
    new-instance v14, Landroid/widget/Button;

    invoke-direct {v14, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 112
    const-string v3, "\ud83d\udcf7 \u062a\u0631\u062c\u0645\u0629"

    invoke-virtual {v14, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 113
    invoke-virtual {v14, v13}, Landroid/widget/Button;->setTextSize(F)V

    .line 114
    invoke-virtual {v14, v12}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 115
    const/4 v3, -0x1

    invoke-virtual {v14, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 116
    const v6, -0xe95cb6

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v6, v2, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 117
    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v14, v6, v7, v15, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 118
    new-instance v4, Lcom/mastermod/survey/LensOverlay$1;

    invoke-direct {v4, v8, v10}, Lcom/mastermod/survey/LensOverlay$1;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-virtual {v14, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 127
    const-string v6, "\ud83d\udccb"

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 128
    invoke-virtual {v4, v13}, Landroid/widget/Button;->setTextSize(F)V

    .line 129
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 130
    invoke-virtual {v4, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 131
    const v6, 0x3322c55e

    invoke-static {v6, v2, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 132
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v8, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v8, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v7, v14, v15, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 133
    new-instance v6, Lcom/mastermod/survey/LensOverlay$2;

    invoke-direct {v6, v8}, Lcom/mastermod/survey/LensOverlay$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 147
    const/high16 v7, 0x40a00000    # 5.0f

    invoke-static {v8, v7}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 148
    invoke-virtual {v11, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 151
    const-string v6, "\u2014"

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 152
    invoke-virtual {v4, v13}, Landroid/widget/Button;->setTextSize(F)V

    .line 153
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 154
    const v6, -0x1d1710

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 155
    const v14, 0x33ffffff

    invoke-static {v14, v2, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v4, v14}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 156
    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v8, v14}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v8, v14}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v4, v15, v6, v3, v14}, Landroid/widget/Button;->setPadding(IIII)V

    .line 157
    new-instance v3, Lcom/mastermod/survey/LensOverlay$3;

    invoke-direct {v3}, Lcom/mastermod/survey/LensOverlay$3;-><init>()V

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 166
    invoke-static {v8, v7}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 167
    invoke-virtual {v11, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 170
    const-string v4, "\u2715"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 171
    invoke-virtual {v3, v13}, Landroid/widget/Button;->setTextSize(F)V

    .line 172
    invoke-virtual {v3, v12}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 173
    const v4, -0x78e8f

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 174
    const v4, 0x33f87171

    invoke-static {v4, v2, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v8, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v8, v2}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v3, v4, v6, v13, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 176
    new-instance v2, Lcom/mastermod/survey/LensOverlay$4;

    invoke-direct {v2}, Lcom/mastermod/survey/LensOverlay$4;-><init>()V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 185
    invoke-static {v8, v7}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 186
    invoke-virtual {v11, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 194
    const v3, 0x2222c55e

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 195
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 196
    const v4, -0x1d1710

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 198
    const v4, 0x800003

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 199
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 200
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v3, v6, v13, v14, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 201
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 205
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 206
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    .line 207
    const/high16 v4, 0x42dc0000    # 110.0f

    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v13, v12, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 208
    invoke-static {v8, v7}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 209
    invoke-virtual {v1, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 212
    const-string v4, "\u22ee"

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    const v4, -0x791054

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 214
    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 215
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 216
    const/16 v4, 0x11

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 217
    const v6, -0x19e95cb6

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v6, v15, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 218
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 219
    const/high16 v15, 0x41900000    # 18.0f

    invoke-static {v8, v15}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v15

    const/4 v12, -0x1

    invoke-direct {v6, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 220
    invoke-static {v8, v7}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 221
    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v8, v7}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 222
    invoke-virtual {v1, v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    sput-object v13, Lcom/mastermod/survey/LensOverlay;->zoneLp:Landroid/widget/LinearLayout$LayoutParams;

    .line 227
    sput-object v2, Lcom/mastermod/survey/LensOverlay;->zoneScroll:Landroid/widget/ScrollView;

    .line 228
    sput-object v3, Lcom/mastermod/survey/LensOverlay;->zoneText:Landroid/widget/TextView;

    .line 229
    iget v1, v13, Landroid/widget/LinearLayout$LayoutParams;->height:I

    sput v1, Lcom/mastermod/survey/LensOverlay;->baseZoneH:I

    .line 232
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 233
    const-string v1, "\u2195"

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    const v1, -0x791054

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 235
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 236
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 237
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 238
    const v1, -0x77e95cb6

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v1, v4, v8}, Lcom/mastermod/survey/LensOverlay;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 239
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 240
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 241
    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v8, v4}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 242
    invoke-virtual {v10, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    new-instance v12, Landroid/view/WindowManager$LayoutParams;

    .line 245
    const/high16 v1, 0x43a00000    # 320.0f

    invoke-static {v8, v1}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v17

    const/16 v20, 0x108

    const/16 v21, -0x3

    const/16 v18, -0x2

    const/16 v19, 0x7f6

    move-object/from16 v16, v12

    invoke-direct/range {v16 .. v21}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 250
    const v1, 0x800033

    iput v1, v12, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 251
    const/16 v1, 0x32

    iput v1, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 252
    const/16 v1, 0xf0

    iput v1, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 255
    new-instance v1, Lcom/mastermod/survey/LensOverlay$DragMove;

    invoke-direct {v1, v8, v10, v0, v12}, Lcom/mastermod/survey/LensOverlay$DragMove;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V

    .line 256
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 257
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 258
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 259
    new-instance v4, Lcom/mastermod/survey/LensOverlay$5;

    invoke-direct {v4, v3, v1}, Lcom/mastermod/survey/LensOverlay$5;-><init>(Landroid/widget/TextView;Lcom/mastermod/survey/LensOverlay$DragMove;)V

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 269
    new-instance v15, Lcom/mastermod/survey/LensOverlay$ResizeDrag;

    const/4 v7, 0x1

    move-object v1, v15

    move-object/from16 v2, p0

    move-object v3, v10

    move-object v4, v0

    move-object v5, v12

    move-object v6, v13

    invoke-direct/range {v1 .. v7}, Lcom/mastermod/survey/LensOverlay$ResizeDrag;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;Landroid/widget/LinearLayout$LayoutParams;I)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 270
    new-instance v14, Lcom/mastermod/survey/LensOverlay$ResizeDrag;

    const/4 v7, 0x2

    move-object v1, v14

    move-object/from16 v2, p0

    move-object v3, v10

    move-object v4, v0

    move-object v5, v12

    move-object v6, v13

    invoke-direct/range {v1 .. v7}, Lcom/mastermod/survey/LensOverlay$ResizeDrag;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;Landroid/widget/LinearLayout$LayoutParams;I)V

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 272
    invoke-interface {v0, v10, v12}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->wm:Landroid/view/WindowManager;

    .line 274
    sput-object v10, Lcom/mastermod/survey/LensOverlay;->lensView:Landroid/widget/LinearLayout;

    .line 275
    sput-object v12, Lcom/mastermod/survey/LensOverlay;->lensParams:Landroid/view/WindowManager$LayoutParams;

    .line 276
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/LensOverlay;->tabView:Landroid/view/View;

    .line 277
    sput-object v0, Lcom/mastermod/survey/LensOverlay;->tabParams:Landroid/view/WindowManager$LayoutParams;

    .line 278
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mastermod/survey/LensOverlay;->collapsed:Z

    .line 279
    const/high16 v0, 0x42300000    # 44.0f

    invoke-static {v8, v0}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/mastermod/survey/LensOverlay;->headerH:I

    .line 280
    new-instance v0, Lcom/mastermod/survey/LensOverlay$6;

    invoke-direct {v0, v11, v8}, Lcom/mastermod/survey/LensOverlay$6;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_351
    .catchall {:try_start_3 .. :try_end_351} :catchall_352

    .line 288
    goto :goto_372

    .line 286
    :catchall_352
    move-exception v0

    .line 287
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

    invoke-static {v8, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 289
    :goto_372
    return-void
.end method

.method private static translate(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 15

    .line 473
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_3
    new-array v3, v0, [I

    .line 474
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 475
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v4

    .line 476
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v5

    .line 477
    sget v6, Lcom/mastermod/survey/LensOverlay;->headerH:I

    if-lez v6, :cond_17

    sget v6, Lcom/mastermod/survey/LensOverlay;->headerH:I

    goto :goto_1d

    :cond_17
    const/high16 v6, 0x42300000    # 44.0f

    invoke-static {p0, v6}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 478
    :goto_1d
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v7, v7

    .line 479
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v8, v8

    .line 480
    const/4 v9, 0x0

    cmpg-float v10, v7, v9

    if-lez v10, :cond_a4

    cmpg-float v9, v8, v9

    if-lez v9, :cond_a4

    if-lez v4, :cond_a4

    if-gt v5, v6, :cond_41

    goto :goto_a4

    .line 484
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

    .line 485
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

    .line 486
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lcom/mastermod/survey/LensOverlay;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v5, v0

    int-to-float v0, v5

    div-float/2addr v0, v8

    const/4 v3, 0x3

    aput v0, v10, v3

    sput-object v10, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 487
    sput-object v1, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 488
    sput-boolean v11, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 489
    const-string v0, "\u2702\ufe0f \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u062c\u0632\u0621 \u0648\u062a\u0631\u062c\u0645\u062a\u0647\u2026"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 491
    nop

    .line 492
    invoke-static {}, Lcom/mastermod/survey/Svc;->ballRunning()Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 493
    invoke-virtual {p1, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 494
    invoke-static {}, Lcom/mastermod/survey/Svc;->triggerCapture()Z

    move-result v0

    .line 495
    if-nez v0, :cond_8e

    .line 496
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_8e

    .line 492
    :cond_8d
    move v0, v2

    .line 499
    :cond_8e
    :goto_8e
    if-nez v0, :cond_a3

    invoke-static {p0}, Lcom/mastermod/survey/CaptureService;->request(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_a3

    .line 500
    sput-boolean v2, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 501
    sput-object v1, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 502
    const-string p1, "\u26a0\ufe0f \u062a\u0639\u0630\u0651\u0631 \u0628\u062f\u0621 \u0627\u0644\u0627\u0644\u062a\u0642\u0627\u0637"

    invoke-static {p0, p1, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_a3
    .catchall {:try_start_3 .. :try_end_a3} :catchall_a5

    .line 509
    :cond_a3
    goto :goto_cb

    .line 481
    :cond_a4
    :goto_a4
    return-void

    .line 504
    :catchall_a5
    move-exception p1

    .line 505
    sput-boolean v2, Lcom/mastermod/survey/LensOverlay;->pendingLens:Z

    .line 506
    sput-object v1, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 507
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->restoreVisible()V

    .line 508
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

    .line 510
    :goto_cb
    return-void
.end method
