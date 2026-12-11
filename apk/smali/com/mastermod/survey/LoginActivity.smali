.class public final Lcom/mastermod/survey/LoginActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "LoginActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;,
        Lcom/mastermod/survey/LoginActivity$Companion;,
        Lcom/mastermod/survey/LoginActivity$State;,
        Lcom/mastermod/survey/LoginActivity$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLoginActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LoginActivity.kt\ncom/mastermod/survey/LoginActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,473:1\n1#2:474\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001f\u0018\u0000 L2\u00020\u0001:\u0003JKLB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010+\u001a\u00020,2\u0008\u0010-\u001a\u0004\u0018\u00010.H\u0014J\u0008\u0010/\u001a\u00020,H\u0014J\u0010\u00100\u001a\u00020,2\u0006\u00101\u001a\u00020.H\u0014J\u0018\u00102\u001a\u00020,2\u0006\u00103\u001a\u00020(2\u0006\u00104\u001a\u00020(H\u0002J\u0008\u00105\u001a\u00020,H\u0002J\u0008\u00106\u001a\u00020,H\u0014J\u0010\u00107\u001a\u00020,2\u0006\u00108\u001a\u00020\u0007H\u0002J\u0008\u00109\u001a\u00020,H\u0002J\u0018\u0010:\u001a\u00020,2\u0006\u0010;\u001a\u00020\t2\u0006\u0010<\u001a\u00020\tH\u0002J\u0008\u0010=\u001a\u00020,H\u0002J\u0018\u0010>\u001a\u00020\u000c2\u0006\u0010;\u001a\u00020\t2\u0006\u0010<\u001a\u00020\tH\u0002J\u0008\u0010?\u001a\u00020,H\u0002J\u0008\u0010@\u001a\u00020,H\u0002J\u0010\u0010A\u001a\u00020,2\u0006\u0010B\u001a\u00020\tH\u0002J\u0008\u0010C\u001a\u00020,H\u0002J\u0008\u0010D\u001a\u00020,H\u0002J\u0010\u0010E\u001a\u00020,2\u0006\u0010F\u001a\u00020\u0005H\u0002J\u0010\u0010G\u001a\u00020,2\u0006\u0010H\u001a\u00020\tH\u0002J\u0010\u0010I\u001a\u00020,2\u0006\u0010H\u001a\u00020\tH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R#\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u00138BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\u0018\u001a\u0004\u0008\u0015\u0010\u0016R\u0014\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020#X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006M"
    }
    d2 = {
        "Lcom/mastermod/survey/LoginActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "<init>",
        "()V",
        "state",
        "Lcom/mastermod/survey/LoginActivity$State;",
        "actionAfterOverlayPermission",
        "Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;",
        "botUrl",
        "",
        "pollCode",
        "cancelPoll",
        "",
        "pollDelegatedToService",
        "fallbackPollScheduled",
        "fallbackPollInFlight",
        "fallbackPollRunnable",
        "Ljava/lang/Runnable;",
        "authSessionPrefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "getAuthSessionPrefs",
        "()Landroid/content/SharedPreferences;",
        "authSessionPrefs$delegate",
        "Lkotlin/Lazy;",
        "overlayPermissionLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "Landroid/content/Intent;",
        "handler",
        "Landroid/os/Handler;",
        "pollDelay",
        "",
        "btnTelegram",
        "Landroid/widget/Button;",
        "tvMessage",
        "Landroid/widget/TextView;",
        "tvPrivacyPolicy",
        "cbPrivacyPolicy",
        "Landroid/widget/CheckBox;",
        "privacyRow",
        "Landroid/view/View;",
        "buttonPulseAnimator",
        "Landroid/animation/AnimatorSet;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onResume",
        "onSaveInstanceState",
        "outState",
        "playEntranceAnimations",
        "loginCard",
        "loginLogo",
        "playButtonPulse",
        "onDestroy",
        "runAfterOverlayPermission",
        "action",
        "startLogin",
        "onAuthStarted",
        "url",
        "code",
        "openTelegram",
        "startTelegramPollingService",
        "schedulePoll",
        "doPoll",
        "onLoginSuccess",
        "token",
        "launchMainAfterLogin",
        "clearPendingLoginSession",
        "setState",
        "s",
        "showMessage",
        "msg",
        "showError",
        "State",
        "AfterPermissionAction",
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
.field public static final Companion:Lcom/mastermod/survey/LoginActivity$Companion;

.field private static final KEY_BOT_URL:Ljava/lang/String; = "telegram_auth_bot_url"

.field private static final KEY_CANCEL_POLL:Ljava/lang/String; = "telegram_auth_cancel_poll"

.field private static final KEY_LOGIN_STATE:Ljava/lang/String; = "telegram_auth_state"

.field private static final KEY_PENDING_OVERLAY_ACTION:Ljava/lang/String; = "pending_overlay_action"

.field private static final KEY_POLL_CODE:Ljava/lang/String; = "telegram_auth_poll_code"


# instance fields
.field private actionAfterOverlayPermission:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

.field private final authSessionPrefs$delegate:Lkotlin/Lazy;

.field private botUrl:Ljava/lang/String;

.field private btnTelegram:Landroid/widget/Button;

.field private buttonPulseAnimator:Landroid/animation/AnimatorSet;

.field private cancelPoll:Z

.field private cbPrivacyPolicy:Landroid/widget/CheckBox;

.field private fallbackPollInFlight:Z

.field private final fallbackPollRunnable:Ljava/lang/Runnable;

.field private fallbackPollScheduled:Z

.field private final handler:Landroid/os/Handler;

.field private final overlayPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private pollCode:Ljava/lang/String;

.field private final pollDelay:J

.field private pollDelegatedToService:Z

.field private privacyRow:Landroid/view/View;

.field private state:Lcom/mastermod/survey/LoginActivity$State;

.field private tvMessage:Landroid/widget/TextView;

.field private tvPrivacyPolicy:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mastermod/survey/LoginActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mastermod/survey/LoginActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/mastermod/survey/LoginActivity;->Companion:Lcom/mastermod/survey/LoginActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 28
    sget-object v0, Lcom/mastermod/survey/LoginActivity$State;->IDLE:Lcom/mastermod/survey/LoginActivity$State;

    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    .line 36
    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollRunnable:Ljava/lang/Runnable;

    .line 40
    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->authSessionPrefs$delegate:Lkotlin/Lazy;

    .line 45
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 44
    new-instance v1, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/LoginActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->overlayPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->handler:Landroid/os/Handler;

    const-wide/16 v0, 0x7d0

    .line 65
    iput-wide v0, p0, Lcom/mastermod/survey/LoginActivity;->pollDelay:J

    return-void
.end method

.method static final authSessionPrefs_delegate$lambda$1(Lcom/mastermod/survey/LoginActivity;)Landroid/content/SharedPreferences;
    .locals 2

    .line 41
    const-string v0, "telegram_auth_session"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/LoginActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private final clearPendingLoginSession()V
    .locals 2

    .line 411
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 412
    const-string v0, "pending_bot_url"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 413
    const-string v0, "pending_code"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 414
    const-string v0, "pending_waiting"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 415
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final doPoll()V
    .locals 5

    .line 355
    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 356
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    .line 357
    sget-object v0, Lcom/mastermod/survey/ServerClient;->INSTANCE:Lcom/mastermod/survey/ServerClient;

    .line 358
    iget-object v1, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    .line 357
    new-instance v2, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    new-instance v3, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    new-instance v4, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mastermod/survey/ServerClient;->pollAuth(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static final doPoll$lambda$18(Lcom/mastermod/survey/LoginActivity;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "token"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 360
    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda17;-><init>(Lcom/mastermod/survey/LoginActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 364
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final doPoll$lambda$18$lambda$17(Lcom/mastermod/survey/LoginActivity;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 361
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    .line 362
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->onLoginSuccess(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static final doPoll$lambda$20(Lcom/mastermod/survey/LoginActivity;)Lkotlin/Unit;
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 371
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final doPoll$lambda$20$lambda$19(Lcom/mastermod/survey/LoginActivity;)V
    .locals 1

    const/4 v0, 0x0

    .line 368
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    .line 369
    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->schedulePoll()V

    :cond_0
    return-void
.end method

.method static final doPoll$lambda$22(Lcom/mastermod/survey/LoginActivity;)Lkotlin/Unit;
    .locals 1

    .line 373
    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda16;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 377
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final doPoll$lambda$22$lambda$21(Lcom/mastermod/survey/LoginActivity;)V
    .locals 1

    const/4 v0, 0x0

    .line 374
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    .line 375
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "\u0627\u0646\u062a\u0647\u062a \u0645\u0647\u0644\u0629 \u0627\u0644\u062f\u062e\u0648\u0644. \u062d\u0627\u0648\u0644 \u0645\u0646 \u062c\u062f\u064a\u062f."

    invoke-direct {p0, v0}, Lcom/mastermod/survey/LoginActivity;->showError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static final fallbackPollRunnable$lambda$0(Lcom/mastermod/survey/LoginActivity;)V
    .locals 1

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollScheduled:Z

    .line 38
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->doPoll()V

    return-void
.end method

.method private final getAuthSessionPrefs()Landroid/content/SharedPreferences;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mastermod/survey/LoginActivity;->authSessionPrefs$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private final launchMainAfterLogin()V
    .locals 3

    .line 400
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 401
    :cond_0
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/mastermod/survey/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 402
    const-string v1, "com.mastermod.survey.POST_LOGIN_PERMISSION_FLOW"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const v1, 0x10008000

    .line 403
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 405
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 406
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->finish()V

    .line 407
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0}, Lcom/mastermod/survey/ActivityTransitionsKt;->applyLegacyMastermodTransitionIfNeeded(Landroid/app/Activity;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private final onAuthStarted(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 312
    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1, p2}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mastermod/survey/LoginActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static final onAuthStarted$lambda$16(Lcom/mastermod/survey/LoginActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 314
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    iput-object p1, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    .line 317
    iput-object p2, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    const/4 v0, 0x0

    .line 318
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    .line 319
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 320
    const-string v2, "pending_bot_url"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 321
    const-string v2, "pending_code"

    invoke-interface {v1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 322
    const-string v2, "pending_waiting"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 323
    const-string v2, "pending_success_notification"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 324
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 325
    sget-object v0, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    invoke-direct {p0, v0}, Lcom/mastermod/survey/LoginActivity;->setState(Lcom/mastermod/survey/LoginActivity$State;)V

    .line 327
    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/LoginActivity;->startTelegramPollingService(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    .line 328
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->openTelegram()V

    .line 329
    iget-boolean p1, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->schedulePoll()V

    :cond_1
    :goto_0
    return-void
.end method

.method static final onCreate$lambda$7(Lcom/mastermod/survey/LoginActivity;Landroid/view/View;)V
    .locals 2

    .line 110
    new-instance p1, Landroid/content/Intent;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-class v1, Lcom/mastermod/survey/PrivacyPolicyActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/LoginActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static final onCreate$lambda$8(Lcom/mastermod/survey/LoginActivity;Landroid/view/View;)V
    .locals 4

    .line 120
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->cbPrivacyPolicy:Landroid/widget/CheckBox;

    const/4 v0, 0x0

    const-string v1, "btnTelegram"

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_4

    .line 134
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->buttonPulseAnimator:Landroid/animation/AnimatorSet;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->cancel()V

    .line 135
    :cond_0
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setScaleX(F)V

    .line 136
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setScaleY(F)V

    .line 138
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    sget-object v0, Lcom/mastermod/survey/LoginActivity$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Lcom/mastermod/survey/LoginActivity$State;->ordinal()I

    move-result p1

    aget p1, v0, p1

    if-ne p1, v2, :cond_3

    .line 139
    sget-object p1, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->OPEN_TELEGRAM:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->runAfterOverlayPermission(Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;)V

    return-void

    .line 140
    :cond_3
    sget-object p1, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->START_LOGIN:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->runAfterOverlayPermission(Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;)V

    return-void

    .line 122
    :cond_4
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    move-object v0, p1

    :goto_1
    check-cast v0, Landroid/view/View;

    .line 123
    const-string/jumbo p1, "\u064a\u062c\u0628 \u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629 \u0639\u0644\u0649 \u0633\u064a\u0627\u0633\u0629 \u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629 \u0644\u0644\u0645\u062a\u0627\u0628\u0639\u0629"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, -0x1

    .line 121
    invoke-static {v0, p1, v1}, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p1

    .line 125
    invoke-virtual {p1}, Lcom/google/android/material/snackbar/Snackbar;->show()V

    .line 127
    iget-object p0, p0, Lcom/mastermod/survey/LoginActivity;->privacyRow:Landroid/view/View;

    const/16 p1, 0x8

    .line 128
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    .line 126
    const-string v0, "translationX"

    invoke-static {p0, v0, p1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0x1c2

    .line 129
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        -0x3e600000    # -20.0f
        0x41a00000    # 20.0f
        -0x3ea00000    # -14.0f
        0x41600000    # 14.0f
        -0x3f200000    # -7.0f
        0x40e00000    # 7.0f
        0x0
    .end array-data
.end method

.method static final onCreate$lambda$9(Lcom/mastermod/survey/LoginActivity;)V
    .locals 1

    .line 146
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez v0, :cond_0

    const-string v0, "btnTelegram"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Landroid/widget/Button;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 147
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->playButtonPulse()V

    :cond_1
    return-void
.end method

.method private final onLoginSuccess(Ljava/lang/String;)V
    .locals 3

    .line 382
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 384
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    .line 385
    iget-object v1, p0, Lcom/mastermod/survey/LoginActivity;->handler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 386
    iput-boolean v1, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollScheduled:Z

    .line 387
    iput-boolean v1, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    .line 388
    sget-object v2, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    invoke-virtual {v2, p1}, Lcom/mastermod/survey/AuthManager;->save(Ljava/lang/String;)V

    .line 389
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 390
    const-string v2, "pending_bot_url"

    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 391
    const-string v2, "pending_code"

    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 392
    const-string v2, "pending_waiting"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 393
    const-string v1, "pending_success_notification"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 394
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 395
    sget-object p1, Lcom/mastermod/survey/LoginActivity$State;->OK:Lcom/mastermod/survey/LoginActivity$State;

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->setState(Lcom/mastermod/survey/LoginActivity$State;)V

    .line 396
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->launchMainAfterLogin()V

    :cond_1
    :goto_0
    return-void
.end method

.method private final openTelegram()V
    .locals 3

    .line 334
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 336
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/LoginActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 338
    :catch_0
    const-string/jumbo v0, "\u26a0\ufe0f \u0644\u0645 \u064a\u064f\u0639\u062b\u0631 \u0639\u0644\u0649 \u062a\u0637\u0628\u064a\u0642 \u062a\u0644\u063a\u0631\u0627\u0645"

    invoke-direct {p0, v0}, Lcom/mastermod/survey/LoginActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method static final overlayPermissionLauncher$lambda$2(Lcom/mastermod/survey/LoginActivity;Landroidx/activity/result/ActivityResult;)V
    .locals 2

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->actionAfterOverlayPermission:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/mastermod/survey/LoginActivity;->actionAfterOverlayPermission:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    .line 50
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, -0x1

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    .line 52
    :cond_0
    sget-object v1, Lcom/mastermod/survey/LoginActivity$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->ordinal()I

    move-result p1

    aget p1, v1, p1

    :goto_0
    if-eq p1, v0, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 54
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->openTelegram()V

    return-void

    .line 52
    :cond_1
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 53
    :cond_2
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->startLogin()V

    :cond_3
    return-void

    .line 59
    :cond_4
    const-string/jumbo p1, "\u0644\u0645 \u064a\u062a\u0645 \u062a\u0641\u0639\u064a\u0644 \u0635\u0644\u0627\u062d\u064a\u0629 \u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a. \u0641\u0639\u0651\u0644\u0647\u0627 \u0644\u0644\u0645\u062a\u0627\u0628\u0639\u0629\u060c \u062b\u0645 \u0627\u0636\u063a\u0637 \u0627\u0644\u0632\u0631 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    .line 58
    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method private final playButtonPulse()V
    .locals 6

    .line 231
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->buttonPulseAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 232
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    const/4 v1, 0x0

    const-string v2, "btnTelegram"

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setScaleX(F)V

    .line 233
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setScaleY(F)V

    .line 236
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez v0, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_3
    sget-object v3, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v4, 0x3

    new-array v5, v4, [F

    fill-array-data v5, :array_0

    .line 235
    invoke-static {v0, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 239
    iget-object v3, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez v3, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move-object v1, v3

    :goto_0
    sget-object v2, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v3, v4, [F

    fill-array-data v3, :array_1

    .line 238
    invoke-static {v1, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 242
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v3, 0x2

    .line 243
    new-array v3, v3, [Landroid/animation/Animator;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    invoke-virtual {v2, v3}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v0, 0x168

    .line 244
    invoke-virtual {v2, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 245
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    check-cast v0, Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 246
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    .line 242
    iput-object v2, p0, Lcom/mastermod/survey/LoginActivity;->buttonPulseAnimator:Landroid/animation/AnimatorSet;

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f847ae1    # 1.035f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f847ae1    # 1.035f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final playEntranceAnimations(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 200
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 201
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v0, 0x0

    .line 204
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 205
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    const v0, 0x3f3851ec    # 0.72f

    .line 206
    invoke-virtual {p2, v0}, Landroid/view/View;->setScaleX(F)V

    .line 207
    invoke-virtual {p2, v0}, Landroid/view/View;->setScaleY(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 209
    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 211
    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, p2}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mastermod/survey/LoginActivity;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static final playEntranceAnimations$lambda$10(Lcom/mastermod/survey/LoginActivity;Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 212
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 215
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 v0, 0x0

    .line 216
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x1c2

    .line 217
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 218
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    check-cast v0, Landroid/animation/TimeInterpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 219
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 221
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 222
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 223
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0x1a4

    .line 224
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 225
    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {p1}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    check-cast p1, Landroid/animation/TimeInterpolator;

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 226
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private final runAfterOverlayPermission(Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;)V
    .locals 3

    .line 264
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 265
    sget-object v0, Lcom/mastermod/survey/LoginActivity$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 267
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->openTelegram()V

    return-void

    .line 265
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 266
    :cond_1
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->startLogin()V

    return-void

    .line 272
    :cond_2
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 273
    const-string/jumbo v0, "\u0625\u0639\u062f\u0627\u062f \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 275
    const-string/jumbo v1, "\u0642\u0628\u0644 \u0641\u062a\u062d Telegram\u060c \u064a\u062d\u062a\u0627\u062c \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0625\u0644\u0649 \u0625\u0630\u0646 \u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0644\u0639\u0631\u0636 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u0648\u0645\u0633\u0627\u0639\u062f\u062a\u0643 \u0639\u0644\u0649 \u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0628\u0639\u062f \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644. \u0633\u062a\u0641\u0639\u0651\u0644 \u0627\u0644\u0625\u0630\u0646 \u0645\u0646 \u0625\u0639\u062f\u0627\u062f\u0627\u062a Android."

    check-cast v1, Ljava/lang/CharSequence;

    .line 274
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 277
    const-string/jumbo v1, "\u0645\u062a\u0627\u0628\u0639\u0629"

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, p1}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mastermod/survey/LoginActivity;Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 292
    const-string/jumbo p1, "\u0644\u0627\u062d\u0642\u064b\u0627"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 293
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method static final runAfterOverlayPermission$lambda$12(Lcom/mastermod/survey/LoginActivity;Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 278
    iput-object p1, p0, Lcom/mastermod/survey/LoginActivity;->actionAfterOverlayPermission:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    .line 279
    new-instance p1, Landroid/content/Intent;

    .line 281
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "package:"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 279
    const-string p3, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {p1, p3, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 284
    :try_start_0
    iget-object p2, p0, Lcom/mastermod/survey/LoginActivity;->overlayPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p2, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 p1, 0x0

    .line 286
    iput-object p1, p0, Lcom/mastermod/survey/LoginActivity;->actionAfterOverlayPermission:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    .line 288
    const-string/jumbo p1, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0629. \u0627\u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a Android \u0648\u0641\u0639\u0651\u0644 \u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0644\u0647\u0630\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642."

    .line 287
    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method private final schedulePoll()V
    .locals 4

    .line 347
    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 348
    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollScheduled:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 350
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollScheduled:Z

    .line 351
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/mastermod/survey/LoginActivity;->pollDelay:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private final setState(Lcom/mastermod/survey/LoginActivity$State;)V
    .locals 7

    .line 419
    iput-object p1, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    .line 420
    sget-object v0, Lcom/mastermod/survey/LoginActivity$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Lcom/mastermod/survey/LoginActivity$State;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const-string v0, "btnTelegram"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v2, :cond_c

    const/4 v3, 0x2

    const/4 v4, 0x4

    const-string/jumbo v5, "\u2708\ufe0f \u0627\u0644\u062f\u062e\u0648\u0644 \u0639\u0628\u0631 \u062a\u0644\u063a\u0631\u0627\u0645"

    if-eq p1, v3, :cond_8

    const/4 v3, 0x3

    const/4 v6, 0x0

    if-eq p1, v3, :cond_5

    if-eq p1, v4, :cond_3

    const/4 v3, 0x5

    if-ne p1, v3, :cond_2

    .line 441
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_0
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 442
    iget-object p0, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p0, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 420
    :cond_2
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 437
    :cond_3
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_4

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v1, p1

    :goto_1
    invoke-virtual {v1, v6}, Landroid/widget/Button;->setEnabled(Z)V

    .line 438
    const-string/jumbo p1, "\u2705 \u062a\u0645 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644!"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->showMessage(Ljava/lang/String;)V

    return-void

    .line 427
    :cond_5
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_6

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_6
    invoke-virtual {p1, v6}, Landroid/widget/Button;->setEnabled(Z)V

    .line 428
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_7

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    move-object v1, p1

    :goto_2
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 429
    const-string/jumbo p1, "\u062c\u0627\u0631\u064d \u0625\u0646\u0634\u0627\u0621 \u0631\u0627\u0628\u0637 \u0627\u0644\u062f\u062e\u0648\u0644..."

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->showMessage(Ljava/lang/String;)V

    return-void

    .line 422
    :cond_8
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_9

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_9
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 423
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_a

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_a
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {p1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object p0, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    if-nez p0, :cond_b

    const-string p0, "tvMessage"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_b
    move-object v1, p0

    :goto_3
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 432
    :cond_c
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_d

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_d
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 433
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_e

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_e
    move-object v1, p1

    :goto_4
    const-string/jumbo p1, "\u0641\u062a\u062d \u062a\u0644\u063a\u0631\u0627\u0645 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 434
    const-string/jumbo p1, "\u23f3 \u0628\u0627\u0646\u062a\u0638\u0627\u0631 \u062a\u0623\u0643\u064a\u062f\u0643 \u0641\u064a \u062a\u0644\u063a\u0631\u0627\u0645\u2026\n(\u0625\u0646 \u0644\u0645 \u064a\u064f\u0641\u062a\u062d \u062a\u0644\u063a\u0631\u0627\u0645 \u0627\u0636\u063a\u0637 \u0627\u0644\u0632\u0631 \u0645\u062c\u062f\u062f\u064b\u0627)"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method private final showError(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x1

    .line 454
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    .line 455
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 456
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollScheduled:Z

    .line 457
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    .line 458
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->clearPendingLoginSession()V

    .line 459
    sget-object v2, Lcom/mastermod/survey/LoginActivity$State;->ERROR:Lcom/mastermod/survey/LoginActivity$State;

    invoke-direct {p0, v2}, Lcom/mastermod/survey/LoginActivity;->setState(Lcom/mastermod/survey/LoginActivity$State;)V

    .line 460
    iget-object v2, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    const-string v3, "tvMessage"

    if-nez v2, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v1

    :cond_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 461
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    if-nez v0, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u26a0\ufe0f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 462
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    if-nez p1, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, p1

    :goto_0
    const p1, 0x1060016

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/LoginActivity;->getColor(I)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private final showMessage(Ljava/lang/String;)V
    .locals 4

    .line 448
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    const/4 v1, 0x0

    const-string v2, "tvMessage"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 449
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    if-nez p1, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, p1

    :goto_0
    sget p1, Lcom/mastermod/survey/R$color;->accent_light:I

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/LoginActivity;->getColor(I)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private final startLogin()V
    .locals 3

    .line 297
    sget-object v0, Lcom/mastermod/survey/TelegramAuthPollingService;->Companion:Lcom/mastermod/survey/TelegramAuthPollingService$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/TelegramAuthPollingService$Companion;->clearSuccessNotification(Landroid/content/Context;)V

    .line 298
    sget-object v0, Lcom/mastermod/survey/LoginActivity$State;->STARTING:Lcom/mastermod/survey/LoginActivity$State;

    invoke-direct {p0, v0}, Lcom/mastermod/survey/LoginActivity;->setState(Lcom/mastermod/survey/LoginActivity$State;)V

    .line 299
    sget-object v0, Lcom/mastermod/survey/ServerClient;->INSTANCE:Lcom/mastermod/survey/ServerClient;

    new-instance v1, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    new-instance v2, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/mastermod/survey/ServerClient;->startAuth(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method static final startLogin$lambda$13(Lcom/mastermod/survey/LoginActivity;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "code"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 300
    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/LoginActivity;->onAuthStarted(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final startLogin$lambda$15(Lcom/mastermod/survey/LoginActivity;)Lkotlin/Unit;
    .locals 1

    .line 302
    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 307
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final startLogin$lambda$15$lambda$14(Lcom/mastermod/survey/LoginActivity;)V
    .locals 1

    .line 303
    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mastermod/survey/LoginActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 304
    const-string/jumbo v0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062e\u0627\u062f\u0645. \u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a."

    invoke-direct {p0, v0}, Lcom/mastermod/survey/LoginActivity;->showError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final startTelegramPollingService(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 343
    sget-object v0, Lcom/mastermod/survey/TelegramAuthPollingService;->Companion:Lcom/mastermod/survey/TelegramAuthPollingService$Companion;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0, p1, p2}, Lcom/mastermod/survey/TelegramAuthPollingService$Companion;->start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 75
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    # MODIFIED: Telegram auth removed - skip login UI entirely, go straight to main
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->launchMainAfterLogin()V

    return-void

    .line 76
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/mastermod/survey/ActivityTransitionsKt;->configureMastermodTransitions(Landroid/app/Activity;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 78
    const-string v1, "pending_overlay_action"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 79
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/mastermod/survey/LoginActivity;

    invoke-static {v1}, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->valueOf(Ljava/lang/String;)Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v1, v0

    :cond_0
    check-cast v1, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    goto :goto_1

    :cond_1
    move-object v1, v0

    .line 77
    :goto_1
    iput-object v1, p0, Lcom/mastermod/survey/LoginActivity;->actionAfterOverlayPermission:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    .line 82
    const-string v1, ""

    if-eqz p1, :cond_2

    const-string v2, "telegram_auth_bot_url"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    .line 83
    :cond_2
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "pending_bot_url"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    move-object v2, v1

    .line 82
    :cond_3
    iput-object v2, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    if-eqz p1, :cond_4

    .line 84
    const-string v2, "telegram_auth_poll_code"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    .line 85
    :cond_4
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "pending_code"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    goto :goto_2

    :cond_5
    move-object v1, v2

    .line 84
    :goto_2
    iput-object v1, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    if-eqz p1, :cond_7

    .line 86
    const-string v1, "telegram_auth_state"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 87
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/mastermod/survey/LoginActivity;

    invoke-static {v1}, Lcom/mastermod/survey/LoginActivity$State;->valueOf(Ljava/lang/String;)Lcom/mastermod/survey/LoginActivity$State;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_3
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v1, v0

    :cond_6
    check-cast v1, Lcom/mastermod/survey/LoginActivity$State;

    goto :goto_4

    :cond_7
    move-object v1, v0

    .line 88
    :goto_4
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 89
    const-string v3, "pending_waiting"

    const/4 v4, 0x0

    .line 88
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_8

    .line 90
    iget-object v2, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    move v2, v3

    goto :goto_5

    :cond_8
    move v2, v4

    .line 92
    :goto_5
    sget-object v5, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    if-ne v1, v5, :cond_9

    if-eqz v2, :cond_9

    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    goto :goto_6

    .line 93
    :cond_9
    sget-object v5, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    if-ne v1, v5, :cond_a

    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->IDLE:Lcom/mastermod/survey/LoginActivity$State;

    goto :goto_6

    :cond_a
    if-nez v1, :cond_c

    if-eqz v2, :cond_b

    .line 95
    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    goto :goto_6

    .line 96
    :cond_b
    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->IDLE:Lcom/mastermod/survey/LoginActivity$State;

    .line 91
    :cond_c
    :goto_6
    iput-object v1, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    if-eqz p1, :cond_d

    .line 98
    const-string v1, "telegram_auth_cancel_poll"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    goto :goto_7

    :cond_d
    sget-object p1, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    if-eq v1, p1, :cond_e

    goto :goto_7

    :cond_e
    move v3, v4

    :goto_7
    iput-boolean v3, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    .line 99
    sget p1, Lcom/mastermod/survey/R$layout;->activity_login:I

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/LoginActivity;->setContentView(I)V

    .line 101
    sget p1, Lcom/mastermod/survey/R$id;->loginCard:I

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 102
    sget v1, Lcom/mastermod/survey/R$id;->loginLogo:I

    invoke-virtual {p0, v1}, Lcom/mastermod/survey/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 103
    sget v2, Lcom/mastermod/survey/R$id;->btnTelegram:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "findViewById(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    .line 104
    sget v2, Lcom/mastermod/survey/R$id;->tvLoginMessage:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/mastermod/survey/LoginActivity;->tvMessage:Landroid/widget/TextView;

    .line 105
    sget v2, Lcom/mastermod/survey/R$id;->tvPrivacyPolicy:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/mastermod/survey/LoginActivity;->tvPrivacyPolicy:Landroid/widget/TextView;

    .line 108
    const-string v3, "tvPrivacyPolicy"

    if-nez v2, :cond_f

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_f
    iget-object v5, p0, Lcom/mastermod/survey/LoginActivity;->tvPrivacyPolicy:Landroid/widget/TextView;

    if-nez v5, :cond_10

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v0

    :cond_10
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v5

    or-int/lit8 v5, v5, 0x8

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 109
    iget-object v2, p0, Lcom/mastermod/survey/LoginActivity;->tvPrivacyPolicy:Landroid/widget/TextView;

    if-nez v2, :cond_11

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_11
    new-instance v3, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    sget v2, Lcom/mastermod/survey/R$id;->cbPrivacyPolicy:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, p0, Lcom/mastermod/survey/LoginActivity;->cbPrivacyPolicy:Landroid/widget/CheckBox;

    .line 113
    sget v2, Lcom/mastermod/survey/R$id;->privacyRow:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/mastermod/survey/LoginActivity;->privacyRow:Landroid/view/View;

    .line 116
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1, v1}, Lcom/mastermod/survey/LoginActivity;->playEntranceAnimations(Landroid/view/View;Landroid/view/View;)V

    .line 118
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->btnTelegram:Landroid/widget/Button;

    if-nez p1, :cond_12

    const-string p1, "btnTelegram"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_8

    :cond_12
    move-object v0, p1

    :goto_8
    new-instance p1, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mastermod/survey/LoginActivity;)V

    const-wide/16 v1, 0x2bc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 153
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    sget-object v0, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    if-ne p1, v0, :cond_14

    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_14

    iget-boolean p1, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    if-nez p1, :cond_14

    .line 154
    sget-object p1, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->setState(Lcom/mastermod/survey/LoginActivity$State;)V

    .line 155
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "auth_service_failed"

    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 157
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 158
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->schedulePoll()V

    goto :goto_9

    .line 160
    :cond_13
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/mastermod/survey/LoginActivity;->startTelegramPollingService(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    if-nez p1, :cond_15

    .line 161
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->schedulePoll()V

    goto :goto_9

    .line 163
    :cond_14
    iget-object p1, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    sget-object v0, Lcom/mastermod/survey/LoginActivity$State;->ERROR:Lcom/mastermod/survey/LoginActivity$State;

    if-ne p1, v0, :cond_15

    .line 164
    sget-object p1, Lcom/mastermod/survey/LoginActivity$State;->ERROR:Lcom/mastermod/survey/LoginActivity$State;

    invoke-direct {p0, p1}, Lcom/mastermod/survey/LoginActivity;->setState(Lcom/mastermod/survey/LoginActivity$State;)V

    :cond_15
    :goto_9
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->buttonPulseAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 253
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollScheduled:Z

    .line 254
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    const/4 v0, 0x1

    .line 255
    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    .line 256
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 169
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 170
    sget-object v0, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    invoke-virtual {v0}, Lcom/mastermod/survey/AuthManager;->isLoggedIn()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "pending_success_notification"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->launchMainAfterLogin()V

    return-void

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    sget-object v2, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    if-nez v0, :cond_3

    .line 175
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "pending_waiting"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 176
    const-string/jumbo v0, "\u0627\u0646\u062a\u0647\u062a \u0645\u0647\u0644\u0629 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644. \u0627\u0636\u063a\u0637 \u0644\u0644\u0628\u062f\u0621 \u0645\u0646 \u062c\u062f\u064a\u062f."

    invoke-direct {p0, v0}, Lcom/mastermod/survey/LoginActivity;->showError(Ljava/lang/String;)V

    return-void

    .line 177
    :cond_1
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "auth_service_failed"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 178
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->getAuthSessionPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 179
    iput-boolean v1, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    .line 180
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->schedulePoll()V

    return-void

    .line 181
    :cond_2
    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollScheduled:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->fallbackPollInFlight:Z

    if-nez v0, :cond_3

    .line 184
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/LoginActivity;->startTelegramPollingService(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mastermod/survey/LoginActivity;->pollDelegatedToService:Z

    if-nez v0, :cond_3

    .line 185
    invoke-direct {p0}, Lcom/mastermod/survey/LoginActivity;->schedulePoll()V

    :cond_3
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->actionAfterOverlayPermission:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "pending_overlay_action"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const-string v0, "telegram_auth_bot_url"

    iget-object v1, p0, Lcom/mastermod/survey/LoginActivity;->botUrl:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    const-string v0, "telegram_auth_poll_code"

    iget-object v1, p0, Lcom/mastermod/survey/LoginActivity;->pollCode:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    iget-object v0, p0, Lcom/mastermod/survey/LoginActivity;->state:Lcom/mastermod/survey/LoginActivity$State;

    invoke-virtual {v0}, Lcom/mastermod/survey/LoginActivity$State;->name()Ljava/lang/String;

    move-result-object v0

    const-string v1, "telegram_auth_state"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    const-string v0, "telegram_auth_cancel_poll"

    iget-boolean v1, p0, Lcom/mastermod/survey/LoginActivity;->cancelPoll:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 196
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
