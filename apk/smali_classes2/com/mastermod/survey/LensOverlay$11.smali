.class Lcom/mastermod/survey/LensOverlay$11;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field downY:F

.field startX:I

.field startY:I

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$manager:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/view/WindowManager;)V
    .registers 3

    .line 469
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$11;->val$box:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$11;->val$manager:Landroid/view/WindowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 475
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$11;->val$box:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager$LayoutParams;

    .line 476
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_4c

    .line 492
    :pswitch_10
    const/4 p1, 0x0

    return p1

    .line 484
    :pswitch_12
    iget v0, p0, Lcom/mastermod/survey/LensOverlay$11;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lcom/mastermod/survey/LensOverlay$11;->downX:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    add-int/2addr v0, v2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 485
    iget v0, p0, Lcom/mastermod/survey/LensOverlay$11;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/mastermod/survey/LensOverlay$11;->downY:F

    sub-float/2addr p2, v2

    float-to-int p2, p2

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 487
    :try_start_2c
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$11;->val$manager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$11;->val$box:Landroid/widget/LinearLayout;

    invoke-interface {p2, v0, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_34

    .line 489
    goto :goto_35

    .line 488
    :catchall_34
    move-exception p1

    .line 490
    :goto_35
    return v1

    .line 478
    :pswitch_36
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/mastermod/survey/LensOverlay$11;->downX:F

    .line 479
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$11;->downY:F

    .line 480
    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$11;->startX:I

    .line 481
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$11;->startY:I

    .line 482
    return v1

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_36
        :pswitch_10
        :pswitch_12
    .end packed-switch
.end method
