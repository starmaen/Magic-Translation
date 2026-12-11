.class Lcom/mastermod/survey/ProvidersActivity$8$1;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity$8;->onResult(ZLjava/util/List;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/ProvidersActivity$8;

.field final synthetic val$arr:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity$8;[Ljava/lang/String;)V
    .registers 3

    .line 387
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->val$arr:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 390
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->val$arr:[Ljava/lang/String;

    aget-object p2, v0, p2

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    .line 391
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-static {p1, p2}, Lcom/mastermod/survey/ProviderStore;->save(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 392
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProviderStore;->activeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p2, p2, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_36

    .line 393
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p2, p2, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/mastermod/survey/ProviderStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 395
    :cond_36
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$8;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p2, p2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2705 \u0627\u0644\u0646\u0645\u0648\u0630\u062c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 396
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 397
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$8$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$8;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$8;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 398
    return-void
.end method
