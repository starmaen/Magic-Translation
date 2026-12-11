.class Lcom/mastermod/survey/ProvidersActivity$1;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProvidersActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$1;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 117
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$1;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mshowEditor(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 118
    return-void
.end method
