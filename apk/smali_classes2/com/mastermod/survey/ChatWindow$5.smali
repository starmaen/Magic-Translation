.class Lcom/mastermod/survey/ChatWindow$5;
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

.field final synthetic val$baseHeight:I

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;I)V
    .registers 6

    .line 282
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput-object p4, p0, Lcom/mastermod/survey/ChatWindow$5;->val$wm:Landroid/view/WindowManager;

    iput p5, p0, Lcom/mastermod/survey/ChatWindow$5;->val$baseHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 283
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/mastermod/survey/ChatWindow$5;->kbOpen:Z

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 7

    .line 288
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    if-eqz v0, :cond_d2

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    if-eq v0, v1, :cond_12

    goto/16 :goto_d2

    .line 291
    :cond_12
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 292
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 293
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 294
    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 295
    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    sub-int v3, v1, v3

    .line 296
    div-int/lit8 v1, v1, 0x6

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-le v3, v1, :cond_40

    move v1, v4

    goto :goto_41

    :cond_40
    move v1, v5

    .line 297
    :goto_41
    if-eqz v1, :cond_ac

    iget-boolean v3, p0, Lcom/mastermod/survey/ChatWindow$5;->kbOpen:Z

    if-nez v3, :cond_ac

    .line 298
    iput-boolean v4, p0, Lcom/mastermod/survey/ChatWindow$5;->kbOpen:Z

    .line 299
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    const v3, 0x800033

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 300
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget-object v3, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 301
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v4, v5}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 302
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    const/high16 v3, 0x435c0000    # 220.0f

    invoke-static {v2, v3}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v2

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v3, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr v0, v3

    iget-object v3, p0, Lcom/mastermod/survey/ChatWindow$5;->val$ctx:Landroid/content/Context;

    .line 303
    invoke-static {v3, v5}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v0, v3

    .line 302
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 304
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mastermod/survey/ChatWindow$5$1;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatWindow$5$1;-><init>(Lcom/mastermod/survey/ChatWindow$5;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    goto :goto_d1

    .line 314
    :cond_ac
    if-nez v1, :cond_d1

    iget-boolean v0, p0, Lcom/mastermod/survey/ChatWindow$5;->kbOpen:Z

    if-eqz v0, :cond_d1

    .line 315
    iput-boolean v5, p0, Lcom/mastermod/survey/ChatWindow$5;->kbOpen:Z

    .line 316
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 317
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 318
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 319
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$baseHeight:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 320
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5;->val$wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$5;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_d1
    .catchall {:try_start_0 .. :try_end_d1} :catchall_d3

    .line 323
    :cond_d1
    :goto_d1
    goto :goto_d4

    .line 289
    :cond_d2
    :goto_d2
    return-void

    .line 322
    :catchall_d3
    move-exception v0

    .line 324
    :goto_d4
    return-void
.end method
