.class Lcom/mastermod/survey/ProvidersActivity$8;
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

    .line 369
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResult(ZLjava/lang/Object;Ljava/lang/String;)V
    .registers 4

    .line 369
    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mastermod/survey/ProvidersActivity$8;->onResult(ZLjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(ZLjava/util/List;Ljava/lang/String;)V
    .registers 6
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

    .line 372
    if-eqz p1, :cond_91

    if-eqz p2, :cond_91

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    goto/16 :goto_91

    .line 378
    :cond_c
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    const/4 p3, 0x0

    if-eqz p1, :cond_4d

    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_4d

    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p1, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4d

    .line 379
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p2, p2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2705 \u062a\u0645 \u0627\u0644\u062d\u0641\u0638 \u2014 \u0627\u0644\u0646\u0645\u0648\u0630\u062c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 380
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 381
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 382
    return-void

    .line 384
    :cond_4d
    new-array p1, p3, [Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 385
    new-instance p3, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 386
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

    new-instance p3, Lcom/mastermod/survey/ProvidersActivity$8$1;

    invoke-direct {p3, p0, p1}, Lcom/mastermod/survey/ProvidersActivity$8$1;-><init>(Lcom/mastermod/survey/ProvidersActivity$8;[Ljava/lang/String;)V

    .line 387
    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 400
    const-string p2, "\u0644\u0627\u062d\u0642\u064b\u0627"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 401
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 402
    return-void

    .line 373
    :cond_91
    :goto_91
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const-string p2, "\u062a\u0639\u0630\u0651\u0631 \u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u2014 \u0627\u0643\u062a\u0628 \u0627\u0633\u0645 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u064a\u062f\u0648\u064a\u064b\u0627 \u0628\u0627\u0644\u062a\u0639\u062f\u064a\u0644"

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 374
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 375
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 376
    return-void
.end method
