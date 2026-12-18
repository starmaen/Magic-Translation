.class Lcom/mastermod/survey/ChatWindow$6;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$lastBottom:[I

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$screenH:I

.field final synthetic val$screenW:I

.field final synthetic val$tinyGap:I

.field final synthetic val$topMargin:I

.field final synthetic val$wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;[ILandroid/view/WindowManager$LayoutParams;IILandroid/content/Context;IILandroid/view/WindowManager;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 328
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$lastBottom:[I

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput p4, p0, Lcom/mastermod/survey/ChatWindow$6;->val$topMargin:I

    iput p5, p0, Lcom/mastermod/survey/ChatWindow$6;->val$screenW:I

    iput-object p6, p0, Lcom/mastermod/survey/ChatWindow$6;->val$ctx:Landroid/content/Context;

    iput p7, p0, Lcom/mastermod/survey/ChatWindow$6;->val$screenH:I

    iput p8, p0, Lcom/mastermod/survey/ChatWindow$6;->val$tinyGap:I

    iput-object p9, p0, Lcom/mastermod/survey/ChatWindow$6;->val$wm:Landroid/view/WindowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 332
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    if-eqz v0, :cond_50

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    if-eq v0, v1, :cond_11

    goto :goto_50

    .line 335
    :cond_11
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$6;->val$lastBottom:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 336
    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    const v3, 0x800033

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 337
    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 338
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$topMargin:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 339
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$screenW:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 340
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x43340000    # 180.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    iget v3, p0, Lcom/mastermod/survey/ChatWindow$6;->val$screenH:I

    iget v4, p0, Lcom/mastermod/survey/ChatWindow$6;->val$topMargin:I

    sub-int/2addr v3, v4

    sub-int/2addr v3, v0

    iget v0, p0, Lcom/mastermod/survey/ChatWindow$6;->val$tinyGap:I

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 341
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$6;->val$wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_4f
    .catchall {:try_start_0 .. :try_end_4f} :catchall_51

    .line 343
    goto :goto_52

    .line 333
    :cond_50
    :goto_50
    return-void

    .line 342
    :catchall_51
    move-exception v0

    .line 344
    :goto_52
    return-void
.end method
