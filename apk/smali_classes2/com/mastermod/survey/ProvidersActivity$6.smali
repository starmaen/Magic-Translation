.class Lcom/mastermod/survey/ProvidersActivity$6;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity;->buildPlatform(Lcom/mastermod/survey/ProviderStore$Provider;Z)Landroid/view/View;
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
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 289
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$6;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$6;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 292
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$6;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 293
    const-string v0, "\u062d\u0630\u0641 \u0627\u0644\u0645\u0646\u0635\u0629"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$6;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u0630\u0641 \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\" \u0646\u0647\u0627\u0626\u064a\u064b\u0627\u061f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 294
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/mastermod/survey/ProvidersActivity$6$1;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/ProvidersActivity$6$1;-><init>(Lcom/mastermod/survey/ProvidersActivity$6;)V

    .line 295
    const-string v1, "\u062d\u0630\u0641"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 302
    const-string v0, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 303
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 304
    return-void
.end method
