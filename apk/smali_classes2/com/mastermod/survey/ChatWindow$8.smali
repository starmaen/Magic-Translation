.class Lcom/mastermod/survey/ChatWindow$8;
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


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 410
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$8;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 413
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$8;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smregenerate(Landroid/content/Context;)V

    .line 414
    return-void
.end method
