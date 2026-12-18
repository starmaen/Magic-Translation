.class Lcom/mastermod/survey/LensOverlay$5;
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

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$manager:Landroid/view/WindowManager;

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method constructor <init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 234
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$5;->val$manager:Landroid/view/WindowManager;

    iput-object p3, p0, Lcom/mastermod/survey/LensOverlay$5;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 240
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_4e

    .line 256
    :pswitch_8
    const/4 p1, 0x0

    return p1

    .line 248
    :pswitch_a
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/mastermod/survey/LensOverlay$5;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lcom/mastermod/survey/LensOverlay$5;->downX:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    add-int/2addr v1, v2

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 249
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/mastermod/survey/LensOverlay$5;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/mastermod/survey/LensOverlay$5;->downY:F

    sub-float/2addr p2, v2

    float-to-int p2, p2

    add-int/2addr v1, p2

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 251
    :try_start_28
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$manager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$5;->val$box:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_31
    .catchall {:try_start_28 .. :try_end_31} :catchall_32

    .line 253
    goto :goto_33

    .line 252
    :catchall_32
    move-exception p1

    .line 254
    :goto_33
    return v0

    .line 242
    :pswitch_34
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->downX:F

    .line 243
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->downY:F

    .line 244
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->startX:I

    .line 245
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->startY:I

    .line 246
    return v0

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_34
        :pswitch_8
        :pswitch_a
    .end packed-switch
.end method
