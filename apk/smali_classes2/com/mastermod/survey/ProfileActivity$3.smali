.class Lcom/mastermod/survey/ProfileActivity$3;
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

    .line 159
    iput-object p1, p0, Lcom/mastermod/survey/ProfileActivity$3;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 162
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->logout()V

    .line 163
    iget-object p1, p0, Lcom/mastermod/survey/ProfileActivity$3;->this$0:Lcom/mastermod/survey/ProfileActivity;

    const-string v0, "\u062a\u0645 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062e\u0631\u0648\u062c"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 165
    :try_start_f
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mastermod/survey/ProfileActivity$3;->this$0:Lcom/mastermod/survey/ProfileActivity;

    const-string v1, "com.mastermod.survey.LoginGateActivity"

    .line 166
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 167
    const v0, 0x10008000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 168
    iget-object v0, p0, Lcom/mastermod/survey/ProfileActivity$3;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-virtual {v0, p1}, Lcom/mastermod/survey/ProfileActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_28

    .line 170
    goto :goto_29

    .line 169
    :catchall_28
    move-exception p1

    .line 171
    :goto_29
    iget-object p1, p0, Lcom/mastermod/survey/ProfileActivity$3;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-virtual {p1}, Lcom/mastermod/survey/ProfileActivity;->finish()V

    .line 172
    return-void
.end method
