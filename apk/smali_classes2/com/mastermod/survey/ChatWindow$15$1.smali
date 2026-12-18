.class Lcom/mastermod/survey/ChatWindow$15$1;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow$15;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ChatWindow$15;

.field final synthetic val$err:Ljava/lang/Object;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatWindow$15;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 608
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$15$1;->val$err:Ljava/lang/Object;

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$15$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 611
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfputbusy(Z)V

    .line 612
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iget v1, v1, Lcom/mastermod/survey/ChatWindow$15;->val$gen:I

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetgeneration()I

    move-result v2

    if-ne v1, v2, :cond_b3

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v1

    if-nez v1, :cond_16

    goto/16 :goto_b3

    .line 615
    :cond_16
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->val$err:Ljava/lang/Object;

    if-eqz v1, :cond_45

    .line 616
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$15;->val$bubble:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->val$err:Ljava/lang/Object;

    invoke-static {v1}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smerrText(Ljava/lang/Object;)Ljava/lang/String;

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

    .line 617
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$15;->val$bubble:Landroid/widget/TextView;

    const v1, -0x6b5c48

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b2

    .line 619
    :cond_45
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->val$text:Ljava/lang/String;

    if-eqz v1, :cond_54

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->val$text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_54

    .line 620
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->val$text:Ljava/lang/String;

    goto :goto_5c

    :cond_54
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iget-object v1, v1, Lcom/mastermod/survey/ChatWindow$15;->val$answer:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 621
    :goto_5c
    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iget-object v2, v2, Lcom/mastermod/survey/ChatWindow$15;->val$bubble:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 622
    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iget-object v2, v2, Lcom/mastermod/survey/ChatWindow$15;->val$bubble:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 623
    iget-object v2, p0, Lcom/mastermod/survey/ChatWindow$15$1;->this$0:Lcom/mastermod/survey/ChatWindow$15;

    iget-boolean v2, v2, Lcom/mastermod/survey/ChatWindow$15;->val$newTurn:Z

    const-string v4, "assistant"

    if-eqz v2, :cond_7f

    .line 624
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v0

    filled-new-array {v4, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b2

    .line 626
    :cond_7f
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v3

    :goto_88
    if-ltz v2, :cond_a7

    .line 627
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a4

    .line 628
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 629
    goto :goto_a7

    .line 626
    :cond_a4
    add-int/lit8 v2, v2, -0x1

    goto :goto_88

    .line 632
    :cond_a7
    :goto_a7
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetHISTORY()Ljava/util/List;

    move-result-object v0

    filled-new-array {v4, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    :goto_b2
    return-void

    .line 613
    :cond_b3
    :goto_b3
    return-void
.end method
