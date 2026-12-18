.class Lcom/mastermod/survey/LensOverlay$8;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->buildTab(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field downY:F

.field moved:Z

.field startY:I

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$tabH:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 410
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$8;->val$tabH:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    .line 417
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgettabParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 418
    const/4 v0, 0x0

    if-nez p1, :cond_8

    .line 419
    return v0

    .line 421
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_ae

    .line 452
    return v0

    .line 429
    :pswitch_11
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v1, p0, Lcom/mastermod/survey/LensOverlay$8;->downY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v1, v3}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_3f

    .line 430
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/mastermod/survey/LensOverlay$8;->downX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    invoke-static {v1, v3}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_41

    .line 431
    :cond_3f
    iput-boolean v2, p0, Lcom/mastermod/survey/LensOverlay$8;->moved:Z

    .line 433
    :cond_41
    iget-boolean v0, p0, Lcom/mastermod/survey/LensOverlay$8;->moved:Z

    if-eqz v0, :cond_91

    .line 434
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$tabH:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    .line 435
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v1, v3}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v0, v1

    .line 436
    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    invoke-static {v1, v3}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v1

    iget v3, p0, Lcom/mastermod/survey/LensOverlay$8;->startY:I

    .line 437
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v4, p0, Lcom/mastermod/survey/LensOverlay$8;->downY:F

    sub-float/2addr p2, v4

    float-to-int p2, p2

    add-int/2addr v3, p2

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 436
    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 439
    :try_start_78
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object p2

    if-eqz p2, :cond_8f

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgettabView()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_8f

    .line 440
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object p2

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgettabView()Landroid/view/View;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_8f
    .catchall {:try_start_78 .. :try_end_8f} :catchall_90

    .line 443
    :cond_8f
    goto :goto_91

    .line 442
    :catchall_90
    move-exception p1

    .line 445
    :cond_91
    :goto_91
    return v2

    .line 447
    :pswitch_92
    iget-boolean p1, p0, Lcom/mastermod/survey/LensOverlay$8;->moved:Z

    if-nez p1, :cond_99

    .line 448
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smexpand()V

    .line 450
    :cond_99
    return v2

    .line 423
    :pswitch_9a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Lcom/mastermod/survey/LensOverlay$8;->downX:F

    .line 424
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$8;->downY:F

    .line 425
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$8;->startY:I

    .line 426
    iput-boolean v0, p0, Lcom/mastermod/survey/LensOverlay$8;->moved:Z

    .line 427
    return v2

    nop

    :pswitch_data_ae
    .packed-switch 0x0
        :pswitch_9a
        :pswitch_92
        :pswitch_11
    .end packed-switch
.end method
