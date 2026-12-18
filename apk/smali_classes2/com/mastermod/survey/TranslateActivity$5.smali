.class Lcom/mastermod/survey/TranslateActivity$5;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;)V
    .registers 2

    .line 259
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$5;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 263
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$5;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Lcom/mastermod/survey/TranslateActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 264
    const-string v0, "translation"

    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$5;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {v1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$fgetout(Lcom/mastermod/survey/TranslateActivity;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 265
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$5;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string v0, "\u2705 \u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2a

    .line 267
    goto :goto_2b

    .line 266
    :catchall_2a
    move-exception p1

    .line 268
    :goto_2b
    return-void
.end method
