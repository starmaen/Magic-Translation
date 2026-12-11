.class Lcom/mastermod/survey/ChatWindow$5;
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
.field final synthetic val$baseHeight:[I

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$topMargin:I

.field final synthetic val$wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;I[ILandroid/view/WindowManager;)V
    .registers 7

    .line 255
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput p4, p0, Lcom/mastermod/survey/ChatWindow$5;->val$topMargin:I

    iput-object p5, p0, Lcom/mastermod/survey/ChatWindow$5;->val$baseHeight:[I

    iput-object p6, p0, Lcom/mastermod/survey/ChatWindow$5;->val$wm:Landroid/view/WindowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 259
    :try_start_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 260
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 261
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    if-le v1, v2, :cond_3a

    .line 262
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$topMargin:I

    sub-int/2addr v0, v2

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v0, v2

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 263
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$baseHeight:[I

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 264
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    .line 267
    :cond_3a
    goto :goto_3c

    .line 266
    :catchall_3b
    move-exception v0

    .line 268
    :goto_3c
    return-void
.end method
