.class Lcom/mastermod/survey/ChatWindow$2;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 151
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 154
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 155
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 156
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 158
    :cond_16
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$2;->val$ctx:Landroid/content/Context;

    const-string v0, "\ud83d\uddd1 \u062a\u0645 \u0645\u0633\u062d \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 159
    return-void
.end method
