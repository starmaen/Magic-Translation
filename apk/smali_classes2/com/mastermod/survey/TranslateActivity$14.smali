.class Lcom/mastermod/survey/TranslateActivity$14;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;Landroid/net/Uri;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 531
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$14;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iput-object p2, p0, Lcom/mastermod/survey/TranslateActivity$14;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 535
    :try_start_0
    const-string v0, "image"

    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$14;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {v1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$fgetmode(Lcom/mastermod/survey/TranslateActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 536
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$14;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$14;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mtranslateImage(Lcom/mastermod/survey/TranslateActivity;Landroid/net/Uri;)V

    goto :goto_1d

    .line 538
    :cond_16
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$14;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$14;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mtranslateDoc(Lcom/mastermod/survey/TranslateActivity;Landroid/net/Uri;)V
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    .line 543
    :goto_1d
    goto :goto_46

    .line 540
    :catchall_1e
    move-exception v0

    .line 541
    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$14;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\n\u274c \u062a\u0639\u0630\u0651\u0631\u062a \u0645\u0639\u0627\u0644\u062c\u0629 \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 542
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$14;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string v1, "\u0641\u0634\u0644"

    invoke-static {v0, v1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mfinishWork(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 544
    :goto_46
    return-void
.end method
