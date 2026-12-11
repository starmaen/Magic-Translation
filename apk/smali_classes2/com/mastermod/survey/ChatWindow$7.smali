.class Lcom/mastermod/survey/ChatWindow$7;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 385
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$7;->val$toCopy:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 389
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$ctx:Landroid/content/Context;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 390
    const-string v0, "msg"

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$toCopy:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 391
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$ctx:Landroid/content/Context;

    const-string v0, "\u2705 \u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    .line 393
    goto :goto_23

    .line 392
    :catchall_22
    move-exception p1

    .line 394
    :goto_23
    return-void
.end method
