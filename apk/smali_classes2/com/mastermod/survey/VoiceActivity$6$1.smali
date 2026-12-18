.class Lcom/mastermod/survey/VoiceActivity$6$1;
.super Ljava/lang/Object;
.source "VoiceActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/VoiceActivity$6;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/VoiceActivity$6;

.field final synthetic val$err:Ljava/lang/Object;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/VoiceActivity$6;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 435
    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iput-object p2, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->val$err:Ljava/lang/Object;

    iput-object p3, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 438
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$fputbusy(Lcom/mastermod/survey/VoiceActivity;Z)V

    .line 439
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-virtual {v0}, Lcom/mastermod/survey/VoiceActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 440
    return-void

    .line 442
    :cond_13
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->val$err:Ljava/lang/Object;

    if-eqz v0, :cond_42

    .line 443
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$6;->val$pending:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->val$err:Ljava/lang/Object;

    invoke-static {v1}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$smerrMsg(Ljava/lang/Object;)Ljava/lang/String;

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

    .line 444
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$6;->val$pending:Landroid/widget/TextView;

    const v1, -0x35a5b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 445
    return-void

    .line 447
    :cond_42
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->val$text:Ljava/lang/String;

    if-eqz v0, :cond_55

    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->val$text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_55

    .line 448
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->val$text:Ljava/lang/String;

    goto :goto_5d

    :cond_55
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$6;->val$acc:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5d
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 449
    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v1, v1, Lcom/mastermod/survey/VoiceActivity$6;->val$pending:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83d\udd0a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v1, v1, Lcom/mastermod/survey/VoiceActivity$6;->val$pending:Landroid/widget/TextView;

    const v2, -0x1d1710

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 451
    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v1, v1, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iget-object v2, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget v2, v2, Lcom/mastermod/survey/VoiceActivity$6;->val$side:I

    if-nez v2, :cond_98

    iget-object v2, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v2, v2, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-static {v2}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$fgetscrollB(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    goto :goto_a0

    :cond_98
    iget-object v2, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v2, v2, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-static {v2}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$fgetscrollA(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/ScrollView;

    move-result-object v2

    :goto_a0
    invoke-static {v1, v2}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$mscrollDown(Lcom/mastermod/survey/VoiceActivity;Landroid/widget/ScrollView;)V

    .line 452
    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v1, v1, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iget-object v2, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget-object v2, v2, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iget-object v3, p0, Lcom/mastermod/survey/VoiceActivity$6$1;->this$1:Lcom/mastermod/survey/VoiceActivity$6;

    iget v3, v3, Lcom/mastermod/survey/VoiceActivity$6;->val$tgtLang:I

    invoke-static {v2, v3}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$mcode(Lcom/mastermod/survey/VoiceActivity;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$mspeak(Lcom/mastermod/survey/VoiceActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    return-void
.end method
