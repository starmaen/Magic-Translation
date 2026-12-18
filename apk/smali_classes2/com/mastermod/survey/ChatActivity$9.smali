.class Lcom/mastermod/survey/ChatActivity$9;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatActivity;->scrollDown()V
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

    .line 429
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$9;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 433
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$9;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {v0}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$fgetscroll(Lcom/mastermod/survey/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 435
    goto :goto_d

    .line 434
    :catchall_c
    move-exception v0

    .line 436
    :goto_d
    return-void
.end method
