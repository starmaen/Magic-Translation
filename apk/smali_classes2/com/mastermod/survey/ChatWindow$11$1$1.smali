.class Lcom/mastermod/survey/ChatWindow$11$1$1;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow$11$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/ChatWindow$11$1;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatWindow$11$1;)V
    .registers 2

    .line 545
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$11$1$1;->this$1:Lcom/mastermod/survey/ChatWindow$11$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 549
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 551
    goto :goto_d

    .line 550
    :catchall_c
    move-exception v0

    .line 552
    :goto_d
    return-void
.end method
