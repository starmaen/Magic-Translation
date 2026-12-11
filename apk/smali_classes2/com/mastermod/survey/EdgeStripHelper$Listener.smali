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
.field private final orig:Landroid/view/View$OnTouchListener;


# direct methods
.method constructor <init>(Landroid/view/View$OnTouchListener;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->orig:Landroid/view/View$OnTouchListener;

    .line 46
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 50
    nop

    .line 52
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->orig:Landroid/view/View$OnTouchListener;

    if-eqz v1, :cond_c

    .line 53
    iget-object v1, p0, Lcom/mastermod/survey/EdgeStripHelper$Listener;->orig:Landroid/view/View$OnTouchListener;

    invoke-interface {v1, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_d

    .line 56
    :cond_c
    goto :goto_e

    .line 55
    :catchall_d
    move-exception v1

    .line 57
    :goto_e
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1d

    .line 58
    new-instance p2, Lcom/mastermod/survey/EdgeStripHelper$Listener$1;

    invoke-direct {p2, p0}, Lcom/mastermod/survey/EdgeStripHelper$Listener$1;-><init>(Lcom/mastermod/survey/EdgeStripHelper$Listener;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 65
    :cond_1d
    return v0
.end method
