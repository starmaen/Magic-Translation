.class Lcom/mastermod/survey/GeminiSettings$7;
.super Ljava/lang/Object;
.source "GeminiSettings.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/GeminiSettings;->runTest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/GeminiSettings;

.field final synthetic val$chosen:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 341
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    iput-object p2, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$chosen:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 347
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$key:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_d

    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$key:Ljava/lang/String;

    goto :goto_11

    :cond_d
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->currentKey()Ljava/lang/String;

    move-result-object v1

    :goto_11
    invoke-static {v0, v1}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$mpingModelsList(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;)I

    move-result v0

    .line 348
    const v1, -0x21976

    const v2, -0xa61f5

    const-string v3, ")"

    const v4, -0x791054

    const/16 v5, 0xc8

    const v6, -0xe95cb6

    if-ne v0, v5, :cond_2e

    .line 349
    nop

    .line 350
    nop

    .line 351
    const-string v0, "\ud83d\udfe2  \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0645\u0648\u062b\u0651\u0642 \u2705 \u2014 \u062c\u0627\u0631\u064d \u0641\u062d\u0635 \u0627\u0644\u0646\u0645\u0648\u0630\u062c ..."

    move v8, v4

    move v7, v6

    goto :goto_48

    .line 352
    :cond_2e
    const/16 v7, 0x191

    const v8, -0x35a5b

    const v9, -0x23d9da

    if-eq v0, v7, :cond_f2

    const/16 v7, 0x193

    if-ne v0, v7, :cond_3e

    goto/16 :goto_f2

    .line 355
    :cond_3e
    const/16 v7, 0x1ad

    if-ne v0, v7, :cond_d5

    .line 356
    nop

    .line 357
    nop

    .line 358
    const-string v0, "\ud83d\udfe0  \u0627\u0644\u062d\u0635\u0629 \u0645\u0633\u062a\u0646\u0641\u062f\u0629 (429) \u2014 \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0645\u0642\u0628\u0648\u0644"

    move v8, v1

    move v7, v2

    .line 365
    :goto_48
    const-string v9, "auto"

    iget-object v10, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$chosen:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_58

    sget-object v9, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    goto :goto_5a

    :cond_58
    iget-object v9, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$chosen:Ljava/lang/String;

    .line 366
    :goto_5a
    iget-object v10, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    iget-object v11, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$key:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_67

    iget-object v11, p0, Lcom/mastermod/survey/GeminiSettings$7;->val$key:Ljava/lang/String;

    goto :goto_6b

    :cond_67
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->currentKey()Ljava/lang/String;

    move-result-object v11

    :goto_6b
    invoke-static {v10, v11, v9}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$mpingModel(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 371
    if-ne v10, v5, :cond_a4

    .line 372
    if-ne v7, v6, :cond_89

    .line 373
    nop

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ud83d\udfe2  \u0645\u062a\u0635\u0644 \u2014 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u064a\u0639\u0645\u0644: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 375
    move v1, v4

    goto :goto_ca

    .line 377
    :cond_89
    nop

    .line 378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2014 \u0627\u0644\u0646\u0645\u0648\u0630\u062c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 379
    move v6, v7

    move v1, v8

    goto :goto_ca

    .line 382
    :cond_a4
    if-ne v7, v6, :cond_a7

    goto :goto_a8

    :cond_a7
    move v2, v7

    .line 383
    :goto_a8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\ud83d\udfe1  \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u064a\u0639\u0645\u0644 \u0644\u0643\u0646 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0644\u0627 \u064a\u0633\u062a\u062c\u064a\u0628 ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u2192 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 385
    move v6, v2

    .line 388
    :goto_ca
    iget-object v2, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    new-instance v3, Lcom/mastermod/survey/GeminiSettings$7$1;

    invoke-direct {v3, p0, v6, v0, v1}, Lcom/mastermod/survey/GeminiSettings$7$1;-><init>(Lcom/mastermod/survey/GeminiSettings$7;ILjava/lang/String;I)V

    invoke-virtual {v2, v3}, Lcom/mastermod/survey/GeminiSettings;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 400
    return-void

    .line 360
    :cond_d5
    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\ud83d\udd34  \u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062e\u0627\u062f\u0645 ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v9, v0, v8}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$msetStatus(Lcom/mastermod/survey/GeminiSettings;ILjava/lang/String;I)V

    .line 361
    return-void

    .line 353
    :cond_f2
    :goto_f2
    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83d\udd34  \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646\u0647"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v9, v0, v8}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$msetStatus(Lcom/mastermod/survey/GeminiSettings;ILjava/lang/String;I)V

    .line 354
    return-void
.end method
