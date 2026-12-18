.class Lcom/mastermod/survey/ProvidersActivity$11;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Lcom/mastermod/survey/ProviderStore$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity;->fetchAndPick(Lcom/mastermod/survey/ProviderStore$Provider;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/mastermod/survey/ProviderStore$Callback<",
        "Ljava/util/List<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProvidersActivity;

.field final synthetic val$p:Lcom/mastermod/survey/ProviderStore$Provider;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 493
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResult(ZLjava/lang/Object;Ljava/lang/String;)V
    .registers 4

    .line 493
    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mastermod/survey/ProvidersActivity$11;->onResult(ZLjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(ZLjava/util/List;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 496
    if-eqz p1, :cond_9f

    if-eqz p2, :cond_9f

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    goto/16 :goto_9f

    .line 503
    :cond_c
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    const/4 p3, 0x0

    if-eqz p1, :cond_5b

    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_5b

    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5b

    .line 504
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    .line 505
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2705 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " \u0646\u0645\u0648\u0630\u062c \u2014 \u0627\u0644\u062d\u0627\u0644\u064a: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 504
    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 505
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 506
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 507
    return-void

    .line 509
    :cond_5b
    new-array p1, p3, [Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 510
    new-instance p3, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 511
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0627\u062e\u062a\u0631 \u0627\u0644\u0646\u0645\u0648\u0630\u062c ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/mastermod/survey/ProvidersActivity$11$1;

    invoke-direct {p3, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$11$1;-><init>(Lcom/mastermod/survey/ProvidersActivity$11;[Ljava/lang/String;)V

    .line 512
    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 525
    const-string p2, "\u0644\u0627\u062d\u0642\u064b\u0627"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 526
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 527
    return-void

    .line 497
    :cond_9f
    :goto_9f
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const-string p2, "\u062a\u0639\u0630\u0651\u0631 \u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0631\u0627\u0628\u0637/\u0627\u0644\u0645\u0641\u062a\u0627\u062d (\u0642\u062f \u064a\u062d\u062a\u0627\u062c \u0627\u0644\u0645\u0646\u0635\u0629 VPN)"

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 499
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 500
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 501
    return-void
.end method
