.class Lcom/mastermod/survey/ChatWindow$6;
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
.field final synthetic val$send:Landroid/widget/Button;


# direct methods
.method constructor <init>(Landroid/widget/Button;)V
    .registers 2

    .line 290
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$send:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 293
    const/4 p1, 0x4

    if-ne p2, p1, :cond_a

    .line 294
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$6;->val$send:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    .line 295
    const/4 p1, 0x1

    return p1

    .line 297
    :cond_a
    const/4 p1, 0x0

    return p1
.end method
