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

.field startH:I

.field startW:I

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$manager:Landroid/view/WindowManager;

.field final synthetic val$params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$zlp:Landroid/widget/LinearLayout$LayoutParams;


# direct methods
.method constructor <init>(Landroid/view/WindowManager$LayoutParams;Landroid/widget/LinearLayout$LayoutParams;Landroid/content/Context;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 239
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$5;->val$zlp:Landroid/widget/LinearLayout$LayoutParams;

    iput-object p3, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lcom/mastermod/survey/LensOverlay$5;->val$manager:Landroid/view/WindowManager;

    iput-object p5, p0, Lcom/mastermod/survey/LensOverlay$5;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    .line 245
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_9e

    .line 268
    :pswitch_8
    const/4 p1, 0x0

    return p1

    .line 253
    :pswitch_a
    iget p1, p0, Lcom/mastermod/survey/LensOverlay$5;->startW:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/mastermod/survey/LensOverlay$5;->downX:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    add-int/2addr p1, v1

    .line 254
    iget v1, p0, Lcom/mastermod/survey/LensOverlay$5;->startH:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/mastermod/survey/LensOverlay$5;->downY:F

    sub-float/2addr p2, v2

    float-to-int p2, p2

    add-int/2addr v1, p2

    .line 255
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ctx:Landroid/content/Context;

    const/high16 v2, 0x43340000    # 180.0f

    invoke-static {p2, v2}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result p2

    .line 256
    iget-object v2, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v3, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ctx:Landroid/content/Context;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v3, v4}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v2, v3

    .line 257
    iget-object v3, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ctx:Landroid/content/Context;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v3, v4}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v3

    .line 258
    iget-object v4, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v5, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ctx:Landroid/content/Context;

    const/high16 v6, 0x43200000    # 160.0f

    invoke-static {v5, v6}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v4, v5

    .line 259
    iget-object v5, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 260
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$zlp:Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 261
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$zlp:Landroid/widget/LinearLayout$LayoutParams;

    iget p1, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfputbaseZoneH(I)V

    .line 263
    :try_start_79
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$manager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$5;->val$box:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_82
    .catchall {:try_start_79 .. :try_end_82} :catchall_83

    .line 265
    goto :goto_84

    .line 264
    :catchall_83
    move-exception p1

    .line 266
    :goto_84
    return v0

    .line 247
    :pswitch_85
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->downX:F

    .line 248
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->downY:F

    .line 249
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->startW:I

    .line 250
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$zlp:Landroid/widget/LinearLayout$LayoutParams;

    iget p1, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$5;->startH:I

    .line 251
    return v0

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_85
        :pswitch_8
        :pswitch_a
    .end packed-switch
.end method
