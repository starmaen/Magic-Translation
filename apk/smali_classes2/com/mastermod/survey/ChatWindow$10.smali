.class Lcom/mastermod/survey/ChatWindow$10;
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


# direct methods
.method constructor <init>()V
    .registers 1

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 421
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 423
    goto :goto_d

    .line 422
    :catchall_c
    move-exception v0

    .line 424
    :goto_d
    return-void
.end method
