.class final Lcom/mastermod/survey/LensOverlay$DragMove;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mastermod/survey/LensOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DragMove"
.end annotation


# instance fields
.field private final box:Landroid/widget/LinearLayout;

.field private final ctx:Landroid/content/Context;

.field private dragging:Z

.field private lastRawX:I

.field private lastRawY:I

.field private final manager:Landroid/view/WindowManager;

.field private final params:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V
    .registers 5

    .line 645
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 646
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->ctx:Landroid/content/Context;

    .line 647
    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->box:Landroid/widget/LinearLayout;

    .line 648
    iput-object p3, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->manager:Landroid/view/WindowManager;

    .line 649
    iput-object p4, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    .line 650
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10

    .line 654
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_ba

    .line 696
    return v0

    .line 662
    :pswitch_a
    iget-boolean p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->dragging:Z

    if-nez p1, :cond_f

    .line 663
    return v1

    .line 665
    :cond_f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    .line 666
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    .line 667
    iget v2, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->lastRawX:I

    sub-int v2, p1, v2

    .line 668
    iget v3, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->lastRawY:I

    sub-int v3, p2, v3

    .line 669
    if-nez v2, :cond_26

    if-nez v3, :cond_26

    .line 670
    return v1

    .line 672
    :cond_26
    iput p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->lastRawX:I

    .line 673
    iput p2, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->lastRawY:I

    .line 674
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 675
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 676
    iget-object v4, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    if-lez v4, :cond_4d

    iget-object v4, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_59

    .line 677
    :cond_4d
    iget-object v4, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->ctx:Landroid/content/Context;

    .line 676
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 677
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 678
    :goto_59
    neg-int v5, v4

    div-int/lit8 v5, v5, 0x3

    .line 679
    div-int/lit8 v4, v4, 0x3

    sub-int/2addr p1, v4

    .line 680
    nop

    .line 681
    iget-object v4, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->ctx:Landroid/content/Context;

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v4, v6}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdpStatic(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr p2, v4

    .line 682
    iget-object v4, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    iget-object v6, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr v6, v2

    invoke-static {p1, v6}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 683
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr v2, v3

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 685
    :try_start_8b
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->manager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->box:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_94
    .catchall {:try_start_8b .. :try_end_94} :catchall_95

    .line 687
    goto :goto_96

    .line 686
    :catchall_95
    move-exception p1

    .line 688
    :goto_96
    return v1

    .line 692
    :pswitch_97
    iput-boolean v0, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->dragging:Z

    .line 693
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->box:Landroid/widget/LinearLayout;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 694
    return v1

    .line 656
    :pswitch_a1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->lastRawX:I

    .line 657
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->lastRawY:I

    .line 658
    iput-boolean v1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->dragging:Z

    .line 659
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$DragMove;->box:Landroid/widget/LinearLayout;

    const p2, 0x3f6b851f    # 0.92f

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 660
    return v1

    :pswitch_data_ba
    .packed-switch 0x0
        :pswitch_a1
        :pswitch_97
        :pswitch_a
        :pswitch_97
    .end packed-switch
.end method
