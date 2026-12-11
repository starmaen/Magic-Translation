.class Lcom/mastermod/survey/ProvidersActivity$7;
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


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity;)V
    .registers 2

    .line 312
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 316
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const-string v2, "com.mastermod.survey.GeminiSettings"

    .line 317
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 316
    invoke-virtual {p1, v0}, Lcom/mastermod/survey/ProvidersActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 319
    goto :goto_14

    .line 318
    :catchall_13
    move-exception p1

    .line 320
    :goto_14
    return-void
.end method
