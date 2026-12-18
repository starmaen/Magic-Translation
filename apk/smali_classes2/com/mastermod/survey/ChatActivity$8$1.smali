.class Lcom/mastermod/survey/ChatActivity$8$1;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatActivity$8;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/ChatActivity$8;

.field final synthetic val$err:Ljava/lang/Object;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatActivity$8;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 367
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iput-object p2, p0, Lcom/mastermod/survey/ChatActivity$8$1;->val$err:Ljava/lang/Object;

    iput-object p3, p0, Lcom/mastermod/survey/ChatActivity$8$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 370
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$8;->this$0:Lcom/mastermod/survey/ChatActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$fputbusy(Lcom/mastermod/survey/ChatActivity;Z)V

    .line 371
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget v0, v0, Lcom/mastermod/survey/ChatActivity$8;->val$gen:I

    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v2, v2, Lcom/mastermod/survey/ChatActivity$8;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {v2}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$fgetgeneration(Lcom/mastermod/survey/ChatActivity;)I

    move-result v2

    if-ne v0, v2, :cond_ba

    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$8;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_22

    goto/16 :goto_ba

    .line 374
    :cond_22
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->val$err:Ljava/lang/Object;

    if-eqz v0, :cond_51

    .line 375
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$8;->val$bubble:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatActivity$8$1;->val$err:Ljava/lang/Object;

    invoke-static {v1}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$smerrText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u274c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$8;->val$bubble:Landroid/widget/TextView;

    const v1, -0x6b5c48

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b2

    .line 378
    :cond_51
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->val$text:Ljava/lang/String;

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->val$text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_60

    .line 379
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->val$text:Ljava/lang/String;

    goto :goto_68

    :cond_60
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$8;->val$answer:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 380
    :goto_68
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v2, v2, Lcom/mastermod/survey/ChatActivity$8;->val$bubble:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 381
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v2, v2, Lcom/mastermod/survey/ChatActivity$8;->val$bubble:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 382
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-boolean v2, v2, Lcom/mastermod/survey/ChatActivity$8;->val$newTurn:Z

    const-string v4, "assistant"

    if-nez v2, :cond_a7

    .line 383
    invoke-static {}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v3

    :goto_88
    if-ltz v2, :cond_a7

    .line 384
    invoke-static {}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a4

    .line 385
    invoke-static {}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 386
    goto :goto_a7

    .line 383
    :cond_a4
    add-int/lit8 v2, v2, -0x1

    goto :goto_88

    .line 390
    :cond_a7
    :goto_a7
    invoke-static {}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v1

    filled-new-array {v4, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 392
    :goto_b2
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8$1;->this$1:Lcom/mastermod/survey/ChatActivity$8;

    iget-object v0, v0, Lcom/mastermod/survey/ChatActivity$8;->this$0:Lcom/mastermod/survey/ChatActivity;

    invoke-static {v0}, Lcom/mastermod/survey/ChatActivity;->-$$Nest$mscrollDown(Lcom/mastermod/survey/ChatActivity;)V

    .line 393
    return-void

    .line 372
    :cond_ba
    :goto_ba
    return-void
.end method
