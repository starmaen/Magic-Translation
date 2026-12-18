.class Lcom/mastermod/survey/ChatActivity$3;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 194
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$3;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 197
    iget-object p1, p0, Lcom/mastermod/survey/ChatActivity$3;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$msendMessage(Lcom/mastermod/survey/ChatActivity;)V

    .line 198
    return-void
.end method
