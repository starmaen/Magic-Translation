.class final Lcom/mastermod/survey/LensOverlay$ResizeDrag;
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
    name = "ResizeDrag"
.end annotation


# instance fields
.field private final box:Landroid/widget/LinearLayout;

.field private final ctx:Landroid/content/Context;

.field private downX:I

.field private downY:I

.field private final manager:Landroid/view/WindowManager;

.field private final mode:I

.field private final params:Landroid/view/WindowManager$LayoutParams;

.field private startH:I

.field private startW:I

.field private final zlp:Landroid/widget/LinearLayout$LayoutParams;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;Landroid/widget/LinearLayout$LayoutParams;I)V
    .registers 7

    .line 711
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 712
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->ctx:Landroid/content/Context;

    .line 713
    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->box:Landroid/widget/LinearLayout;

    .line 714
    iput-object p3, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->manager:Landroid/view/WindowManager;

    .line 715
    iput-object p4, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->params:Landroid/view/WindowManager$LayoutParams;

    .line 716
    iput-object p5, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->zlp:Landroid/widget/LinearLayout$LayoutParams;

    .line 717
    iput p6, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->mode:I

    .line 718
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11

    .line 722
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_d8

    .line 771
    return v1

    .line 731
    :pswitch_a
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 732
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 733
    nop

    .line 734
    iget v3, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->mode:I

    const/4 v4, 0x3

    if-eq v3, v2, :cond_2c

    iget v3, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->mode:I

    if-ne v3, v4, :cond_68

    .line 735
    :cond_2c
    iget v3, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->startW:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    float-to-int v5, v5

    iget v6, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->downX:I

    sub-int/2addr v5, v6

    add-int/2addr v3, v5

    .line 736
    iget-object v5, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->ctx:Landroid/content/Context;

    const/high16 v6, 0x43340000    # 180.0f

    invoke-static {v5, v6}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdpStatic(Landroid/content/Context;F)I

    move-result v5

    .line 737
    iget-object v6, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->ctx:Landroid/content/Context;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v6, v7}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdpStatic(Landroid/content/Context;F)I

    move-result v6

    sub-int v6, p1, v6

    iget-object v7, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->params:Landroid/view/WindowManager$LayoutParams;

    iget v7, v7, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr p1, v7

    invoke-static {v6, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 738
    if-ge p1, v5, :cond_55

    .line 739
    move p1, v5

    .line 741
    :cond_55
    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 742
    iget-object v3, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->params:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    if-eq p1, v3, :cond_68

    .line 743
    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->params:Landroid/view/WindowManager$LayoutParams;

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 744
    move v1, v2

    .line 747
    :cond_68
    iget p1, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->mode:I

    const/4 v3, 0x2

    if-eq p1, v3, :cond_71

    iget p1, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->mode:I

    if-ne p1, v4, :cond_a3

    .line 748
    :cond_71
    iget p1, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->startH:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v3, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->downY:I

    sub-int/2addr p2, v3

    add-int/2addr p1, p2

    .line 749
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->ctx:Landroid/content/Context;

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {p2, v3}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdpStatic(Landroid/content/Context;F)I

    move-result p2

    .line 750
    iget-object v3, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->ctx:Landroid/content/Context;

    const/high16 v4, 0x43200000    # 160.0f

    invoke-static {v3, v4}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdpStatic(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v0, v3

    .line 751
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 752
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->zlp:Landroid/widget/LinearLayout$LayoutParams;

    iget p2, p2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq p1, p2, :cond_a3

    .line 753
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->zlp:Landroid/widget/LinearLayout$LayoutParams;

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 754
    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfputbaseZoneH(I)V

    .line 755
    move v1, v2

    .line 758
    :cond_a3
    if-eqz v1, :cond_b0

    .line 760
    :try_start_a5
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->manager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->box:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_ae
    .catchall {:try_start_a5 .. :try_end_ae} :catchall_af

    .line 762
    goto :goto_b0

    .line 761
    :catchall_af
    move-exception p1

    .line 764
    :cond_b0
    :goto_b0
    return v2

    .line 768
    :pswitch_b1
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 769
    return v2

    .line 724
    :pswitch_b7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->downX:I

    .line 725
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->downY:I

    .line 726
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->params:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->startW:I

    .line 727
    iget-object p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->zlp:Landroid/widget/LinearLayout$LayoutParams;

    iget p2, p2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iput p2, p0, Lcom/mastermod/survey/LensOverlay$ResizeDrag;->startH:I

    .line 728
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 729
    return v2

    :pswitch_data_d8
    .packed-switch 0x0
        :pswitch_b7
        :pswitch_b1
        :pswitch_a
        :pswitch_b1
    .end packed-switch
.end method
