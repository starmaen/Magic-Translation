.class Lcom/mastermod/survey/LensOverlay$8;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 409
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 413
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 414
    const-string v0, "translation"

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetlastTranslation()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 415
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$8;->val$ctx:Landroid/content/Context;

    const-string v0, "\u2705 \u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_24

    .line 417
    goto :goto_25

    .line 416
    :catchall_24
    move-exception p1

    .line 418
    :goto_25
    return-void
.end method
