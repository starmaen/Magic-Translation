.class Lcom/mastermod/survey/ProvidersActivity$11$1;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity$11;->onResult(ZLjava/util/List;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/ProvidersActivity$11;

.field final synthetic val$arr:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity$11;[Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 512
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->val$arr:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 515
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->val$arr:[Ljava/lang/String;

    aget-object p2, v0, p2

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    .line 516
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-static {p1, p2}, Lcom/mastermod/survey/ProviderStore;->save(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 517
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p2, p2, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/mastermod/survey/ProviderStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 518
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p2, p2, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object v0, v0, Lcom/mastermod/survey/ProvidersActivity$11;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2714 \u062a\u0645 \u0627\u0644\u062a\u0641\u0639\u064a\u0644: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " \u2022 "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 520
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 521
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$fputexpandedId(Lcom/mastermod/survey/ProvidersActivity;Ljava/lang/String;)V

    .line 522
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$11$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$11;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$11;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 523
    return-void
.end method
