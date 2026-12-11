.class Lcom/mastermod/survey/ChatWindow$1;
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

    .line 132
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 135
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$1;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smcopyConversation(Landroid/content/Context;)V

    .line 136
    return-void
.end method
