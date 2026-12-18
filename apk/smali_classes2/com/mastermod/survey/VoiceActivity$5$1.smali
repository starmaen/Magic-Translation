.class Lcom/mastermod/survey/VoiceActivity$5$1;
.super Ljava/lang/Object;
.source "VoiceActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/VoiceActivity$5;->invoke(Ljava/lang/String;)Lkotlin/Unit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/VoiceActivity$5;

.field final synthetic val$piece:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/VoiceActivity$5;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 418
    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iput-object p2, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->val$piece:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 421
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$5;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-virtual {v0}, Lcom/mastermod/survey/VoiceActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 422
    return-void

    .line 424
    :cond_b
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$5;->val$acc:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->val$piece:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$5;->val$pending:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget-object v1, v1, Lcom/mastermod/survey/VoiceActivity$5;->val$acc:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 426
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget-object v0, v0, Lcom/mastermod/survey/VoiceActivity$5;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget v1, v1, Lcom/mastermod/survey/VoiceActivity$5;->val$side:I

    if-nez v1, :cond_36

    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget-object v1, v1, Lcom/mastermod/survey/VoiceActivity$5;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-static {v1}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$fgetscrollB(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/ScrollView;

    move-result-object v1

    goto :goto_3e

    :cond_36
    iget-object v1, p0, Lcom/mastermod/survey/VoiceActivity$5$1;->this$1:Lcom/mastermod/survey/VoiceActivity$5;

    iget-object v1, v1, Lcom/mastermod/survey/VoiceActivity$5;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-static {v1}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$fgetscrollA(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/ScrollView;

    move-result-object v1

    :goto_3e
    invoke-static {v0, v1}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$mscrollDown(Lcom/mastermod/survey/VoiceActivity;Landroid/widget/ScrollView;)V

    .line 427
    return-void
.end method
