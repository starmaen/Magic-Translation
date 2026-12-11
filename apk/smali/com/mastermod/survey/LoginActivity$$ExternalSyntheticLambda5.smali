.class public final synthetic Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/LoginActivity;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/LoginActivity;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;->f$0:Lcom/mastermod/survey/LoginActivity;

    iput-object p2, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;->f$0:Lcom/mastermod/survey/LoginActivity;

    iget-object v1, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;->f$1:Landroid/view/View;

    iget-object p0, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;->f$2:Landroid/view/View;

    invoke-static {v0, v1, p0}, Lcom/mastermod/survey/LoginActivity;->playEntranceAnimations$lambda$10(Lcom/mastermod/survey/LoginActivity;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method
