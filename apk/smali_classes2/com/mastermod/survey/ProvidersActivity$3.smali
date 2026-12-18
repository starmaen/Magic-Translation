.class Lcom/mastermod/survey/ProvidersActivity$3;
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

    .line 247
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$3;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$3;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 250
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$3;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$3;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-static {p1, v0}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mfetchAndPick(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 251
    return-void
.end method
