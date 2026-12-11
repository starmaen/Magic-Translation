.class Lcom/mastermod/survey/ChatWindow$4;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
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

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V
    .registers 4

    .line 240
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$4;->val$wm:Landroid/view/WindowManager;

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$4;->val$root:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 246
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_54

    .line 263
    :pswitch_8
    const/4 p1, 0x0

    return p1

    .line 254
    :pswitch_a
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/mastermod/survey/ChatWindow$4;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lcom/mastermod/survey/ChatWindow$4;->downX:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    add-int/2addr v1, v2

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 255
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/mastermod/survey/ChatWindow$4;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/mastermod/survey/ChatWindow$4;->downY:F

    sub-float/2addr p2, v2

    float-to-int p2, p2

    add-int/2addr v1, p2

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 256
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$params:Landroid/view/WindowManager$LayoutParams;

    const p2, 0x800033

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 258
    :try_start_2f
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$wm:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/mastermod/survey/ChatWindow$4;->val$root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_38
    .catchall {:try_start_2f .. :try_end_38} :catchall_39

    .line 260
    goto :goto_3a

    .line 259
    :catchall_39
    move-exception p1

    .line 261
    :goto_3a
    return v0

    .line 248
    :pswitch_3b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/ChatWindow$4;->downX:F

    .line 249
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/ChatWindow$4;->downY:F

    .line 250
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/mastermod/survey/ChatWindow$4;->startX:I

    .line 251
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$4;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/mastermod/survey/ChatWindow$4;->startY:I

    .line 252
    return v0

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_8
        :pswitch_a
    .end packed-switch
.end method
