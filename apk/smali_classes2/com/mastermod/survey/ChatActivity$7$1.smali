.class Lcom/mastermod/survey/ChatActivity$7$1;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatActivity$7;->invoke(Ljava/lang/String;)Lkotlin/Unit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/ChatActivity$7;

.field final synthetic val$piece:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatActivity$7;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 350
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$7$1;->this$1:Lcom/mastermod/survey/ChatActivity$7;

    iput-object p2, p0, Lcom/mastermod/survey/ChatActivity$7$1;->val$piece:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 353
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$7$1;->this$1:Lcom/mastermod/survey/ChatActivity$7;

    iget v0, v0, Lcom/mastermod/survey/ChatActivity$7;->val$gen:I

    iget-object v1, p0, Lcom/mastermod/survey/ChatActivity$7$1;->this$1:Lcom/mastermod/survey/ChatActivity$7;

    iget-object v1, v1, Lcom/mastermod/survey/ChatActivity$7;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {v1}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$fgetgeneration(Lcom/mastermod/survey/ChatActivity;)I

    move-result v1

    if-eq v0, v1, :cond_f

    .line 354
    return-void

    .line 356
    :cond_f
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$7$1;->this$1:Lcom/mastermod/survey/ChatActivity$7;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$7;->val$answer:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mastermod/survey/ChatActivity$7$1;->val$piece:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$7$1;->this$1:Lcom/mastermod/survey/ChatActivity$7;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$7;->val$bubble:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatActivity$7$1;->val$piece:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 358
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$7$1;->this$1:Lcom/mastermod/survey/ChatActivity$7;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$7;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {v0}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$mscrollDown(Lcom/mastermod/survey/ChatActivity;)V

    .line 359
    return-void
.end method
