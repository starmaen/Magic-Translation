.class Lcom/mastermod/survey/LoginGateActivity$4;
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

    .line 193
    iput-object p1, p0, Lcom/mastermod/survey/LoginGateActivity$4;->this$0:Lcom/mastermod/survey/LoginGateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 196
    iget-object p1, p0, Lcom/mastermod/survey/LoginGateActivity$4;->this$0:Lcom/mastermod/survey/LoginGateActivity;

    const-string v0, "guest"

    const-string v1, "\u0636\u064a\u0641"

    invoke-static {p1, v0, v1}, Lcom/mastermod/survey/LoginGateActivity;->-$$Nest$mfinishLogin(Lcom/mastermod/survey/LoginGateActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    return-void
.end method
