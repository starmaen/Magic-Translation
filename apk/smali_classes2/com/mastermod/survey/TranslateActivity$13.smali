.class Lcom/mastermod/survey/TranslateActivity$13;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Lcom/mastermod/survey/TranslateActivity$Done;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;

.field final synthetic val$chunks:Ljava/util/List;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 464
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$13;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iput-object p2, p0, Lcom/mastermod/survey/TranslateActivity$13;->val$chunks:Ljava/util/List;

    iput p3, p0, Lcom/mastermod/survey/TranslateActivity$13;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 467
    if-eqz p2, :cond_26

    .line 468
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$13;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$smerrMsg(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\u274c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 469
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$13;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string p2, "\u062a\u0648\u0642\u0641\u062a \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    invoke-static {p1, p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mfinishWork(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 470
    return-void

    .line 472
    :cond_26
    iget-object p2, p0, Lcom/mastermod/survey/TranslateActivity$13;->this$0:Lcom/mastermod/survey/TranslateActivity;

    if-nez p1, :cond_2d

    const-string p1, ""

    goto :goto_31

    :cond_2d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 473
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$13;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iget-object p2, p0, Lcom/mastermod/survey/TranslateActivity$13;->val$chunks:Ljava/util/List;

    iget v0, p0, Lcom/mastermod/survey/TranslateActivity$13;->val$i:I

    add-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mtranslateChunks(Lcom/mastermod/survey/TranslateActivity;Ljava/util/List;I)V

    .line 474
    return-void
.end method
