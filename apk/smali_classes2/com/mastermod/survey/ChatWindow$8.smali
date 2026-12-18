.class Lcom/mastermod/survey/ChatWindow$8;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$applyBottom:[Ljava/lang/Runnable;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$lastBottom:[I

.field final synthetic val$navH:I

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$screenH:I


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;II[I[Ljava/lang/Runnable;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 367
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$8;->val$root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$8;->val$ctx:Landroid/content/Context;

    iput p3, p0, Lcom/mastermod/survey/ChatWindow$8;->val$screenH:I

    iput p4, p0, Lcom/mastermod/survey/ChatWindow$8;->val$navH:I

    iput-object p5, p0, Lcom/mastermod/survey/ChatWindow$8;->val$lastBottom:[I

    iput-object p6, p0, Lcom/mastermod/survey/ChatWindow$8;->val$applyBottom:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 5

    .line 371
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    if-eqz v0, :cond_4e

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$8;->val$root:Landroid/widget/LinearLayout;

    if-eq v0, v1, :cond_11

    goto :goto_4e

    .line 374
    :cond_11
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 375
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$8;->val$root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 376
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$8;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    if-gt v1, v2, :cond_28

    .line 377
    return-void

    .line 379
    :cond_28
    iget v1, p0, Lcom/mastermod/survey/ChatWindow$8;->val$screenH:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v0

    .line 380
    iget v0, p0, Lcom/mastermod/survey/ChatWindow$8;->val$navH:I

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$8;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x42480000    # 50.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v0, v2

    const/4 v2, 0x0

    if-le v1, v0, :cond_40

    .line 382
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$8;->val$lastBottom:[I

    aput v1, v0, v2

    goto :goto_46

    .line 384
    :cond_40
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$8;->val$lastBottom:[I

    iget v1, p0, Lcom/mastermod/survey/ChatWindow$8;->val$navH:I

    aput v1, v0, v2

    .line 386
    :goto_46
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$8;->val$applyBottom:[Ljava/lang/Runnable;

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_4d
    .catchall {:try_start_0 .. :try_end_4d} :catchall_4f

    .line 388
    goto :goto_50

    .line 372
    :cond_4e
    :goto_4e
    return-void

    .line 387
    :catchall_4f
    move-exception v0

    .line 389
    :goto_50
    return-void
.end method
