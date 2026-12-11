.class public final Lcom/mastermod/survey/AccountActivity$fetchAccount$1;
.super Ljava/lang/Object;
.source "AccountActivity.kt"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/AccountActivity;->fetchAccount()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\nH\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/mastermod/survey/AccountActivity$fetchAccount$1",
        "Lokhttp3/Callback;",
        "onFailure",
        "",
        "call",
        "Lokhttp3/Call;",
        "e",
        "Ljava/io/IOException;",
        "onResponse",
        "response",
        "Lokhttp3/Response;",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/AccountActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/AccountActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1;->this$0:Lcom/mastermod/survey/AccountActivity;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final onFailure$lambda$0(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;)V
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/mastermod/survey/AccountActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/AccountActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p1}, Lokhttp3/Call;->isCanceled()Z

    move-result p1

    if-nez p1, :cond_1

    .line 74
    invoke-static {p0}, Lcom/mastermod/survey/AccountActivity;->access$getTvInfo$p(Lcom/mastermod/survey/AccountActivity;)Landroid/widget/TextView;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "tvInfo"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    const-string/jumbo p1, "\u26a0\ufe0f \u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062e\u0627\u062f\u0645. \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a \u0648\u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627."

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method static final onResponse$lambda$2$lambda$1(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;Lokhttp3/Response;Ljava/lang/String;)V
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/mastermod/survey/AccountActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/mastermod/survey/AccountActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-interface {p1}, Lokhttp3/Call;->isCanceled()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_2

    .line 84
    :cond_0
    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result p1

    const/16 p2, 0xc8

    const/4 v0, 0x0

    const-string v1, "tvInfo"

    if-eq p1, p2, :cond_3

    const/16 p2, 0x191

    if-eq p1, p2, :cond_2

    .line 94
    invoke-static {p0}, Lcom/mastermod/survey/AccountActivity;->access$getTvInfo$p(Lcom/mastermod/survey/AccountActivity;)Landroid/widget/TextView;

    move-result-object p0

    if-nez p0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    const-string/jumbo p0, "\u26a0\ufe0f \u062a\u0639\u0630\u0651\u0631 \u062c\u0644\u0628 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062d\u0633\u0627\u0628. \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627."

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 91
    :cond_2
    sget-object p1, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    invoke-virtual {p1}, Lcom/mastermod/survey/AuthManager;->logout()V

    .line 92
    invoke-virtual {p0}, Lcom/mastermod/survey/AccountActivity;->finish()V

    return-void

    .line 86
    :cond_3
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/mastermod/survey/AccountActivity;->access$showAccount(Lcom/mastermod/survey/AccountActivity;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 88
    :catch_0
    invoke-static {p0}, Lcom/mastermod/survey/AccountActivity;->access$getTvInfo$p(Lcom/mastermod/survey/AccountActivity;)Landroid/widget/TextView;

    move-result-object p0

    if-nez p0, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v0, p0

    :goto_1
    const-string/jumbo p0, "\u26a0\ufe0f \u0627\u0633\u062a\u0644\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0628\u064a\u0627\u0646\u0627\u062a \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629 \u0645\u0646 \u0627\u0644\u062e\u0627\u062f\u0645."

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_2
    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 1

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "e"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    iget-object p0, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1;->this$0:Lcom/mastermod/survey/AccountActivity;

    new-instance p2, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;)V

    invoke-virtual {p0, p2}, Lcom/mastermod/survey/AccountActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 4

    const-string v0, ""

    const-string v1, "call"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "response"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    check-cast p2, Ljava/io/Closeable;

    iget-object p0, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1;->this$0:Lcom/mastermod/survey/AccountActivity;

    :try_start_0
    move-object v1, p2

    check-cast v1, Lokhttp3/Response;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    .line 81
    :try_start_1
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v3

    .line 82
    :catch_0
    :goto_1
    :try_start_2
    new-instance v3, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1, v1, v0}, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;-><init>(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;Lokhttp3/Response;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/mastermod/survey/AccountActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 97
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 80
    invoke-static {p2, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
.end method
