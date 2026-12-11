.class public final Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "FloatingService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/FloatingService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/mastermod/survey/FloatingService$systemDialogsReceiver$1",
        "Landroid/content/BroadcastReceiver;",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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
.field final synthetic this$0:Lcom/mastermod/survey/FloatingService;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/FloatingService;)V
    .locals 0

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;->this$0:Lcom/mastermod/survey/FloatingService;

    .line 46
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static final onReceive$lambda$1(Lcom/mastermod/survey/FloatingService;)V
    .locals 3

    .line 59
    invoke-static {p0}, Lcom/mastermod/survey/FloatingService;->access$getChatOverlay$p(Lcom/mastermod/survey/FloatingService;)Lcom/mastermod/survey/ChatOverlay;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 60
    invoke-virtual {p0}, Lcom/mastermod/survey/ChatOverlay;->isChatOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 61
    invoke-static {p0, v2, v0, v1}, Lcom/mastermod/survey/ChatOverlay;->closeChat$default(Lcom/mastermod/survey/ChatOverlay;ZILjava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 48
    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    const-string v4, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_1

    .line 52
    :cond_1
    const-string v3, "reason"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 53
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "ROOT"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "toLowerCase(...)"

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v5, :cond_2

    const/4 v9, 0x4

    const/4 v10, 0x0

    .line 54
    const-string v6, "_"

    const-string v7, ""

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_2

    const/4 v15, 0x4

    const/16 v16, 0x0

    .line 55
    const-string v12, "-"

    const-string v13, ""

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_7

    .line 57
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v3, 0x14e36b4d

    if-eq v1, v3, :cond_5

    const v3, 0x1f98ed79

    if-eq v1, v3, :cond_4

    const v3, 0x41218920

    if-eq v1, v3, :cond_3

    goto :goto_1

    :cond_3
    const-string v1, "homekey"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_1

    :cond_4
    const-string v1, "overview"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_1

    :cond_5
    const-string v1, "recentapps"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 58
    :cond_6
    iget-object v1, v0, Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;->this$0:Lcom/mastermod/survey/FloatingService;

    invoke-static {v1}, Lcom/mastermod/survey/FloatingService;->access$getMain$p(Lcom/mastermod/survey/FloatingService;)Landroid/os/Handler;

    move-result-object v1

    iget-object v0, v0, Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;->this$0:Lcom/mastermod/survey/FloatingService;

    new-instance v2, Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_7
    :goto_1
    return-void
.end method
