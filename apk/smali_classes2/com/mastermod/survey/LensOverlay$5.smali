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
.field final synthetic val$move:Lcom/mastermod/survey/LensOverlay$DragMove;

.field final synthetic val$ztv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Lcom/mastermod/survey/LensOverlay$DragMove;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 259
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ztv:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$5;->val$move:Lcom/mastermod/survey/LensOverlay$DragMove;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 262
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ztv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1d

    .line 263
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    iget-object v3, p0, Lcom/mastermod/survey/LensOverlay$5;->val$ztv:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getHeight()I

    move-result v3

    if-lt v0, v3, :cond_1b

    goto :goto_1d

    :cond_1b
    move v0, v1

    goto :goto_1e

    :cond_1d
    :goto_1d
    move v0, v2

    .line 264
    :goto_1e
    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$5;->val$move:Lcom/mastermod/survey/LensOverlay$DragMove;

    invoke-virtual {v0, p1, p2}, Lcom/mastermod/survey/LensOverlay$DragMove;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_29

    move v1, v2

    :cond_29
    return v1
.end method
