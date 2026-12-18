.class Lcom/mastermod/survey/ChatWindow$10;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$send:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 405
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$10;->val$send:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 408
    const/4 p1, 0x4

    if-ne p2, p1, :cond_a

    .line 409
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$10;->val$send:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    .line 410
    const/4 p1, 0x1

    return p1

    .line 412
    :cond_a
    const/4 p1, 0x0

    return p1
.end method
