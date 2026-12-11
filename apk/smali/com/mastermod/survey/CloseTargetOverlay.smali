.class public final Lcom/mastermod/survey/CloseTargetOverlay;
.super Ljava/lang/Object;
.source "Closetargetoverlay.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0011\u001a\u00020\u0012J\u0014\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000b\u0018\u00010\u0014J\u0016\u0010\u0015\u001a\u00020\u00102\u0006\u0010\u0016\u001a\u00020\u000b2\u0006\u0010\u0017\u001a\u00020\u000bJ\u000e\u0010\u0018\u001a\u00020\u00122\u0006\u0010\u0019\u001a\u00020\u0010J\u0006\u0010\u001a\u001a\u00020\u0012J\u0006\u0010\u001b\u001a\u00020\u0012J\u0010\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u000eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/mastermod/survey/CloseTargetOverlay;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "wm",
        "Landroid/view/WindowManager;",
        "density",
        "",
        "sizePx",
        "",
        "bottomMarginPx",
        "root",
        "Landroid/widget/FrameLayout;",
        "active",
        "",
        "show",
        "",
        "center",
        "Lkotlin/Pair;",
        "isOver",
        "ballCenterX",
        "ballCenterY",
        "setActive",
        "on",
        "hide",
        "destroy",
        "removeSafely",
        "v",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private active:Z

.field private final bottomMarginPx:I

.field private final context:Landroid/content/Context;

.field private final density:F

.field private root:Landroid/widget/FrameLayout;

.field private final sizePx:I

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->context:Landroid/content/Context;

    .line 28
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->wm:Landroid/view/WindowManager;

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->density:F

    const/high16 v0, 0x42900000    # 72.0f

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 30
    iput v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->sizePx:I

    const/high16 v0, 0x42600000    # 56.0f

    mul-float/2addr v0, p1

    float-to-int p1, v0

    .line 31
    iput p1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->bottomMarginPx:I

    return-void
.end method

.method static final hide$lambda$4(Lcom/mastermod/survey/CloseTargetOverlay;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 122
    invoke-direct {p0, p1}, Lcom/mastermod/survey/CloseTargetOverlay;->removeSafely(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private final removeSafely(Landroid/widget/FrameLayout;)V
    .locals 0

    .line 134
    :try_start_0
    iget-object p0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->wm:Landroid/view/WindowManager;

    check-cast p1, Landroid/view/View;

    invoke-interface {p0, p1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public final center()Lkotlin/Pair;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v1, 0x2

    .line 91
    new-array v2, v1, [I

    .line 92
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 93
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    if-nez v3, :cond_1

    .line 95
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 96
    new-instance v2, Lkotlin/Pair;

    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v4, p0, Lcom/mastermod/survey/CloseTargetOverlay;->bottomMarginPx:I

    sub-int/2addr v0, v4

    iget p0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->sizePx:I

    div-int/2addr p0, v1

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v2, v3, p0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    .line 98
    :cond_1
    new-instance p0, Lkotlin/Pair;

    const/4 v3, 0x0

    aget v3, v2, v3

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    div-int/2addr v4, v1

    add-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aget v2, v2, v4

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    div-int/2addr v0, v1

    add-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v3, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public final destroy()V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 128
    iput-object v1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    .line 129
    iput-boolean v1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->active:Z

    .line 130
    invoke-direct {p0, v0}, Lcom/mastermod/survey/CloseTargetOverlay;->removeSafely(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public final hide()V
    .locals 4

    .line 118
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 119
    iput-object v1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    .line 120
    iput-boolean v1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->active:Z

    .line 121
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 122
    new-instance v2, Lcom/mastermod/survey/CloseTargetOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/CloseTargetOverlay$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/CloseTargetOverlay;Landroid/widget/FrameLayout;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 123
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public final isOver(II)Z
    .locals 4

    .line 103
    invoke-virtual {p0}, Lcom/mastermod/survey/CloseTargetOverlay;->center()Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sub-int/2addr p1, v2

    int-to-float p1, p1

    float-to-double v2, p1

    sub-int/2addr p2, v0

    int-to-float p1, p2

    float-to-double p1, p1

    .line 104
    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    double-to-float p1, p1

    iget p0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->sizePx:I

    int-to-float p0, p0

    const p2, 0x3f666666    # 0.9f

    mul-float/2addr p0, p2

    cmpg-float p0, p1, p0

    if-gez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public final setActive(Z)V
    .locals 3

    .line 109
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_1

    .line 110
    :cond_0
    iget-boolean v1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->active:Z

    if-ne p1, v1, :cond_1

    goto :goto_1

    .line 111
    :cond_1
    iput-boolean p1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->active:Z

    if-eqz p1, :cond_2

    const p0, 0x3fa66666    # 1.3f

    goto :goto_0

    :cond_2
    const/high16 p0, 0x3f800000    # 1.0f

    .line 113
    :goto_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v1, 0x78

    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz p1, :cond_3

    const/4 p0, 0x0

    .line 114
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->performHapticFeedback(I)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public final show()V
    .locals 10

    .line 37
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    return-void

    .line 39
    :cond_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    .line 40
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v1, -0x1910bbbc

    .line 41
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 42
    iget v2, p0, Lcom/mastermod/survey/CloseTargetOverlay;->density:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const v2, 0x66ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 45
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/mastermod/survey/CloseTargetOverlay;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 46
    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    .line 47
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setAlpha(F)V

    const v0, 0x3f19999a    # 0.6f

    .line 48
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 49
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setScaleY(F)V

    const/high16 v0, 0x41000000    # 8.0f

    .line 50
    iget v2, p0, Lcom/mastermod/survey/CloseTargetOverlay;->density:F

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 52
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 53
    const-string/jumbo v2, "\u2715"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    const/high16 v3, 0x41d00000    # 26.0f

    .line 54
    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v2, -0x1

    .line 55
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x11

    .line 56
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 52
    check-cast v0, Landroid/view/View;

    .line 58
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 51
    invoke-virtual {v1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    .line 66
    iget v5, p0, Lcom/mastermod/survey/CloseTargetOverlay;->sizePx:I

    const v8, 0x20318

    const/4 v9, -0x3

    const/16 v7, 0x7f6

    move v6, v5

    .line 65
    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x51

    .line 77
    iput v0, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 78
    iget v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->bottomMarginPx:I

    iput v0, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    const/16 v0, 0x30

    .line 79
    iput v0, v4, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 82
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->wm:Landroid/view/WindowManager;

    move-object v2, v1

    check-cast v2, Landroid/view/View;

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v0, v2, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iput-object v1, p0, Lcom/mastermod/survey/CloseTargetOverlay;->root:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    .line 84
    iput-boolean v0, p0, Lcom/mastermod/survey/CloseTargetOverlay;->active:Z

    .line 85
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xb4

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
