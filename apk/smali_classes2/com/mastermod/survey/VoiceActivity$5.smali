.class Lcom/mastermod/survey/VoiceActivity$5;
.super Ljava/lang/Object;
.source "VoiceActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/VoiceActivity;->sendText(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/VoiceActivity;

.field final synthetic val$acc:Ljava/lang/StringBuilder;

.field final synthetic val$pending:Landroid/widget/TextView;

.field final synthetic val$side:I


# direct methods
.method constructor <init>(Lcom/mastermod/survey/VoiceActivity;Ljava/lang/StringBuilder;Landroid/widget/TextView;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 415
    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity$5;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iput-object p2, p0, Lcom/mastermod/survey/VoiceActivity$5;->val$acc:Ljava/lang/StringBuilder;

    iput-object p3, p0, Lcom/mastermod/survey/VoiceActivity$5;->val$pending:Landroid/widget/TextView;

    iput p4, p0, Lcom/mastermod/survey/VoiceActivity$5;->val$side:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 415
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/VoiceActivity$5;->invoke(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;)Lkotlin/Unit;
    .registers 4

    .line 418
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$5;->this$0:Lcom/mastermod/survey/VoiceActivity;

    new-instance v1, Lcom/mastermod/survey/VoiceActivity$5$1;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/VoiceActivity$5$1;-><init>(Lcom/mastermod/survey/VoiceActivity$5;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/VoiceActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 429
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
