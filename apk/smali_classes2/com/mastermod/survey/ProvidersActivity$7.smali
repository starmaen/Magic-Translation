.class Lcom/mastermod/survey/ProvidersActivity$7;
.super Ljava/lang/Object;
.source "ProvidersActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProvidersActivity;->showEditor(Lcom/mastermod/survey/ProviderStore$Provider;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProvidersActivity;

.field final synthetic val$baseE:Landroid/widget/EditText;

.field final synthetic val$existing:Lcom/mastermod/survey/ProviderStore$Provider;

.field final synthetic val$keyE:Landroid/widget/EditText;

.field final synthetic val$modelE:Landroid/widget/EditText;

.field final synthetic val$nameE:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .registers 7

    .line 336
    iput-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    iput-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$existing:Lcom/mastermod/survey/ProviderStore$Provider;

    iput-object p3, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$nameE:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$baseE:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$keyE:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$modelE:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 339
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$existing:Lcom/mastermod/survey/ProviderStore$Provider;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$existing:Lcom/mastermod/survey/ProviderStore$Provider;

    goto :goto_c

    :cond_7
    new-instance p1, Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p1}, Lcom/mastermod/survey/ProviderStore$Provider;-><init>()V

    .line 340
    :goto_c
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$existing:Lcom/mastermod/survey/ProviderStore$Provider;

    if-nez p2, :cond_21

    .line 341
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    .line 342
    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    .line 343
    const-string p2, "auto"

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->format:Ljava/lang/String;

    .line 345
    :cond_21
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$nameE:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    .line 346
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$baseE:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/mastermod/survey/ProviderStore;->normalizeBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    .line 347
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$keyE:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    .line 348
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->val$modelE:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    .line 349
    iget-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_6d

    .line 350
    const-string p2, "\u0645\u0632\u0648\u062f"

    iput-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    .line 352
    :cond_6d
    iget-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_8e

    iget-object p2, p1, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_7e

    goto :goto_8e

    .line 357
    :cond_7e
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p2, p1}, Lcom/mastermod/survey/ProviderStore;->save(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 358
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p2}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mrefresh(Lcom/mastermod/survey/ProvidersActivity;)V

    .line 360
    iget-object p2, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    invoke-static {p2, p1}, Lcom/mastermod/survey/ProvidersActivity;->-$$Nest$mfetchAndPick(Lcom/mastermod/survey/ProvidersActivity;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 361
    return-void

    .line 353
    :cond_8e
    :goto_8e
    iget-object p1, p0, Lcom/mastermod/survey/ProvidersActivity$7;->this$0:Lcom/mastermod/survey/ProvidersActivity;

    const-string p2, "\u0627\u0644\u0631\u0627\u0628\u0637 \u0648\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0645\u0637\u0644\u0648\u0628\u0627\u0646"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 354
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 355
    return-void
.end method
