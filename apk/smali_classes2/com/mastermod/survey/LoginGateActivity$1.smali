.class Lcom/mastermod/survey/LoginGateActivity$1;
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

    .line 123
    iput-object p1, p0, Lcom/mastermod/survey/LoginGateActivity$1;->this$0:Lcom/mastermod/survey/LoginGateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 126
    iget-object p1, p0, Lcom/mastermod/survey/LoginGateActivity$1;->this$0:Lcom/mastermod/survey/LoginGateActivity;

    invoke-static {p1}, Lcom/mastermod/survey/LoginGateActivity;->-$$Nest$mpickGoogle(Lcom/mastermod/survey/LoginGateActivity;)V

    .line 127
    return-void
.end method
