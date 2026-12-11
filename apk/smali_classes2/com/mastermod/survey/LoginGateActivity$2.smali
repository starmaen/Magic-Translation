.class Lcom/mastermod/survey/LoginGateActivity$2;
.super Ljava/lang/Object;
.source "LoginGateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LoginGateActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/LoginGateActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/LoginGateActivity;)V
    .registers 2

    .line 158
    iput-object p1, p0, Lcom/mastermod/survey/LoginGateActivity$2;->this$0:Lcom/mastermod/survey/LoginGateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 161
    iget-object p1, p0, Lcom/mastermod/survey/LoginGateActivity$2;->this$0:Lcom/mastermod/survey/LoginGateActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mastermod/survey/LoginGateActivity;->-$$Nest$mdoEmailLogin(Lcom/mastermod/survey/LoginGateActivity;Z)V

    .line 162
    return-void
.end method
