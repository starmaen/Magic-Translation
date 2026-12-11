.class Lcom/mastermod/survey/ChatWindow$6;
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
.field private kbOpen:Z

.field final synthetic val$baseHeight:[I

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$screenH:I

.field final synthetic val$scroll:Landroid/widget/ScrollView;

.field final synthetic val$topMargin:I

.field final synthetic val$wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;ILandroid/view/WindowManager$LayoutParams;Landroid/content/Context;ILandroid/view/WindowManager;Landroid/widget/ScrollView;[I)V
    .registers 9

    .line 273
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    iput p2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$screenH:I

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput-object p4, p0, Lcom/mastermod/survey/ChatWindow$6;->val$ctx:Landroid/content/Context;

    iput p5, p0, Lcom/mastermod/survey/ChatWindow$6;->val$topMargin:I

    iput-object p6, p0, Lcom/mastermod/survey/ChatWindow$6;->val$wm:Landroid/view/WindowManager;

    iput-object p7, p0, Lcom/mastermod/survey/ChatWindow$6;->val$scroll:Landroid/widget/ScrollView;

    iput-object p8, p0, Lcom/mastermod/survey/ChatWindow$6;->val$baseHeight:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 274
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/mastermod/survey/ChatWindow$6;->kbOpen:Z

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 6

    .line 279
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    if-eqz v0, :cond_80

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    if-eq v0, v1, :cond_12

    goto/16 :goto_80

    .line 282
    :cond_12
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 283
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 284
    iget v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$screenH:I

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    .line 285
    iget v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$screenH:I

    div-int/lit8 v2, v2, 0x6

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le v1, v2, :cond_2b

    move v1, v3

    goto :goto_2c

    :cond_2b
    move v1, v4

    .line 286
    :goto_2c
    if-eqz v1, :cond_66

    iget-boolean v2, p0, Lcom/mastermod/survey/ChatWindow$6;->kbOpen:Z

    if-nez v2, :cond_66

    .line 287
    iput-boolean v3, p0, Lcom/mastermod/survey/ChatWindow$6;->kbOpen:Z

    .line 288
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v3, p0, Lcom/mastermod/survey/ChatWindow$6;->val$topMargin:I

    sub-int/2addr v0, v3

    iget-object v3, p0, Lcom/mastermod/survey/ChatWindow$6;->val$ctx:Landroid/content/Context;

    .line 289
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v0, v3

    .line 288
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 290
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$6;->val$wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$6;->val$scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mastermod/survey/ChatWindow$6$1;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatWindow$6$1;-><init>(Lcom/mastermod/survey/ChatWindow$6;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    goto :goto_7f

    .line 300
    :cond_66
    if-nez v1, :cond_7f

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatWindow$6;->kbOpen:Z

    if-eqz v0, :cond_7f

    .line 301
    iput-boolean v4, p0, Lcom/mastermod/survey/ChatWindow$6;->kbOpen:Z

    .line 302
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$baseHeight:[I

    aget v1, v1, v4

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 303
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$6;->val$wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$6;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_7f
    .catchall {:try_start_0 .. :try_end_7f} :catchall_81

    .line 306
    :cond_7f
    :goto_7f
    goto :goto_82

    .line 280
    :cond_80
    :goto_80
    return-void

    .line 305
    :catchall_81
    move-exception v0

    .line 307
    :goto_82
    return-void
.end method
