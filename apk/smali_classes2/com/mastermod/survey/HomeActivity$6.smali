.class Lcom/mastermod/survey/HomeActivity$6;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/HomeActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/HomeActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/HomeActivity;)V
    .registers 2

    .line 170
    iput-object p1, p0, Lcom/mastermod/survey/HomeActivity$6;->this$0:Lcom/mastermod/survey/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 174
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/HomeActivity$6;->this$0:Lcom/mastermod/survey/HomeActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/HomeActivity$6;->this$0:Lcom/mastermod/survey/HomeActivity;

    const-class v2, Lcom/mastermod/survey/VoiceActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/mastermod/survey/HomeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 177
    goto :goto_1c

    .line 175
    :catchall_f
    move-exception p1

    .line 176
    iget-object p1, p0, Lcom/mastermod/survey/HomeActivity$6;->this$0:Lcom/mastermod/survey/HomeActivity;

    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0635\u0648\u062a\u064a\u0629"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 178
    :goto_1c
    return-void
.end method
