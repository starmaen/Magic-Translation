.class Lcom/mastermod/survey/TranslateActivity$15;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Lcom/mastermod/survey/TranslateActivity$Done;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->translateImage(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;)V
    .registers 2

    .line 551
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$15;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 554
    if-eqz p2, :cond_26

    .line 555
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$15;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$smerrMsg(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u274c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 556
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$15;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string p2, "\u0641\u0634\u0644\u062a \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    invoke-static {p1, p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mfinishWork(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    goto :goto_6c

    .line 558
    :cond_26
    iget-object p2, p0, Lcom/mastermod/survey/TranslateActivity$15;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string v0, ""

    if-nez p1, :cond_2e

    move-object p1, v0

    goto :goto_32

    :cond_2e
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_32
    invoke-static {p2, p1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 559
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$15;->this$0:Lcom/mastermod/survey/TranslateActivity;

    sget-object p2, Lcom/mastermod/survey/GeminiChat;->lastProviderName:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_55

    .line 560
    sget-object p2, Lcom/mastermod/survey/GeminiChat;->lastProviderName:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " \u2014 \u0639\u0628\u0631 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_56

    :cond_55
    nop

    :goto_56
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2705 \u062a\u0645\u062a \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 559
    invoke-static {p1, p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mfinishWork(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 562
    :goto_6c
    return-void
.end method
