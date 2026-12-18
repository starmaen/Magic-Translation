.class Lcom/mastermod/survey/ProvidersActivity$8;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity;->modelRow(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;ZZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProvidersActivity;

.field final synthetic val$builtin:Z

.field final synthetic val$p:Lcom/mastermod/survey/ProviderStore$Provider;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity;ZLjava/lang/String;Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 355
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-boolean p2, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$builtin:Z

    iput-object p3, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$text:Ljava/lang/String;

    iput-object p4, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 358
    iget-boolean p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$builtin:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_45

    .line 360
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$text:Ljava/lang/String;

    const-string v1, "auto"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$text:Ljava/lang/String;

    const-string v2, "\u2699\ufe0f"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_1c

    :cond_1a
    iget-object v1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$text:Ljava/lang/String;

    :cond_1c
    :goto_1c
    invoke-static {v1}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 361
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const-string v1, "builtin_gemini"

    invoke-static {p1, v1}, Lcom/mastermod/survey/ProviderStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 362
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    sget-object v1, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2714 Google Gemini \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 363
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_87

    .line 365
    :cond_45
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$text:Ljava/lang/String;

    iput-object v1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    .line 366
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object v1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-static {p1, v1}, Lcom/mastermod/survey/ProviderStore;->save(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 367
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object v1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v1, v1, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/mastermod/survey/ProviderStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 368
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object v1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v1, v1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$text:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2714 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u2022 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 369
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 371
    :goto_87
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$fputexpandedId(Lcom/mastermod/survey/ProvidersActivity;Ljava/lang/String;)V

    .line 372
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 373
    return-void
.end method
