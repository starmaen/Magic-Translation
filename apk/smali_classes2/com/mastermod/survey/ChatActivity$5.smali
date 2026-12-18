.class Lcom/mastermod/survey/ChatActivity$5;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ChatActivity;

.field final synthetic val$toCopy:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 284
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$5;->this$0:Lcom/mastermod/survey/ChatActivity;

    iput-object p2, p0, Lcom/mastermod/survey/ChatActivity$5;->val$toCopy:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 288
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/ChatActivity$5;->this$0:Lcom/mastermod/survey/ChatActivity;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Lcom/mastermod/survey/ChatActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 289
    const-string v0, "msg"

    iget-object v1, p0, Lcom/mastermod/survey/ChatActivity$5;->val$toCopy:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 290
    iget-object p1, p0, Lcom/mastermod/survey/ChatActivity$5;->this$0:Lcom/mastermod/survey/ChatActivity;

    const-string v0, "\u2705 \u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    .line 292
    goto :goto_23

    .line 291
    :catchall_22
    move-exception p1

    .line 293
    :goto_23
    return-void
.end method
