.class Lcom/mastermod/survey/ChatWindow$5$1;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow$5;->onGlobalLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ChatWindow$5;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatWindow$5;)V
    .registers 2

    .line 269
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$5$1;->this$0:Lcom/mastermod/survey/ChatWindow$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 273
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$5$1;->this$0:Lcom/mastermod/survey/ChatWindow$5;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$5;->val$scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 275
    goto :goto_b

    .line 274
    :catchall_a
    move-exception v0

    .line 276
    :goto_b
    return-void
.end method
