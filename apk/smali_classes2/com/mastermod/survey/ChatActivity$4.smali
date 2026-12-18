.class Lcom/mastermod/survey/ChatActivity$4;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ChatActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatActivity;)V
    .registers 2

    .line 203
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$4;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 206
    const/4 p1, 0x4

    if-ne p2, p1, :cond_a

    .line 207
    iget-object p1, p0, Lcom/mastermod/survey/ChatActivity$4;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$msendMessage(Lcom/mastermod/survey/ChatActivity;)V

    .line 208
    const/4 p1, 0x1

    return p1

    .line 210
    :cond_a
    const/4 p1, 0x0

    return p1
.end method
