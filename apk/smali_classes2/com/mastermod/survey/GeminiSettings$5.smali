.class Lcom/mastermod/survey/GeminiSettings$5;
.super Ljava/lang/Object;
.source "GeminiSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/GeminiSettings;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/GeminiSettings;

.field final synthetic val$mode:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiSettings;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 250
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$5;->this$0:Lcom/mastermod/survey/GeminiSettings;

    iput-object p2, p0, Lcom/mastermod/survey/GeminiSettings$5;->val$mode:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 254
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$5;->this$0:Lcom/mastermod/survey/GeminiSettings;

    const-class v1, Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 255
    const-string v0, "mode"

    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$5;->val$mode:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 256
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$5;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-virtual {v0, p1}, Lcom/mastermod/survey/GeminiSettings;->startActivity(Landroid/content/Intent;)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 258
    goto :goto_17

    .line 257
    :catchall_16
    move-exception p1

    .line 259
    :goto_17
    return-void
.end method
