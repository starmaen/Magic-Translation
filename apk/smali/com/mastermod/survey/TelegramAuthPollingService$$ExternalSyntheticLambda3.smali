.class public final synthetic Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/TelegramAuthPollingService;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/TelegramAuthPollingService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda3;->f$0:Lcom/mastermod/survey/TelegramAuthPollingService;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda3;->f$0:Lcom/mastermod/survey/TelegramAuthPollingService;

    invoke-static {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->prefs_delegate$lambda$0(Lcom/mastermod/survey/TelegramAuthPollingService;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
