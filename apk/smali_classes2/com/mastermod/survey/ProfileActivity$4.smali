.class Lcom/mastermod/survey/ProfileActivity$4;
.super Ljava/lang/Object;
.source "ProfileActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProfileActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProfileActivity;)V
    .registers 2

    .line 177
    iput-object p1, p0, Lcom/mastermod/survey/ProfileActivity$4;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 181
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/ProfileActivity$4;->this$0:Lcom/mastermod/survey/ProfileActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/ProfileActivity$4;->this$0:Lcom/mastermod/survey/ProfileActivity;

    const-string v2, "com.mastermod.survey.LoginGateActivity"

    .line 182
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 181
    invoke-virtual {p1, v0}, Lcom/mastermod/survey/ProfileActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 184
    goto :goto_14

    .line 183
    :catchall_13
    move-exception p1

    .line 185
    :goto_14
    return-void
.end method
