.class final Lcom/mastermod/survey/EdgeStripHelper$Listener;
.super Ljava/lang/Object;
.source "EdgeStripHelper.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mastermod/survey/EdgeStripHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Listener"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private downX:F

.field private downY:F

.field private moved:Z

.field private final orig:Landroid/view/View$OnTouchListener;


# direct methods
.method constructor <init>(Landroid/view/View$OnTouchListener;Landroid/content/Context;)V
    .registers 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->orig:Landroid/view/View$OnTouchListener;

    .line 66
    iput-object p2, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->ctx:Landroid/content/Context;

    .line 67
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 71
    nop

    .line 73
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->orig:Landroid/view/View$OnTouchListener;

    if-eqz v1, :cond_d

    .line 74
    iget-object v1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->orig:Landroid/view/View$OnTouchListener;

    invoke-interface {v1, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v1
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_f

    goto :goto_e

    .line 73
    :cond_d
    move v1, v0

    .line 77
    :goto_e
    goto :goto_11

    .line 76
    :catchall_f
    move-exception v1

    move v1, v0

    .line 79
    :goto_11
    :try_start_11
    iget-object v2, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->ctx:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    .line 80
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    packed-switch v3, :pswitch_data_68

    goto :goto_64

    .line 87
    :pswitch_23
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->downX:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    int-to-float v0, v2

    cmpl-float p1, p1, v0

    if-gtz p1, :cond_42

    .line 88
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->downY:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_64

    .line 89
    :cond_42
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->moved:Z

    goto :goto_64

    .line 93
    :pswitch_46
    iget-boolean p2, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->moved:Z

    if-eqz p2, :cond_52

    .line 94
    new-instance p2, Lcom/mastermod/survey/EdgeStripHelper$Listener$1;

    invoke-direct {p2, p0}, Lcom/mastermod/survey/EdgeStripHelper$Listener$1;-><init>(Lcom/mastermod/survey/EdgeStripHelper$Listener;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 101
    :cond_52
    iput-boolean v0, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->moved:Z

    goto :goto_64

    .line 82
    :pswitch_55
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->downX:F

    .line 83
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->downY:F

    .line 84
    iput-boolean v0, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->moved:Z
    :try_end_63
    .catchall {:try_start_11 .. :try_end_63} :catchall_65

    .line 85
    nop

    .line 105
    :cond_64
    :goto_64
    goto :goto_66

    .line 104
    :catchall_65
    move-exception p1

    .line 106
    :goto_66
    return v1

    nop

    :pswitch_data_68
    .packed-switch 0x0
        :pswitch_55
        :pswitch_46
        :pswitch_23
    .end packed-switch
.end method
