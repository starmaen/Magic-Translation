.class Lcom/mastermod/survey/ProvidersActivity$2;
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

.field final synthetic val$expanded:Z

.field final synthetic val$p:Lcom/mastermod/survey/ProviderStore$Provider;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity;ZLcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$2;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-boolean p2, p0, Lcom/mastermod/survey/ProvidersActivity$2;->val$expanded:Z

    iput-object p3, p0, Lcom/mastermod/survey/ProvidersActivity$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 193
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$2;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iget-boolean v0, p0, Lcom/mastermod/survey/ProvidersActivity$2;->val$expanded:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_c

    :cond_8
    iget-object v0, p0, Lcom/mastermod/survey/ProvidersActivity$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    :goto_c
    invoke-static {p1, v0}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$fputexpandedId(Lcom/mastermod/survey/ProvidersActivity;Ljava/lang/String;)V

    .line 194
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$2;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 195
    return-void
.end method
