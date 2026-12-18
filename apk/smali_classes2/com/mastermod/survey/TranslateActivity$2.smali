.class Lcom/mastermod/survey/TranslateActivity$2;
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

    .line 187
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$2;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 191
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$2;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Lcom/mastermod/survey/TranslateActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 192
    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    .line 193
    if-eqz p1, :cond_2e

    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-lez v0, :cond_2e

    .line 194
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$2;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {v0}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$fgetinput(Lcom/mastermod/survey/TranslateActivity;)Landroid/widget/EditText;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$2;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-virtual {p1, v1}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    .line 197
    :cond_2e
    goto :goto_30

    .line 196
    :catchall_2f
    move-exception p1

    .line 198
    :goto_30
    return-void
.end method
