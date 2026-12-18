.class Lcom/mastermod/survey/ChatWindow$11;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$toCopy:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 491
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$11;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$11;->val$toCopy:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 495
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$11;->val$ctx:Landroid/content/Context;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 496
    const-string v1, "msg"

    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$11;->val$toCopy:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 497
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$11;->val$ctx:Landroid/content/Context;

    const-string v1, "\u2705 \u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    .line 499
    goto :goto_23

    .line 498
    :catchall_22
    move-exception v0

    .line 500
    :goto_23
    return-void
.end method
