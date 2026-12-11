.class Lcom/mastermod/survey/LensOverlay$3;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->show(Landroid/content/Context;)V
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

.field final synthetic val$box:Landroid/widget/FrameLayout;

.field final synthetic val$manager:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/view/WindowManager;)V
    .registers 3

    .line 107
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$3;->val$box:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$3;->val$manager:Landroid/view/WindowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 113
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$3;->val$box:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager$LayoutParams;

    .line 114
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_4c

    .line 130
    :pswitch_10
    return v1

    .line 122
    :pswitch_11
    iget v0, p0, Lcom/mastermod/survey/LensOverlay$3;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/mastermod/survey/LensOverlay$3;->downX:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 123
    iget v0, p0, Lcom/mastermod/survey/LensOverlay$3;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lcom/mastermod/survey/LensOverlay$3;->downY:F

    sub-float/2addr p2, v1

    float-to-int p2, p2

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 125
    :try_start_2b
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$3;->val$manager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$3;->val$box:Landroid/widget/FrameLayout;

    invoke-interface {p2, v0, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_32
    .catchall {:try_start_2b .. :try_end_32} :catchall_33

    .line 127
    goto :goto_34

    .line 126
    :catchall_33
    move-exception p1

    .line 128
    :goto_34
    const/4 p1, 0x1

    return p1

    .line 116
    :pswitch_36
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/mastermod/survey/LensOverlay$3;->downX:F

    .line 117
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$3;->downY:F

    .line 118
    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$3;->startX:I

    .line 119
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$3;->startY:I

    .line 120
    return v1

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_36
        :pswitch_10
        :pswitch_11
    .end packed-switch
.end method
