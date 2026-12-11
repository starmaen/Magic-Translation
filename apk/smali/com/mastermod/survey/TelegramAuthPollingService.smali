.class public final Lcom/mastermod/survey/TelegramAuthPollingService;
.super Landroid/app/Service;
.source "TelegramAuthPollingService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/TelegramAuthPollingService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTelegramAuthPollingService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TelegramAuthPollingService.kt\ncom/mastermod/survey/TelegramAuthPollingService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,308:1\n1#2:309\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u0000 -2\u00020\u0001:\u0001-B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u0016J\u0008\u0010\u001a\u001a\u00020\u001bH\u0016J\"\u0010\u001c\u001a\u00020\u001d2\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001e\u001a\u00020\u001d2\u0006\u0010\u001f\u001a\u00020\u001dH\u0016J\u0008\u0010 \u001a\u00020\u001bH\u0002J\u0010\u0010!\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020#H\u0002J\u0010\u0010$\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u000eH\u0002J\u0008\u0010&\u001a\u00020\u001bH\u0002J\u0008\u0010\'\u001a\u00020\u001bH\u0002J\u0008\u0010(\u001a\u00020)H\u0002J\u0008\u0010*\u001a\u00020)H\u0002J\u0008\u0010+\u001a\u00020)H\u0002J\u0008\u0010,\u001a\u00020\u001bH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R#\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006."
    }
    d2 = {
        "Lcom/mastermod/survey/TelegramAuthPollingService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "main",
        "Landroid/os/Handler;",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "getPrefs",
        "()Landroid/content/SharedPreferences;",
        "prefs$delegate",
        "Lkotlin/Lazy;",
        "authCode",
        "",
        "requestInFlight",
        "",
        "pollScheduled",
        "terminal",
        "foregroundStarted",
        "pollRunnable",
        "Ljava/lang/Runnable;",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "onStartCommand",
        "",
        "flags",
        "startId",
        "pollOnce",
        "schedulePoll",
        "delayMs",
        "",
        "finishSuccess",
        "token",
        "finishExpired",
        "createNotificationChannel",
        "buildWaitingNotification",
        "Landroid/app/Notification;",
        "buildSuccessNotification",
        "buildExpiredNotification",
        "onDestroy",
        "Companion",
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


# static fields
.field private static final CHANNEL_ID:Ljava/lang/String; = "mastermod_telegram_auth"

.field public static final Companion:Lcom/mastermod/survey/TelegramAuthPollingService$Companion;

.field private static final EXPIRED_REQUEST_CODE:I = 0x23f4

.field public static final EXTRA_BOT_URL:Ljava/lang/String; = "telegram_auth_bot_url"

.field public static final EXTRA_CODE:Ljava/lang/String; = "telegram_auth_code"

.field private static final POLL_INTERVAL_MS:J = 0x7d0L

.field public static final PREFS_NAME:Ljava/lang/String; = "telegram_auth_session"

.field public static final PREF_BOT_URL:Ljava/lang/String; = "pending_bot_url"

.field public static final PREF_CODE:Ljava/lang/String; = "pending_code"

.field public static final PREF_SERVICE_FAILED:Ljava/lang/String; = "auth_service_failed"

.field public static final PREF_SUCCESS_PENDING:Ljava/lang/String; = "pending_success_notification"

.field public static final PREF_WAITING:Ljava/lang/String; = "pending_waiting"

.field private static final STATUS_NOTIFICATION_ID:I = 0x23f2

.field private static final SUCCESS_REQUEST_CODE:I = 0x23f3

.field private static final TAG:Ljava/lang/String; = "MastermodAuthPoll"

.field private static final WAITING_NOTIFICATION_ID:I = 0x23f1


# instance fields
.field private authCode:Ljava/lang/String;

.field private foregroundStarted:Z

.field private final main:Landroid/os/Handler;

.field private final pollRunnable:Ljava/lang/Runnable;

.field private pollScheduled:Z

.field private final prefs$delegate:Lkotlin/Lazy;

.field private requestInFlight:Z

.field private terminal:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mastermod/survey/TelegramAuthPollingService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mastermod/survey/TelegramAuthPollingService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/mastermod/survey/TelegramAuthPollingService;->Companion:Lcom/mastermod/survey/TelegramAuthPollingService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    .line 26
    new-instance v0, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda3;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->prefs$delegate:Lkotlin/Lazy;

    .line 27
    const-string v0, ""

    iput-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    .line 33
    new-instance v0, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda4;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;)V

    iput-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->pollRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private final buildExpiredNotification()Landroid/app/Notification;
    .locals 3

    .line 225
    new-instance v0, Landroid/content/Intent;

    check-cast p0, Landroid/content/Context;

    const-class v1, Lcom/mastermod/survey/LoginGateActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x14000000

    .line 226
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/16 v1, 0x23f4

    const/high16 v2, 0xc000000

    .line 228
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 234
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    const-string v2, "mastermod_telegram_auth"

    invoke-direct {v1, p0, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 235
    sget p0, Lcom/mastermod/survey/R$mipmap;->ic_launcher:I

    invoke-virtual {v1, p0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 236
    const-string/jumbo v1, "\u0627\u0646\u062a\u0647\u062a \u0645\u0647\u0644\u0629 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 237
    const-string/jumbo v1, "\u0627\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0648\u062d\u0627\u0648\u0644 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 238
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 239
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 240
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v0, 0x0

    .line 241
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 242
    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string v0, "build(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final buildSuccessNotification()Landroid/app/Notification;
    .locals 4

    .line 203
    new-instance v0, Landroid/content/Intent;

    check-cast p0, Landroid/content/Context;

    const-class v1, Lcom/mastermod/survey/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 204
    const-string v1, "com.mastermod.survey.POST_LOGIN_PERMISSION_FLOW"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const v1, 0x10008000

    .line 205
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/16 v1, 0x23f3

    const/high16 v3, 0xc000000

    .line 207
    invoke-static {p0, v1, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 213
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    const-string v3, "mastermod_telegram_auth"

    invoke-direct {v1, p0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 214
    sget p0, Lcom/mastermod/survey/R$mipmap;->ic_launcher:I

    invoke-virtual {v1, p0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 215
    const-string/jumbo v1, "\u062a\u0645 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u0646\u062c\u0627\u062d"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 216
    const-string/jumbo v1, "\u0627\u0636\u063a\u0637 \u0644\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 Mastermod Survey"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 217
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 218
    invoke-virtual {p0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 219
    invoke-virtual {p0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 220
    invoke-virtual {p0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 221
    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string v0, "build(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final buildWaitingNotification()Landroid/app/Notification;
    .locals 2

    .line 192
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    check-cast p0, Landroid/content/Context;

    const-string v1, "mastermod_telegram_auth"

    invoke-direct {v0, p0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 193
    sget p0, Lcom/mastermod/survey/R$mipmap;->ic_launcher:I

    invoke-virtual {v0, p0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 194
    const-string/jumbo v0, "\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0625\u0644\u0649 Telegram"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 195
    const-string/jumbo v0, "\u0628\u0627\u0646\u062a\u0638\u0627\u0631 \u062a\u0623\u0643\u064a\u062f \u0627\u0644\u062f\u062e\u0648\u0644 \u0641\u064a Telegram\u2026"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 196
    const-string v0, "progress"

    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v0, -0x1

    .line 197
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 198
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 199
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 200
    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string v0, "build(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final createNotificationChannel()V
    .locals 4

    .line 179
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/TelegramAuthPollingService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 180
    new-instance v0, Landroid/app/NotificationChannel;

    .line 182
    const-string/jumbo v1, "\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0625\u0644\u0649 Telegram"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    .line 180
    const-string v3, "mastermod_telegram_auth"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 185
    const-string/jumbo v1, "\u062d\u0627\u0644\u0629 \u062a\u0623\u0643\u064a\u062f \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0625\u0644\u0649 Mastermod Survey"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 179
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method private final finishExpired()V
    .locals 4

    .line 158
    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 159
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    .line 160
    iget-object v1, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 161
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 162
    const-string v2, "pending_code"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 163
    const-string v2, "pending_bot_url"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 164
    const-string v2, "pending_waiting"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 165
    const-string v2, "auth_service_failed"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 166
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 168
    iget-boolean v1, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->foregroundStarted:Z

    if-eqz v1, :cond_1

    .line 169
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/TelegramAuthPollingService;->stopForeground(I)V

    .line 170
    iput-boolean v3, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->foregroundStarted:Z

    .line 172
    :cond_1
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/TelegramAuthPollingService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x23f2

    .line 173
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->buildExpiredNotification()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 174
    invoke-virtual {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->stopSelf()V

    return-void
.end method

.method private final finishSuccess(Ljava/lang/String;)V
    .locals 4

    .line 123
    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 124
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    .line 125
    iget-object v1, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 126
    sget-object v1, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    invoke-virtual {v1, p1}, Lcom/mastermod/survey/AuthManager;->save(Ljava/lang/String;)V

    .line 127
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 128
    const-string v1, "pending_code"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 129
    const-string v1, "pending_bot_url"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 130
    const-string v1, "pending_waiting"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 131
    const-string v1, "auth_service_failed"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 132
    const-string v1, "pending_success_notification"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 133
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 135
    const-class p1, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/TelegramAuthPollingService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    const/16 v1, 0x23f2

    .line 136
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->buildSuccessNotification()Landroid/app/Notification;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 140
    new-instance p1, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v3, Lcom/mastermod/survey/MainActivity;

    invoke-direct {p1, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 141
    const-string v1, "com.mastermod.survey.POST_LOGIN_PERMISSION_FLOW"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const v1, 0x10008000

    .line 142
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 145
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/TelegramAuthPollingService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 147
    const-string v1, "Automatic return to MainActivity failed; keep the return notification"

    check-cast p1, Ljava/lang/Throwable;

    const-string v3, "MastermodAuthPoll"

    invoke-static {v3, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 150
    :goto_0
    iget-boolean p1, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->foregroundStarted:Z

    if-eqz p1, :cond_1

    .line 151
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/TelegramAuthPollingService;->stopForeground(I)V

    .line 152
    iput-boolean v2, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->foregroundStarted:Z

    .line 154
    :cond_1
    invoke-virtual {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->stopSelf()V

    return-void
.end method

.method private final getPrefs()Landroid/content/SharedPreferences;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->prefs$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private final pollOnce()V
    .locals 5

    .line 95
    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->requestInFlight:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->requestInFlight:Z

    .line 97
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    .line 99
    sget-object v1, Lcom/mastermod/survey/ServerClient;->INSTANCE:Lcom/mastermod/survey/ServerClient;

    new-instance v2, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda5;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)V

    new-instance v3, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v0}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda6;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)V

    new-instance v4, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda7;

    invoke-direct {v4, p0, v0}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda7;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/mastermod/survey/ServerClient;->pollAuth(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static final pollOnce$lambda$4(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "token"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda1;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 104
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final pollOnce$lambda$4$lambda$3(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->requestInFlight:Z

    .line 103
    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p2}, Lcom/mastermod/survey/TelegramAuthPollingService;->finishSuccess(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static final pollOnce$lambda$6(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 108
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final pollOnce$lambda$6$lambda$5(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 106
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->requestInFlight:Z

    .line 107
    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x7d0

    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/TelegramAuthPollingService;->schedulePoll(J)V

    :cond_0
    return-void
.end method

.method static final pollOnce$lambda$8(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/TelegramAuthPollingService$$ExternalSyntheticLambda2;-><init>(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 112
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final pollOnce$lambda$8$lambda$7(Lcom/mastermod/survey/TelegramAuthPollingService;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 110
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->requestInFlight:Z

    .line 111
    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->finishExpired()V

    :cond_0
    return-void
.end method

.method static final pollRunnable$lambda$1(Lcom/mastermod/survey/TelegramAuthPollingService;)V
    .locals 1

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->pollScheduled:Z

    .line 35
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->pollOnce()V

    return-void
.end method

.method static final prefs_delegate$lambda$0(Lcom/mastermod/survey/TelegramAuthPollingService;)Landroid/content/SharedPreferences;
    .locals 2

    .line 26
    const-string v0, "telegram_auth_session"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/TelegramAuthPollingService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private final schedulePoll(J)V
    .locals 1

    .line 117
    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->pollScheduled:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->requestInFlight:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 118
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->pollScheduled:Z

    .line 119
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->pollRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()V
    .locals 2

    .line 41
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 42
    sget-object v0, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/AuthManager;->init(Landroid/content/Context;)V

    .line 43
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->createNotificationChannel()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const/4 v0, 0x1

    .line 246
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    .line 247
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 248
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 6

    # MODIFIED: Telegram auth removed - polling service disabled
    const/4 v0, 0x2

    return v0

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 47
    const-string v0, "telegram_auth_code"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p2

    :goto_0
    const-string v1, ""

    if-nez v0, :cond_1

    move-object v0, v1

    .line 48
    :cond_1
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "pending_code"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    move-object v2, v1

    .line 49
    :cond_2
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move-object v2, v0

    :goto_1
    check-cast v2, Ljava/lang/String;

    .line 51
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v4, 0x2

    if-eqz v0, :cond_4

    .line 52
    invoke-virtual {p0, p3}, Lcom/mastermod/survey/TelegramAuthPollingService;->stopSelf(I)V

    return v4

    .line 56
    :cond_4
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 57
    iget-object v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->main:Landroid/os/Handler;

    iget-object v5, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->pollRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 58
    iput-object v2, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->requestInFlight:Z

    .line 60
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->pollScheduled:Z

    .line 61
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->terminal:Z

    :cond_5
    if-eqz p1, :cond_6

    .line 64
    const-string p2, "telegram_auth_bot_url"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_6
    if-nez p2, :cond_7

    goto :goto_2

    :cond_7
    move-object v1, p2

    .line 65
    :goto_2
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 66
    iget-object p2, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->authCode:Ljava/lang/String;

    invoke-interface {p1, v3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 67
    const-string p2, "pending_waiting"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 68
    move-object p2, v1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string p2, "pending_bot_url"

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 69
    :cond_8
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    :try_start_0
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->buildWaitingNotification()Landroid/app/Notification;

    move-result-object p1

    .line 73
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/16 v2, 0x23f1

    if-lt p2, v1, :cond_9

    const/high16 p2, 0x40000000    # 2.0f

    .line 74
    invoke-virtual {p0, v2, p1, p2}, Lcom/mastermod/survey/TelegramAuthPollingService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_3

    .line 80
    :cond_9
    invoke-virtual {p0, v2, p1}, Lcom/mastermod/survey/TelegramAuthPollingService;->startForeground(ILandroid/app/Notification;)V

    .line 82
    :goto_3
    iput-boolean v0, p0, Lcom/mastermod/survey/TelegramAuthPollingService;->foregroundStarted:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 p1, 0x0

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/TelegramAuthPollingService;->schedulePoll(J)V

    return v0

    :catch_0
    move-exception p1

    .line 84
    const-string p2, "Unable to start Telegram auth foreground service"

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "MastermodAuthPoll"

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    invoke-direct {p0}, Lcom/mastermod/survey/TelegramAuthPollingService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "auth_service_failed"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 86
    invoke-virtual {p0, p3}, Lcom/mastermod/survey/TelegramAuthPollingService;->stopSelf(I)V

    return v4
.end method
