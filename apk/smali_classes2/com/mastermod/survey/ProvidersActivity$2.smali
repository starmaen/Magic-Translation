.class Lcom/mastermod/survey/ProvidersActivity$2;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity;->buildRow(Lcom/mastermod/survey/ProviderStore$Provider;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProvidersActivity;

.field final synthetic val$p:Lcom/mastermod/survey/ProviderStore$Provider;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 3

    .line 199
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$2;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 202
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$2;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mastermod/survey/ProviderStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 203
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$2;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2714 \u062a\u0645 \u0627\u0644\u062a\u0641\u0639\u064a\u0644: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 204
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 205
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$2;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 206
    return-void
.end method
