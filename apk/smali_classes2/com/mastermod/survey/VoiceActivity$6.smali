.class Lcom/mastermod/survey/VoiceActivity$6;
.super Ljava/lang/Object;
.source "VoiceActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/VoiceActivity;

.field final synthetic val$acc:Ljava/lang/StringBuilder;

.field final synthetic val$pending:Landroid/widget/TextView;

.field final synthetic val$side:I

.field final synthetic val$tgtLang:I


# direct methods
.method constructor <init>(Lcom/mastermod/survey/VoiceActivity;Landroid/widget/TextView;Ljava/lang/StringBuilder;II)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 432
    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iput-object p2, p0, Lcom/mastermod/survey/VoiceActivity$6;->val$pending:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mastermod/survey/VoiceActivity$6;->val$acc:Ljava/lang/StringBuilder;

    iput p4, p0, Lcom/mastermod/survey/VoiceActivity$6;->val$side:I

    iput p5, p0, Lcom/mastermod/survey/VoiceActivity$6;->val$tgtLang:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 432
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/VoiceActivity$6;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
    .registers 5

    .line 435
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$6;->this$0:Lcom/mastermod/survey/VoiceActivity;

    new-instance v1, Lcom/mastermod/survey/VoiceActivity$6$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/mastermod/survey/VoiceActivity$6$1;-><init>(Lcom/mastermod/survey/VoiceActivity$6;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/VoiceActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 455
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
