.class Lcom/mastermod/survey/ChatActivity$2;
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

    .line 144
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$2;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 147
    invoke-static {}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 148
    iget-object p1, p0, Lcom/mastermod/survey/ChatActivity$2;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$fgetmessages(Lcom/mastermod/survey/ChatActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 149
    iget-object p1, p0, Lcom/mastermod/survey/ChatActivity$2;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$maddWelcome(Lcom/mastermod/survey/ChatActivity;)V

    .line 150
    iget-object p1, p0, Lcom/mastermod/survey/ChatActivity$2;->this$0:Lcom/mastermod/survey/ChatActivity;

    const-string v0, "\ud83d\uddd1 \u062a\u0645 \u0645\u0633\u062d \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 151
    return-void
.end method
