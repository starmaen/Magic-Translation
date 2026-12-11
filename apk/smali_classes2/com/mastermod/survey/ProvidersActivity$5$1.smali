.class Lcom/mastermod/survey/ProvidersActivity$5$1;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/ProvidersActivity$5;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity$5;)V
    .registers 2

    .line 252
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$5$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 255
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$5$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$5;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$5;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$5$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$5;

    iget-object p2, p2, Lcom/mastermod/survey/ProvidersActivity$5;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object p2, p2, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/mastermod/survey/ProviderStore;->delete(Landroid/content/Context;Ljava/lang/String;)V

    .line 256
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$5$1;->this$1:Lcom/mastermod/survey/ProvidersActivity$5;

    iget-object p1, p1, Lcom/mastermod/survey/ProvidersActivity$5;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 257
    return-void
.end method
