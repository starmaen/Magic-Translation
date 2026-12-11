.class public final Lcom/mastermod/survey/FloatingService;
.super Landroid/app/Service;
.source "FloatingService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/FloatingService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFloatingService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FloatingService.kt\ncom/mastermod/survey/FloatingService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,895:1\n1#2:896\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009b\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008!\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\r\u0018\u0000 \\2\u00020\u0001:\u0001\\B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010/\u001a\u0004\u0018\u0001002\u0008\u00101\u001a\u0004\u0018\u000102H\u0016J\u0008\u00103\u001a\u000204H\u0016J\u0010\u00105\u001a\u0002042\u0006\u00106\u001a\u000207H\u0016J\u0008\u00108\u001a\u000204H\u0002J\u0008\u00109\u001a\u000204H\u0002J\u0008\u0010:\u001a\u000204H\u0002J\u0008\u0010;\u001a\u000204H\u0002J\u0010\u0010<\u001a\u0002042\u0006\u0010=\u001a\u00020$H\u0002J\u0018\u0010>\u001a\u0002042\u0006\u0010?\u001a\u00020\u00142\u0006\u0010@\u001a\u00020\u0014H\u0002J\u0008\u0010A\u001a\u00020\u0014H\u0002J\u0010\u0010B\u001a\u0002042\u0006\u0010=\u001a\u00020$H\u0002J\u0018\u0010C\u001a\u0002042\u0006\u0010=\u001a\u00020$2\u0006\u0010D\u001a\u00020\u0014H\u0002J\u0010\u0010E\u001a\u0002042\u0006\u0010=\u001a\u00020$H\u0002J\u0010\u0010F\u001a\u0002042\u0006\u0010=\u001a\u00020$H\u0002J\u0010\u0010G\u001a\u0002042\u0006\u0010H\u001a\u00020(H\u0002J\u0018\u0010I\u001a\u00020\u000b2\u0006\u0010J\u001a\u00020\u00142\u0006\u0010K\u001a\u000202H\u0002J\u0008\u0010L\u001a\u000204H\u0002J\u0012\u0010M\u001a\u0002042\u0008\u0008\u0002\u0010N\u001a\u00020\u0014H\u0002J\u0010\u0010O\u001a\u0002042\u0006\u0010P\u001a\u00020-H\u0002J\"\u0010Q\u001a\u0002042\u0006\u0010R\u001a\u00020(2\u0006\u0010S\u001a\u00020(2\u0008\u0010T\u001a\u0004\u0018\u00010-H\u0002J\u0008\u0010U\u001a\u000204H\u0002J\u0008\u0010V\u001a\u000204H\u0002J\u0008\u0010W\u001a\u000204H\u0002J\u0008\u0010X\u001a\u00020YH\u0002J\u0008\u0010Z\u001a\u000204H\u0002J\u0008\u0010[\u001a\u000204H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000eR\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R \u0010%\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020(\u0012\u0004\u0012\u00020(0\'0&X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010,\u001a\u0004\u0018\u00010-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006]"
    }
    d2 = {
        "Lcom/mastermod/survey/FloatingService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "windowManager",
        "Landroid/view/WindowManager;",
        "main",
        "Landroid/os/Handler;",
        "memoryOverlay",
        "Lcom/mastermod/survey/MemoryOverlay;",
        "systemDialogsReceiverRegistered",
        "",
        "systemDialogsReceiver",
        "com/mastermod/survey/FloatingService$systemDialogsReceiver$1",
        "Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;",
        "closeTarget",
        "Lcom/mastermod/survey/CloseTargetOverlay;",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "safeBottom",
        "",
        "mediaProjection",
        "Landroid/media/projection/MediaProjection;",
        "imageReader",
        "Landroid/media/ImageReader;",
        "virtualDisplay",
        "Landroid/hardware/display/VirtualDisplay;",
        "serviceDestroyed",
        "activeChatCall",
        "Lokhttp3/Call;",
        "isCapturing",
        "isScreenPermissionRequestInProgress",
        "captureW",
        "captureH",
        "captureDpi",
        "chatOverlay",
        "Lcom/mastermod/survey/ChatOverlay;",
        "history",
        "",
        "Lkotlin/Pair;",
        "",
        "isChatBusy",
        "pendingPrompt",
        "pendingLabel",
        "latestScreenSnapshot",
        "",
        "openChatAfterCapture",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "registerSystemDialogsReceiver",
        "computeCaptureDimensions",
        "computeSafeBottom",
        "initOverlay",
        "animateBallEntrance",
        "ov",
        "saveBallPosition",
        "x",
        "y",
        "currentScreenH",
        "setupDrag",
        "snapToEdge",
        "screenW",
        "onBallClicked",
        "requestScreenCapturePermissionOnChatOpen",
        "finishCaptureFailure",
        "message",
        "createMediaProjectionSession",
        "resultCode",
        "data",
        "performCapture",
        "extractFrame",
        "retry",
        "onScreenCaptured",
        "bytes",
        "sendToServer",
        "prompt",
        "label",
        "imageBytes",
        "openLoginScreen",
        "openAccountScreen",
        "createNotificationChannel",
        "buildNotification",
        "Landroid/app/Notification;",
        "clearScreenSnapshot",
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
.field private static final ACTION_CLOSE_SYSTEM_DIALOGS_COMPAT:Ljava/lang/String; = "android.intent.action.CLOSE_SYSTEM_DIALOGS"

.field private static final CH_ID:Ljava/lang/String; = "mastermod_channel"

.field public static final Companion:Lcom/mastermod/survey/FloatingService$Companion;

.field public static running:Lcom/mastermod/survey/FloatingService;

.field private static final KEY_BALL_X:Ljava/lang/String; = "ball_x"

.field private static final KEY_BALL_Y:Ljava/lang/String; = "ball_y"

.field private static final NOTIF_ID:I = 0x3e9


# instance fields
.field private activeChatCall:Lokhttp3/Call;

.field private captureDpi:I

.field private captureH:I

.field private captureW:I

.field private chatOverlay:Lcom/mastermod/survey/ChatOverlay;

.field private closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

.field private final history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private imageReader:Landroid/media/ImageReader;

.field private isCapturing:Z

.field private isChatBusy:Z

.field private isScreenPermissionRequestInProgress:Z

.field private latestScreenSnapshot:[B

.field private final main:Landroid/os/Handler;

.field private mediaProjection:Landroid/media/projection/MediaProjection;

.field private memoryOverlay:Lcom/mastermod/survey/MemoryOverlay;

.field private openChatAfterCapture:Z

.field private pendingLabel:Ljava/lang/String;

.field private pendingPrompt:Ljava/lang/String;

.field private prefs:Landroid/content/SharedPreferences;

.field private safeBottom:I

.field private volatile serviceDestroyed:Z

.field private final systemDialogsReceiver:Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;

.field private systemDialogsReceiverRegistered:Z

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mastermod/survey/FloatingService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mastermod/survey/FloatingService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/mastermod/survey/FloatingService;->Companion:Lcom/mastermod/survey/FloatingService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    .line 46
    new-instance v0, Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;-><init>(Lcom/mastermod/survey/FloatingService;)V

    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->systemDialogsReceiver:Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    .line 89
    const-string/jumbo v0, "\ud83d\udd0d \u0627\u0642\u0631\u0623 \u0627\u0644\u0634\u0627\u0634\u0629"

    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->pendingLabel:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$clearScreenSnapshot(Lcom/mastermod/survey/FloatingService;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    return-void
.end method

.method public static final synthetic access$finishCaptureFailure(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getChatOverlay$p(Lcom/mastermod/survey/FloatingService;)Lcom/mastermod/survey/ChatOverlay;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    return-object p0
.end method

.method public static final synthetic access$getImageReader$p(Lcom/mastermod/survey/FloatingService;)Landroid/media/ImageReader;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    return-object p0
.end method

.method public static final synthetic access$getMain$p(Lcom/mastermod/survey/FloatingService;)Landroid/os/Handler;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getServiceDestroyed$p(Lcom/mastermod/survey/FloatingService;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/mastermod/survey/FloatingService;->serviceDestroyed:Z

    return p0
.end method

.method public static final synthetic access$getVirtualDisplay$p(Lcom/mastermod/survey/FloatingService;)Landroid/hardware/display/VirtualDisplay;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-object p0
.end method

.method public static final synthetic access$isCapturing$p(Lcom/mastermod/survey/FloatingService;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/mastermod/survey/FloatingService;->isCapturing:Z

    return p0
.end method

.method public static final synthetic access$setImageReader$p(Lcom/mastermod/survey/FloatingService;Landroid/media/ImageReader;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    return-void
.end method

.method public static final synthetic access$setMediaProjection$p(Lcom/mastermod/survey/FloatingService;Landroid/media/projection/MediaProjection;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-void
.end method

.method public static final synthetic access$setScreenPermissionRequestInProgress$p(Lcom/mastermod/survey/FloatingService;Z)V
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/mastermod/survey/FloatingService;->isScreenPermissionRequestInProgress:Z

    return-void
.end method

.method public static final synthetic access$setVirtualDisplay$p(Lcom/mastermod/survey/FloatingService;Landroid/hardware/display/VirtualDisplay;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    return-void
.end method

.method private final animateBallEntrance(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 301
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallView()Landroid/view/View;

    move-result-object p0

    .line 302
    new-instance p1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda22;

    invoke-direct {p1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda22;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static final animateBallEntrance$lambda$12(Landroid/view/View;)V
    .locals 3

    .line 303
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v0, 0x0

    .line 304
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const v1, 0x3f0ccccd    # 0.55f

    .line 305
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 306
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    const/high16 v1, -0x3e800000    # -16.0f

    .line 307
    invoke-virtual {p0, v1}, Landroid/view/View;->setRotation(F)V

    .line 308
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 309
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 310
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 311
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 312
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1a4

    .line 313
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 314
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda10;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 323
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method static final animateBallEntrance$lambda$12$lambda$11(Landroid/view/View;)V
    .locals 3

    .line 316
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f85c28f    # 1.045f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xa0

    .line 317
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 318
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda11;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 321
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method static final animateBallEntrance$lambda$12$lambda$11$lambda$10(Landroid/view/View;)V
    .locals 2

    .line 319
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xb4

    .line 320
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private final buildNotification()Landroid/app/Notification;
    .locals 2

    .line 848
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    check-cast p0, Landroid/content/Context;

    const-string v1, "mastermod_channel"

    invoke-direct {v0, p0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 849
    const-string p0, "Magic Translation"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 850
    const-string/jumbo v0, "\u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u062a\u0639\u0645\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 851
    sget v0, Lcom/mastermod/survey/R$mipmap;->ic_launcher:I

    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v0, -0x1

    .line 852
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 853
    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string v0, "build(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final clearScreenSnapshot()V
    .locals 6

    .line 856
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->latestScreenSnapshot:[B

    if-eqz v0, :cond_0

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    .line 857
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->latestScreenSnapshot:[B

    return-void
.end method

.method private final computeCaptureDimensions()V
    .locals 5

    .line 192
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 193
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const-string v3, "null cannot be cast to non-null type android.view.WindowManager"

    const-string v4, "window"

    if-lt v1, v2, :cond_0

    .line 194
    invoke-virtual {p0, v4}, Lcom/mastermod/survey/FloatingService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    const-string v2, "getBounds(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    iput v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 196
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iput v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 197
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    iput v1, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {p0, v4}, Lcom/mastermod/survey/FloatingService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 202
    :goto_0
    iget v1, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    iput v1, p0, Lcom/mastermod/survey/FloatingService;->captureDpi:I

    .line 206
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v2, 0x556

    const/high16 v3, 0x3f800000    # 1.0f

    if-le v1, v2, :cond_1

    .line 207
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x44aac000    # 1366.0f

    div-float/2addr v2, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 209
    :cond_1
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x780

    if-le v1, v2, :cond_2

    const/high16 v2, 0x44f00000    # 1920.0f

    int-to-float v1, v1

    div-float/2addr v2, v1

    .line 211
    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 213
    :cond_2
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    mul-float/2addr v1, v3

    float-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    iput v1, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    .line 214
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    mul-float/2addr v0, v3

    float-to-int v0, v0

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    iput v0, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    return-void
.end method

.method private final computeSafeBottom()V
    .locals 3

    .line 220
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 221
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    const-string v0, "windowManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    const-string v1, "getWindowInsets(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    goto :goto_0

    .line 225
    :cond_1
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 227
    const-string v1, "window"

    invoke-virtual {p0, v1}, Lcom/mastermod/survey/FloatingService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 225
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 229
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 230
    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 220
    :goto_0
    iput v0, p0, Lcom/mastermod/survey/FloatingService;->safeBottom:I

    return-void
.end method

.method private final createMediaProjectionSession(ILandroid/content/Intent;)Z
    .locals 5

    .line 591
    const-string v0, "MastermoD"

    const/4 v1, 0x0

    .line 593
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    const/16 v4, 0x3e9

    if-lt v2, v3, :cond_0

    .line 596
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->buildNotification()Landroid/app/Notification;

    move-result-object v2

    const v3, 0x40000020    # 2.0000076f

    .line 594
    invoke-virtual {p0, v4, v2, v3}, Lcom/mastermod/survey/FloatingService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 600
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_1

    .line 603
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->buildNotification()Landroid/app/Notification;

    move-result-object v2

    const/16 v3, 0x20

    .line 601
    invoke-virtual {p0, v4, v2, v3}, Lcom/mastermod/survey/FloatingService;->startForeground(ILandroid/app/Notification;I)V

    .line 608
    :cond_1
    :goto_0
    const-string v2, "media_projection"

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/FloatingService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.media.projection.MediaProjectionManager"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/media/projection/MediaProjectionManager;

    .line 609
    invoke-virtual {v2, p1, p2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    if-nez p1, :cond_2

    .line 610
    move-object p1, p0

    check-cast p1, Lcom/mastermod/survey/FloatingService;

    .line 611
    const-string p1, "Android \u0644\u0645 \u064a\u064f\u0631\u062c\u0639 \u062c\u0644\u0633\u0629 MediaProjection"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 614
    :cond_2
    iput-object p1, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    .line 618
    new-instance p2, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1;

    invoke-direct {p2, p0}, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1;-><init>(Lcom/mastermod/survey/FloatingService;)V

    check-cast p2, Landroid/media/projection/MediaProjection$Callback;

    .line 634
    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    .line 618
    invoke-virtual {p1, p2, v2}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p1

    .line 637
    const-string/jumbo p2, "\u062a\u0639\u0630\u0651\u0631 \u0628\u062f\u0621 \u062c\u0644\u0633\u0629 \u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0634\u0627\u0634\u0629"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 638
    iput-object p1, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    return v1
.end method

.method private final createNotificationChannel()V
    .locals 4

    .line 841
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/FloatingService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 842
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "Magic Translation"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    const-string v3, "mastermod_channel"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 843
    const-string/jumbo v1, "\u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629 \u062a\u0639\u0645\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 841
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method private final currentScreenH()I
    .locals 3

    .line 339
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 340
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    const-string v0, "windowManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iget p0, p0, Lcom/mastermod/survey/FloatingService;->safeBottom:I

    :goto_0
    sub-int/2addr v0, p0

    return v0

    .line 343
    :cond_1
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 344
    const-string v1, "window"

    invoke-virtual {p0, v1}, Lcom/mastermod/survey/FloatingService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/WindowManager;

    .line 345
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 347
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget p0, p0, Lcom/mastermod/survey/FloatingService;->safeBottom:I

    goto :goto_0
.end method

.method private final extractFrame(I)V
    .locals 5

    const/16 v0, 0xa

    if-le p1, v0, :cond_0

    .line 679
    const-string/jumbo p1, "\u0644\u0645 \u062a\u0635\u0644 \u0635\u0648\u0631\u0629 \u0627\u0644\u0634\u0627\u0634\u0629 \u0641\u064a \u0627\u0644\u0648\u0642\u062a \u0627\u0644\u0645\u062d\u062f\u062f. \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    return-void

    .line 683
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 684
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda20;-><init>(Lcom/mastermod/survey/FloatingService;I)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 686
    :cond_2
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    const/4 v1, 0x0

    aget-object p1, p1, v1

    .line 687
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v2

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v3

    iget v4, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    mul-int/2addr v3, v4

    sub-int/2addr v2, v3

    .line 688
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v3

    div-int/2addr v2, v3

    add-int/2addr v4, v2

    iget v2, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, "createBitmap(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 689
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    check-cast p1, Ljava/nio/Buffer;

    invoke-virtual {v2, p1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 690
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 692
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget v0, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    if-le p1, v0, :cond_4

    .line 693
    iget p1, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    invoke-static {v2, v1, v1, v0, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    move-object v2, p1

    .line 692
    :cond_4
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 696
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 697
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v1, p1

    check-cast v1, Ljava/io/OutputStream;

    const/16 v3, 0x50

    invoke-virtual {v2, v0, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 698
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 699
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v0, "toByteArray(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->onScreenCaptured([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 701
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "extractErr: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "MastermoD"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 702
    const-string/jumbo p1, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0634\u0627\u0634\u0629. \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic extractFrame$default(Lcom/mastermod/survey/FloatingService;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 677
    :cond_0
    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->extractFrame(I)V

    return-void
.end method

.method static final extractFrame$lambda$29(Lcom/mastermod/survey/FloatingService;I)V
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 684
    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->extractFrame(I)V

    return-void
.end method

.method private final finishCaptureFailure(Ljava/lang/String;)V
    .locals 3

    .line 564
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->serviceDestroyed:Z

    if-eqz v0, :cond_0

    .line 565
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 568
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isScreenPermissionRequestInProgress:Z

    .line 569
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isCapturing:Z

    const/4 v1, 0x0

    .line 570
    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->pendingPrompt:Ljava/lang/String;

    .line 571
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 572
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/mastermod/survey/ChatOverlay;->resume()V

    .line 574
    :cond_1
    iget-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    .line 575
    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v1, :cond_2

    if-eqz v2, :cond_2

    .line 579
    new-instance v0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, v2, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;-><init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lcom/mastermod/survey/ChatOverlay;->openChat(Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 584
    :cond_2
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    if-eqz v2, :cond_3

    .line 585
    invoke-virtual {v2, p1}, Lcom/mastermod/survey/ChatOverlay;->addNoteRow(Ljava/lang/String;)Z

    :cond_3
    return-void
.end method

.method static final finishCaptureFailure$lambda$25(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x0

    .line 580
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    .line 581
    invoke-virtual {p1, p2}, Lcom/mastermod/survey/ChatOverlay;->addNoteRow(Ljava/lang/String;)Z

    .line 582
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final initOverlay()V
    .locals 9

    .line 237
    new-instance v0, Lcom/mastermod/survey/MemoryOverlay;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->windowManager:Landroid/view/WindowManager;

    const-string v3, "windowManager"

    const/4 v4, 0x0

    if-nez v2, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    :cond_0
    invoke-direct {v0, v1, v2}, Lcom/mastermod/survey/MemoryOverlay;-><init>(Landroid/content/Context;Landroid/view/WindowManager;)V

    .line 238
    new-instance v2, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda23;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v0, v2}, Lcom/mastermod/survey/MemoryOverlay;->setOnProfileSwitched(Lkotlin/jvm/functions/Function1;)V

    .line 237
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->memoryOverlay:Lcom/mastermod/survey/MemoryOverlay;

    .line 247
    new-instance v0, Lcom/mastermod/survey/ChatOverlay;

    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->windowManager:Landroid/view/WindowManager;

    if-nez v2, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    :cond_1
    invoke-direct {v0, v1, v2}, Lcom/mastermod/survey/ChatOverlay;-><init>(Landroid/content/Context;Landroid/view/WindowManager;)V

    .line 248
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda24;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/ChatOverlay;->setOnMemoryClick(Lkotlin/jvm/functions/Function0;)V

    .line 252
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda25;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/ChatOverlay;->setOnUserMessage(Lkotlin/jvm/functions/Function3;)V

    .line 273
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda26;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/ChatOverlay;->setOnAccountClick(Lkotlin/jvm/functions/Function0;)V

    .line 274
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda1;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/ChatOverlay;->setOnChatClosed(Lkotlin/jvm/functions/Function0;)V

    .line 280
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    .line 283
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 284
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 285
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-lez v5, :cond_2

    goto :goto_0

    :cond_2
    move-object v3, v4

    :goto_0
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_1

    .line 286
    :cond_3
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42600000    # 56.0f

    mul-float/2addr v5, v3

    float-to-int v3, v5

    :goto_1
    sub-int/2addr v1, v3

    .line 287
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v6, v5

    float-to-int v5, v6

    sub-int/2addr v1, v5

    .line 288
    div-int/lit8 v5, v2, 0x4

    .line 289
    iget-object v6, p0, Lcom/mastermod/survey/FloatingService;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "prefs"

    if-nez v6, :cond_4

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v4

    :cond_4
    const-string v8, "ball_x"

    invoke-interface {v6, v8, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 290
    iget-object v6, p0, Lcom/mastermod/survey/FloatingService;->prefs:Landroid/content/SharedPreferences;

    if-nez v6, :cond_5

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v4, v6

    :goto_2
    const-string v6, "ball_y"

    invoke-interface {v4, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    sub-int/2addr v2, v3

    .line 291
    iget v3, p0, Lcom/mastermod/survey/FloatingService;->safeBottom:I

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v3

    float-to-int v3, v5

    sub-int/2addr v2, v3

    invoke-static {v4, v2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v2

    .line 293
    invoke-virtual {v0, v1, v2}, Lcom/mastermod/survey/ChatOverlay;->start(II)V

    .line 294
    invoke-direct {p0, v0}, Lcom/mastermod/survey/FloatingService;->animateBallEntrance(Lcom/mastermod/survey/ChatOverlay;)V

    .line 295
    invoke-direct {p0, v0}, Lcom/mastermod/survey/FloatingService;->setupDrag(Lcom/mastermod/survey/ChatOverlay;)V

    return-void
.end method

.method static final initOverlay$lambda$3$lambda$2(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda21;-><init>(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 244
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final initOverlay$lambda$3$lambda$2$lambda$1(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;)V
    .locals 3

    .line 240
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 241
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->clearMessages()Z

    .line 242
    :cond_0
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p0, :cond_1

    sget-object v0, Lcom/mastermod/survey/MemoryManager;->INSTANCE:Lcom/mastermod/survey/MemoryManager;

    invoke-virtual {v0}, Lcom/mastermod/survey/MemoryManager;->getQA()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2713 \u062a\u0645 \u0627\u0644\u062a\u0628\u062f\u064a\u0644 \u0625\u0644\u0649 \u0627\u0644\u0645\u0644\u0641 \u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo v1, "\u00bb \u2014 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u0625\u062c\u0627\u0628\u0629 \u0645\u062d\u0641\u0648\u0638\u0629"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->addNoteRow(Ljava/lang/String;)Z

    :cond_1
    return-void
.end method

.method static final initOverlay$lambda$8$lambda$4(Lcom/mastermod/survey/FloatingService;)Lkotlin/Unit;
    .locals 2

    .line 249
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->memoryOverlay:Lcom/mastermod/survey/MemoryOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mastermod/survey/MemoryOverlay;->isShowing()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->memoryOverlay:Lcom/mastermod/survey/MemoryOverlay;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/MemoryOverlay;->hide()V

    goto :goto_0

    .line 250
    :cond_0
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->memoryOverlay:Lcom/mastermod/survey/MemoryOverlay;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/mastermod/survey/MemoryOverlay;->show()V

    .line 251
    :cond_1
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final initOverlay$lambda$8$lambda$5(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;Z)Lkotlin/Unit;
    .locals 1

    const-string v0, "prompt"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isChatBusy:Z

    if-nez v0, :cond_3

    .line 254
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->memoryOverlay:Lcom/mastermod/survey/MemoryOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mastermod/survey/MemoryOverlay;->hide()V

    :cond_0
    if-eqz p3, :cond_2

    .line 258
    iget-object p3, p0, Lcom/mastermod/survey/FloatingService;->latestScreenSnapshot:[B

    if-eqz p3, :cond_1

    .line 260
    invoke-direct {p0, p1, p2, p3}, Lcom/mastermod/survey/FloatingService;->sendToServer(Ljava/lang/String;Ljava/lang/String;[B)V

    goto :goto_0

    .line 264
    :cond_1
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p0, :cond_3

    .line 265
    const-string/jumbo p1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0644\u0642\u0637\u0629 \u0634\u0627\u0634\u0629 \u062c\u0627\u0647\u0632\u0629. \u0623\u063a\u0644\u0642 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0648\u0623\u0639\u062f \u0641\u062a\u062d \u0627\u0644\u0643\u0631\u0629 \u0644\u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0634\u0627\u0634\u0629 \u062f\u0648\u0646 \u0648\u0645\u064a\u0636."

    .line 264
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/ChatOverlay;->addNoteRow(Ljava/lang/String;)Z

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    .line 269
    invoke-direct {p0, p1, p2, p3}, Lcom/mastermod/survey/FloatingService;->sendToServer(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 272
    :cond_3
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final initOverlay$lambda$8$lambda$6(Lcom/mastermod/survey/FloatingService;)Lkotlin/Unit;
    .locals 0

    .line 273
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->openAccountScreen()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final initOverlay$lambda$8$lambda$7(Lcom/mastermod/survey/FloatingService;)Lkotlin/Unit;
    .locals 1

    .line 277
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isChatBusy:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 278
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final onBallClicked(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 4

    .line 470
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallView()Landroid/view/View;

    move-result-object v0

    .line 473
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->isChatOpen()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 474
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 475
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const v1, 0x3f59999a    # 0.85f

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v1, 0x50

    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 476
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda12;

    invoke-direct {v1, v0, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda12;-><init>(Landroid/view/View;Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 479
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 483
    :cond_0
    iget-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->isCapturing:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->isScreenPermissionRequestInProgress:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 486
    :cond_1
    iget-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->isChatBusy:Z

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    const/4 v0, 0x0

    .line 487
    invoke-static {p1, v0, p0, v0}, Lcom/mastermod/survey/ChatOverlay;->openChat$default(Lcom/mastermod/survey/ChatOverlay;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    return-void

    .line 493
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 494
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const v2, 0x3f8a3d71    # 1.08f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x5a

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 495
    new-instance v2, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda13;

    invoke-direct {v2, v0, p0, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda13;-><init>(Landroid/view/View;Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 498
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_3
    :goto_0
    return-void
.end method

.method static final onBallClicked$lambda$18(Landroid/view/View;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 2

    .line 477
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x50

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p0, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 478
    invoke-static {p1, v1, p0, v0}, Lcom/mastermod/survey/ChatOverlay;->closeChat$default(Lcom/mastermod/survey/ChatOverlay;ZILjava/lang/Object;)V

    return-void
.end method

.method static final onBallClicked$lambda$19(Landroid/view/View;Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 2

    .line 496
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x5a

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 497
    invoke-direct {p1, p2}, Lcom/mastermod/survey/FloatingService;->requestScreenCapturePermissionOnChatOpen(Lcom/mastermod/survey/ChatOverlay;)V

    return-void
.end method

.method private final onScreenCaptured([B)V
    .locals 7

    .line 707
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->serviceDestroyed:Z

    if-eqz v0, :cond_0

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    .line 708
    invoke-static/range {v1 .. v6}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 709
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    return-void

    :cond_0
    move-object v1, p1

    const/4 p1, 0x0

    .line 712
    iput-boolean p1, p0, Lcom/mastermod/survey/FloatingService;->isCapturing:Z

    .line 715
    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->latestScreenSnapshot:[B

    .line 716
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->pendingPrompt:Ljava/lang/String;

    if-nez p1, :cond_1

    const-string/jumbo p1, "\u0627\u0642\u0631\u0623 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0622\u0646: \u062a\u0631\u062c\u0645 \u0627\u0644\u0645\u062d\u062a\u0648\u0649 \u0627\u0644\u0645\u0647\u0645 \u0628\u0627\u062e\u062a\u0635\u0627\u0631\u060c \u062b\u0645 \u0623\u062c\u0628 \u0639\u0646 \u0623\u064a \u0633\u0624\u0627\u0644 \u0638\u0627\u0647\u0631 \u062d\u062a\u0649 \u0644\u0648 \u0643\u0627\u0646 \u0645\u062b\u0627\u0644\u064b\u0627 \u0641\u064a \u0645\u0642\u0627\u0644\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u0625\u062c\u0627\u0628\u0629 \u0628\u0644\u063a\u0629 \u0627\u0644\u0633\u0624\u0627\u0644."

    .line 717
    :cond_1
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->pendingLabel:Ljava/lang/String;

    const/4 v2, 0x0

    .line 718
    iput-object v2, p0, Lcom/mastermod/survey/FloatingService;->pendingPrompt:Ljava/lang/String;

    .line 720
    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v3, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, p1, v0, v1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda18;-><init>(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static final onScreenCaptured$lambda$32(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 2

    .line 721
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->serviceDestroyed:Z

    if-eqz v0, :cond_0

    .line 722
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    return-void

    .line 725
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->resume()V

    .line 726
    :cond_1
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    if-eqz v0, :cond_3

    .line 729
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;-><init>(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/ChatOverlay;->openChat(Lkotlin/jvm/functions/Function0;)V

    :cond_2
    return-void

    .line 734
    :cond_3
    invoke-direct {p0, p1, p2, p3}, Lcom/mastermod/survey/FloatingService;->sendToServer(Ljava/lang/String;Ljava/lang/String;[B)V

    return-void
.end method

.method static final onScreenCaptured$lambda$32$lambda$31(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;[B)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x0

    .line 730
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    .line 731
    invoke-direct {p0, p1, p2, p3}, Lcom/mastermod/survey/FloatingService;->sendToServer(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 732
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final openAccountScreen()V
    .locals 3

    .line 832
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 833
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/mastermod/survey/ProfileActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 834
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 833
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/FloatingService;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private final openLoginScreen()V
    .locals 0

    # MODIFIED: Telegram auth removed - login screen permanently disabled
    return-void
.end method

.method private final performCapture()V
    .locals 9

    .line 649
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/mastermod/survey/FloatingService;

    .line 650
    const-string/jumbo v0, "\u062c\u0644\u0633\u0629 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0634\u0627\u0634\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d\u0629. \u0627\u0636\u063a\u0637 \u0627\u0644\u0643\u0631\u0629 \u0644\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u062c\u062f\u062f\u064b\u0627."

    invoke-direct {p0, v0}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    return-void

    .line 654
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v1, :cond_1

    .line 655
    iget v1, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    iget v2, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    invoke-static {v1, v2, v3, v4}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v1

    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    move-object v2, v1

    .line 657
    const-string v1, "MagicTranslationCap"

    move-object v3, v2

    iget v2, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    move-object v4, v3

    iget v3, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    move-object v5, v4

    iget v4, p0, Lcom/mastermod/survey/FloatingService;->captureDpi:I

    .line 659
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v5, 0x10

    .line 656
    invoke-virtual/range {v0 .. v8}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 662
    :cond_1
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/FloatingService;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 664
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "captureErr: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "MastermoD"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 667
    :try_start_1
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 668
    :catch_1
    :cond_2
    :try_start_2
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 669
    :catch_2
    :cond_3
    :try_start_3
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :cond_4
    const/4 v0, 0x0

    .line 670
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 671
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    .line 672
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    .line 673
    const-string/jumbo v0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629. \u0627\u0636\u063a\u0637 \u0627\u0644\u0643\u0631\u0629 \u0644\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u062c\u062f\u062f\u064b\u0627."

    invoke-direct {p0, v0}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    return-void
.end method

.method static final performCapture$lambda$28(Lcom/mastermod/survey/FloatingService;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 662
    invoke-static {p0, v2, v0, v1}, Lcom/mastermod/survey/FloatingService;->extractFrame$default(Lcom/mastermod/survey/FloatingService;IILjava/lang/Object;)V

    return-void
.end method

.method private final registerSystemDialogsReceiver()V
    .locals 7

    .line 166
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->systemDialogsReceiverRegistered:Z

    if-eqz v0, :cond_0

    return-void

    .line 167
    :cond_0
    new-instance v3, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 170
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->systemDialogsReceiver:Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;

    .line 170
    const-string v4, "android.permission.BROADCAST_CLOSE_SYSTEM_DIALOGS"

    const/16 v2, 0x21

    if-lt v0, v2, :cond_1

    .line 172
    :try_start_1
    move-object v2, v1

    check-cast v2, Landroid/content/BroadcastReceiver;

    const/4 v5, 0x0

    const/4 v6, 0x2

    move-object v1, p0

    .line 171
    invoke-virtual/range {v1 .. v6}, Lcom/mastermod/survey/FloatingService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    goto :goto_0

    .line 180
    :cond_1
    check-cast v1, Landroid/content/BroadcastReceiver;

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v3, v4, v0}, Lcom/mastermod/survey/FloatingService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    :goto_0
    const/4 v0, 0x1

    .line 182
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->systemDialogsReceiverRegistered:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 185
    const-string/jumbo v0, "\u062a\u0639\u0630\u0651\u0631 \u062a\u0633\u062c\u064a\u0644 \u0645\u0633\u062a\u0645\u0639 \u0632\u0631 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u062d\u062f\u064a\u062b\u0629"

    check-cast p0, Ljava/lang/Throwable;

    const-string v1, "MastermoD"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final requestScreenCapturePermissionOnChatOpen(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 3

    .line 508
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isCapturing:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isScreenPermissionRequestInProgress:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 510
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->openChatAfterCapture:Z

    .line 511
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isCapturing:Z

    .line 513
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 514
    const-string/jumbo v1, "\u0627\u0642\u0631\u0623 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0622\u0646: \u062a\u0631\u062c\u0645 \u0627\u0644\u0645\u062d\u062a\u0648\u0649 \u0627\u0644\u0645\u0647\u0645 \u0628\u0627\u062e\u062a\u0635\u0627\u0631\u060c \u062b\u0645 \u0623\u062c\u0628 \u0639\u0646 \u0623\u064a \u0633\u0624\u0627\u0644 \u0638\u0627\u0647\u0631 \u062d\u062a\u0649 \u0644\u0648 \u0643\u0627\u0646 \u0645\u062b\u0627\u0644\u064b\u0627 \u0641\u064a \u0645\u0642\u0627\u0644\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u0625\u062c\u0627\u0628\u0629 \u0628\u0644\u063a\u0629 \u0627\u0644\u0633\u0624\u0627\u0644."

    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->pendingPrompt:Ljava/lang/String;

    .line 515
    const-string/jumbo v1, "\u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0634\u0627\u0634\u0629"

    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->pendingLabel:Ljava/lang/String;

    .line 517
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v1, :cond_1

    .line 520
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->suspend()V

    .line 521
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda2;-><init>(Lcom/mastermod/survey/FloatingService;)V

    const-wide/16 v1, 0xb4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 525
    :cond_1
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isScreenPermissionRequestInProgress:Z

    .line 526
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda3;-><init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V

    const-wide/16 p0, 0x78

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    return-void
.end method

.method static final requestScreenCapturePermissionOnChatOpen$lambda$20(Lcom/mastermod/survey/FloatingService;)V
    .locals 0

    .line 521
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->performCapture()V

    return-void
.end method

.method static final requestScreenCapturePermissionOnChatOpen$lambda$24(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 2

    .line 527
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eq v0, p1, :cond_0

    .line 528
    const-string/jumbo p1, "\u062a\u0639\u0630\u0651\u0631 \u0628\u062f\u0621 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0634\u0627\u0634\u0629. \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    return-void

    .line 532
    :cond_0
    sget-object v0, Lcom/mastermod/survey/PermissionActivity;->Companion:Lcom/mastermod/survey/PermissionActivity$Companion;

    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda9;-><init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/PermissionActivity$Companion;->setOnResult(Lkotlin/jvm/functions/Function2;)V

    .line 550
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-class v1, Lcom/mastermod/survey/PermissionActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x10000000

    .line 551
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 550
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/FloatingService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 554
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isScreenPermissionRequestInProgress:Z

    .line 555
    sget-object v0, Lcom/mastermod/survey/PermissionActivity;->Companion:Lcom/mastermod/survey/PermissionActivity$Companion;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/PermissionActivity$Companion;->setOnResult(Lkotlin/jvm/functions/Function2;)V

    .line 556
    const-string/jumbo v0, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0637\u0644\u0628 \u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0634\u0627\u0634\u0629"

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "MastermoD"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 557
    const-string/jumbo p1, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0646\u0627\u0641\u0630\u0629 \u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0634\u0627\u0634\u0629. \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    return-void
.end method

.method static final requestScreenCapturePermissionOnChatOpen$lambda$24$lambda$22(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;ILandroid/content/Intent;)Lkotlin/Unit;
    .locals 2

    const/4 v0, 0x0

    .line 533
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isScreenPermissionRequestInProgress:Z

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    .line 535
    invoke-direct {p0, p2, p3}, Lcom/mastermod/survey/FloatingService;->createMediaProjectionSession(ILandroid/content/Intent;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 537
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->suspend()V

    .line 538
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance p2, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda19;

    invoke-direct {p2, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda19;-><init>(Lcom/mastermod/survey/FloatingService;)V

    const-wide/16 v0, 0xb4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_0
    if-ne p2, v0, :cond_1

    .line 542
    const-string/jumbo p1, "\u062a\u0639\u0630\u0651\u0631 \u0628\u062f\u0621 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0634\u0627\u0634\u0629. \u0627\u0636\u063a\u0637 \u0627\u0644\u0643\u0631\u0629 \u0644\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u062c\u062f\u062f\u064b\u0627."

    goto :goto_0

    .line 544
    :cond_1
    const-string/jumbo p1, "\u0644\u0645 \u062a\u062a\u0645 \u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629 \u0639\u0644\u0649 \u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0634\u0627\u0634\u0629. \u0627\u0636\u063a\u0637 \u0627\u0644\u0643\u0631\u0629 \u0644\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u062c\u062f\u062f\u064b\u0627."

    .line 540
    :goto_0
    invoke-direct {p0, p1}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure(Ljava/lang/String;)V

    .line 547
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final requestScreenCapturePermissionOnChatOpen$lambda$24$lambda$22$lambda$21(Lcom/mastermod/survey/FloatingService;)V
    .locals 0

    .line 538
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->performCapture()V

    return-void
.end method

.method private final saveBallPosition(II)V
    .locals 1

    .line 330
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->prefs:Landroid/content/SharedPreferences;

    if-nez p0, :cond_0

    const-string p0, "prefs"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "ball_x"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "ball_y"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final sendToServer(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 8

    invoke-static {p3}, Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z

    move-result v0

    if-eqz v0, :cond_lens_skip

    return-void

    :cond_lens_skip

    .line 742
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isChatBusy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 743
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->isChatBusy:Z

    .line 745
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v1, :cond_1

    invoke-virtual {v1, p2}, Lcom/mastermod/survey/ChatOverlay;->addUserBubble(Ljava/lang/String;)Z

    .line 746
    :cond_1
    iget-object p2, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/mastermod/survey/ChatOverlay;->startAssistantBubble()Z

    .line 747
    :cond_2
    iget-object p2, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p2, :cond_3

    const-string/jumbo v1, "\u064a\u0641\u0643\u0651\u0631..."

    invoke-virtual {p2, v1, v0}, Lcom/mastermod/survey/ChatOverlay;->setStatus(Ljava/lang/String;Z)V

    .line 749
    :cond_3
    sget-object p2, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    invoke-virtual {p2}, Lcom/mastermod/survey/AuthManager;->isLoggedIn()Z

    move-result p2

    if-nez p2, :cond_7

    .line 750
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p1, :cond_4

    .line 751
    const-string/jumbo p2, "⚠️ تعذّر الاتصال بالخدمة. أعد المحاولة لاحقًا."

    .line 750
    invoke-virtual {p1, p2, v0}, Lcom/mastermod/survey/ChatOverlay;->finalizeAssistantBubble(Ljava/lang/String;Z)Z

    .line 752
    :cond_4
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    const/4 p2, 0x0

    if-eqz p1, :cond_5

    const-string/jumbo p3, "\u062c\u0627\u0647\u0632"

    invoke-virtual {p1, p3, p2}, Lcom/mastermod/survey/ChatOverlay;->setStatus(Ljava/lang/String;Z)V

    .line 753
    :cond_5
    iput-boolean p2, p0, Lcom/mastermod/survey/FloatingService;->isChatBusy:Z

    .line 754
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->isChatOpen()Z

    move-result p1

    if-ne p1, v0, :cond_6

    goto :goto_0

    :cond_6
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 755
    :goto_0
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->openLoginScreen()V

    return-void

    .line 759
    :cond_7
    sget-object p2, Lcom/mastermod/survey/MemoryManager;->INSTANCE:Lcom/mastermod/survey/MemoryManager;

    invoke-virtual {p2}, Lcom/mastermod/survey/MemoryManager;->buildSystem()Ljava/lang/String;

    move-result-object v5

    .line 762
    sget-object v0, Lcom/mastermod/survey/ServerClient;->INSTANCE:Lcom/mastermod/survey/ServerClient;

    .line 764
    iget-object p2, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 762
    new-instance v6, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda7;

    invoke-direct {v6, p0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda7;-><init>(Lcom/mastermod/survey/FloatingService;)V

    new-instance v7, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda8;-><init>(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;)V

    const-string v1, "fast"

    move-object v3, p1

    move-object v4, p3

    invoke-virtual/range {v0 .. v7}, Lcom/mastermod/survey/ServerClient;->chat(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService;->activeChatCall:Lokhttp3/Call;

    return-void
.end method

.method static final sendToServer$lambda$33(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "acc"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 769
    iget-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->serviceDestroyed:Z

    if-nez v0, :cond_1

    .line 770
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/mastermod/survey/ChatOverlay;->updateStream(Ljava/lang/String;)Z

    .line 771
    :cond_0
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p0, :cond_1

    const-string/jumbo p1, "\u064a\u0643\u062a\u0628..."

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/mastermod/survey/ChatOverlay;->setStatus(Ljava/lang/String;Z)V

    .line 773
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final sendToServer$lambda$37(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;Lcom/mastermod/survey/ServerClient$Err;)Lkotlin/Unit;
    .locals 2

    .line 775
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;-><init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ServerClient$Err;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 818
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final sendToServer$lambda$37$lambda$36(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ServerClient$Err;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12

    const/4 v0, 0x0

    .line 776
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->activeChatCall:Lokhttp3/Call;

    .line 777
    iget-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->serviceDestroyed:Z

    if-eqz v1, :cond_0

    .line 778
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    return-void

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_4

    .line 783
    iget-object p2, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p2, :cond_1

    .line 784
    sget-object p3, Lcom/mastermod/survey/ServerClient;->INSTANCE:Lcom/mastermod/survey/ServerClient;

    invoke-virtual {p1}, Lcom/mastermod/survey/ServerClient$Err;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/mastermod/survey/ServerClient;->friendlyError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 783
    invoke-virtual {p2, p3, v1}, Lcom/mastermod/survey/ChatOverlay;->finalizeAssistantBubble(Ljava/lang/String;Z)Z

    .line 785
    :cond_1
    invoke-virtual {p1}, Lcom/mastermod/survey/ServerClient$Err;->getCode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    sparse-switch p2, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string p2, "nokey"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_2

    :sswitch_1
    const-string p2, "auth"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_2

    .line 787
    :cond_2
    # MODIFIED: auth errors no longer trigger logout or open the login screen

    goto/16 :goto_2

    .line 785
    :sswitch_2
    const-string p2, "payment"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_2

    :sswitch_3
    const-string p2, "badkey"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_2

    .line 791
    :cond_3
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->openAccountScreen()V

    goto/16 :goto_2

    :cond_4
    if-eqz p2, :cond_b

    .line 797
    sget-object p1, Lcom/mastermod/survey/MemoryManager;->INSTANCE:Lcom/mastermod/survey/MemoryManager;

    invoke-virtual {p1, p2}, Lcom/mastermod/survey/MemoryManager;->splitHidden(Ljava/lang/String;)Lkotlin/Triple;

    move-result-object p1

    .line 796
    invoke-virtual {p1}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 799
    iget-object v5, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v5, :cond_6

    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_5

    move-object v6, p2

    :cond_5
    check-cast v6, Ljava/lang/String;

    const/4 v7, 0x2

    invoke-static {v5, v6, v2, v7, v0}, Lcom/mastermod/survey/ChatOverlay;->finalizeAssistantBubble$default(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;ZILjava/lang/Object;)Z

    .line 801
    :cond_6
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    const-string v5, "user"

    invoke-static {v5, p3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 802
    iget-object p3, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    check-cast p3, Ljava/util/Collection;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_7

    goto :goto_0

    :cond_7
    move-object p2, v0

    :goto_0
    const-string v0, "model"

    invoke-static {v0, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 803
    :goto_1
    iget-object p2, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/16 p3, 0x18

    if-le p2, p3, :cond_8

    iget-object p2, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->removeFirst()Ljava/lang/Object;

    goto :goto_1

    .line 805
    :cond_8
    sget-object p2, Lcom/mastermod/survey/MemoryManager;->INSTANCE:Lcom/mastermod/survey/MemoryManager;

    invoke-virtual {p2}, Lcom/mastermod/survey/MemoryManager;->getEnabled()Z

    move-result p2

    if-eqz p2, :cond_b

    .line 806
    sget-object p2, Lcom/mastermod/survey/MemoryManager;->INSTANCE:Lcom/mastermod/survey/MemoryManager;

    invoke-virtual {p2, v4, p1}, Lcom/mastermod/survey/MemoryManager;->learn(Ljava/lang/String;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p1

    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 807
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    check-cast p3, Ljava/util/List;

    if-lez p2, :cond_9

    .line 808
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83d\udcbe \u062d\u064f\u0641\u0638\u062a "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u0625\u062c\u0627\u0628\u0629 \u0641\u064a \u0630\u0627\u0643\u0631\u062a\u0643"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 809
    :cond_9
    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_a

    move-object v3, p1

    check-cast v3, Ljava/lang/Iterable;

    const-string/jumbo p1, "\u060c "

    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    const/16 v10, 0x3e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\ud83e\udde0 \u062a\u0639\u0644\u0651\u0645\u062a \u0639\u0646\u0643: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 810
    :cond_a
    move-object p1, p3

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p1, :cond_b

    move-object v3, p3

    check-cast v3, Ljava/lang/Iterable;

    const-string p2, "   \u2022   "

    move-object v4, p2

    check-cast v4, Ljava/lang/CharSequence;

    const/16 v10, 0x3e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mastermod/survey/ChatOverlay;->addNoteRow(Ljava/lang/String;)Z

    .line 814
    :cond_b
    :goto_2
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p1, :cond_c

    const-string/jumbo p2, "\u062c\u0627\u0647\u0632"

    invoke-virtual {p1, p2, v2}, Lcom/mastermod/survey/ChatOverlay;->setStatus(Ljava/lang/String;Z)V

    .line 815
    :cond_c
    iput-boolean v2, p0, Lcom/mastermod/survey/FloatingService;->isChatBusy:Z

    .line 816
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->isChatOpen()Z

    move-result p1

    if-ne p1, v1, :cond_d

    return-void

    :cond_d
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x533f17c6 -> :sswitch_3
        -0x2ee3cdfa -> :sswitch_2
        0x2ddda8 -> :sswitch_1
        0x6422cfe -> :sswitch_0
    .end sparse-switch
.end method

.method private final setupDrag(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 11

    .line 352
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    new-instance v3, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    new-instance v4, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    new-instance v5, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 353
    new-instance v6, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 354
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41200000    # 10.0f

    mul-float v7, v1, v0

    .line 355
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v9, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 358
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallView()Landroid/view/View;

    move-result-object v10

    new-instance v0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;

    move-object v8, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v9}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;-><init>(Lcom/mastermod/survey/ChatOverlay;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;FLcom/mastermod/survey/FloatingService;I)V

    invoke-virtual {v10, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-static {v10, v0}, Lcom/mastermod/survey/EdgeStripHelper;->wrap(Landroid/view/View;Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method static final setupDrag$lambda$17(Lcom/mastermod/survey/ChatOverlay;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;FLcom/mastermod/survey/FloatingService;ILandroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p7

    move/from16 v7, p8

    .line 359
    invoke-virtual/range {p10 .. p10}, Landroid/view/MotionEvent;->getAction()I

    move-result v8

    const/4 v10, 0x1

    if-eqz v8, :cond_e

    const-wide/16 v11, 0x140

    const-wide/16 v13, 0x78

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 p9, 0x0

    const/4 v9, 0x2

    if-eq v8, v10, :cond_9

    if-eq v8, v9, :cond_3

    const/4 v1, 0x3

    if-eq v8, v1, :cond_0

    return p9

    .line 434
    :cond_0
    iget-boolean v1, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v1, :cond_2

    .line 435
    iget-object v1, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/mastermod/survey/CloseTargetOverlay;->hide()V

    .line 436
    :cond_1
    invoke-direct {v6, v0, v7}, Lcom/mastermod/survey/FloatingService;->snapToEdge(Lcom/mastermod/survey/ChatOverlay;I)V

    .line 437
    iget-object v1, v6, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v2, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda6;

    invoke-direct {v2, v6, v0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda6;-><init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v1, v2, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 439
    :cond_2
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v15}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v15}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    move/from16 v0, p9

    .line 440
    iput-boolean v0, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return v10

    .line 372
    :cond_3
    invoke-virtual/range {p10 .. p10}, Landroid/view/MotionEvent;->getRawX()F

    move-result v8

    iget v3, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v8, v3

    .line 373
    invoke-virtual/range {p10 .. p10}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget v4, v4, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v3, v4

    .line 375
    iget-boolean v4, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v4, :cond_6

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, p6

    if-gtz v4, :cond_4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, p6

    if-lez v4, :cond_6

    .line 376
    :cond_4
    iput-boolean v10, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 378
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const v11, 0x3f88f5c3    # 1.07f

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v11, 0x64

    .line 379
    invoke-virtual {v4, v11, v12}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v4, 0x0

    .line 383
    invoke-virtual {v0, v4}, Lcom/mastermod/survey/ChatOverlay;->closeChat(Z)V

    .line 385
    iget-object v4, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-nez v4, :cond_5

    new-instance v4, Lcom/mastermod/survey/CloseTargetOverlay;

    move-object v11, v6

    check-cast v11, Landroid/content/Context;

    invoke-direct {v4, v11}, Lcom/mastermod/survey/CloseTargetOverlay;-><init>(Landroid/content/Context;)V

    iput-object v4, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    .line 386
    :cond_5
    iget-object v4, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Lcom/mastermod/survey/CloseTargetOverlay;->show()V

    .line 389
    :cond_6
    iget-boolean v4, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v4, :cond_8

    .line 391
    invoke-direct {v6}, Lcom/mastermod/survey/FloatingService;->currentScreenH()I

    move-result v4

    .line 392
    iget v1, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    int-to-float v1, v1

    add-float/2addr v1, v8

    float-to-int v1, v1

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v5

    sub-int v5, v7, v5

    const/4 v7, 0x0

    invoke-static {v1, v7, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 393
    iget v2, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    int-to-float v2, v2

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v3

    sub-int/2addr v4, v3

    invoke-static {v2, v7, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    .line 394
    invoke-virtual {v0, v1, v2}, Lcom/mastermod/survey/ChatOverlay;->moveBall(II)V

    .line 395
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallX()I

    move-result v1

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v2

    div-int/2addr v2, v9

    add-int/2addr v1, v2

    .line 396
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallY()I

    move-result v2

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v0

    div-int/2addr v0, v9

    add-int/2addr v2, v0

    .line 397
    iget-object v0, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-eqz v0, :cond_8

    if-eqz v0, :cond_7

    invoke-virtual {v0, v1, v2}, Lcom/mastermod/survey/CloseTargetOverlay;->isOver(II)Z

    move-result v1

    if-ne v1, v10, :cond_7

    move v9, v10

    goto :goto_0

    :cond_7
    const/4 v9, 0x0

    :goto_0
    invoke-virtual {v0, v9}, Lcom/mastermod/survey/CloseTargetOverlay;->setActive(Z)V

    :cond_8
    return v10

    .line 404
    :cond_9
    iget-boolean v1, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v1, :cond_d

    .line 405
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallX()I

    move-result v1

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v2

    div-int/2addr v2, v9

    add-int/2addr v1, v2

    .line 406
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallY()I

    move-result v2

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v3

    div-int/2addr v3, v9

    add-int/2addr v2, v3

    .line 408
    iget-object v3, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-eqz v3, :cond_b

    invoke-virtual {v3, v1, v2}, Lcom/mastermod/survey/CloseTargetOverlay;->isOver(II)Z

    move-result v1

    if-ne v1, v10, :cond_b

    .line 410
    iget-object v1, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/mastermod/survey/CloseTargetOverlay;->hide()V

    .line 411
    :cond_a
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 412
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    .line 413
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 414
    new-instance v1, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda4;

    invoke-direct {v1, v6}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda4;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 415
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 417
    :cond_b
    iget-object v1, v6, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/mastermod/survey/CloseTargetOverlay;->hide()V

    .line 418
    :cond_c
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v15}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v15}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v13, v14}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 419
    invoke-direct {v6, v0, v7}, Lcom/mastermod/survey/FloatingService;->snapToEdge(Lcom/mastermod/survey/ChatOverlay;I)V

    .line 421
    iget-object v1, v6, Lcom/mastermod/survey/FloatingService;->main:Landroid/os/Handler;

    new-instance v2, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda5;

    invoke-direct {v2, v6, v0}, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda5;-><init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V

    invoke-virtual {v1, v2, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 427
    :cond_d
    invoke-direct {v6, v0}, Lcom/mastermod/survey/FloatingService;->onBallClicked(Lcom/mastermod/survey/ChatOverlay;)V

    :goto_1
    const/4 v7, 0x0

    .line 429
    iput-boolean v7, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return v10

    :cond_e
    const/4 v7, 0x0

    .line 363
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->cancelBallAnimation()V

    .line 364
    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallX()I

    move-result v6

    iput v6, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v0}, Lcom/mastermod/survey/ChatOverlay;->getBallY()I

    move-result v0

    iput v0, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 365
    invoke-virtual/range {p10 .. p10}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, v3, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    invoke-virtual/range {p10 .. p10}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, v4, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 366
    iput-boolean v7, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return v10
.end method

.method static final setupDrag$lambda$17$lambda$14(Lcom/mastermod/survey/FloatingService;)V
    .locals 0

    .line 414
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->stopSelf()V

    return-void
.end method

.method static final setupDrag$lambda$17$lambda$15(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 1

    .line 421
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallX()I

    move-result v0

    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallY()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/mastermod/survey/FloatingService;->saveBallPosition(II)V

    return-void
.end method

.method static final setupDrag$lambda$17$lambda$16(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 1

    .line 437
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallX()I

    move-result v0

    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallY()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/mastermod/survey/FloatingService;->saveBallPosition(II)V

    return-void
.end method

.method private final snapToEdge(Lcom/mastermod/survey/ChatOverlay;I)V
    .locals 9

    .line 451
    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v0

    float-to-int v0, v1

    .line 452
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallX()I

    move-result v1

    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    .line 453
    div-int/lit8 v2, p2, 0x2

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 454
    :cond_0
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v1

    sub-int/2addr p2, v1

    sub-int v0, p2, v0

    :goto_0
    move v2, v0

    .line 457
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->currentScreenH()I

    move-result p2

    .line 458
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallY()I

    move-result v0

    .line 460
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallSize()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Lcom/mastermod/survey/FloatingService;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, p0

    float-to-int p0, v1

    sub-int/2addr p2, p0

    const/4 p0, 0x0

    .line 458
    invoke-static {v0, p0, p2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    .line 462
    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallY()I

    move-result p2

    if-eq p0, p2, :cond_1

    invoke-virtual {p1}, Lcom/mastermod/survey/ChatOverlay;->getBallX()I

    move-result p2

    invoke-virtual {p1, p2, p0}, Lcom/mastermod/survey/ChatOverlay;->moveBall(II)V

    :cond_1
    const/16 v7, 0xa

    const/4 v8, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x12c

    const/4 v6, 0x0

    move-object v1, p1

    .line 464
    invoke-static/range {v1 .. v8}, Lcom/mastermod/survey/ChatOverlay;->animateBall$default(Lcom/mastermod/survey/ChatOverlay;IIJLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 7

    const-string v0, "MastermoD"

    const-string v1, "newConfig"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 120
    iget p1, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    .line 121
    iget v1, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    .line 122
    iget v2, p0, Lcom/mastermod/survey/FloatingService;->captureDpi:I

    .line 123
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->computeCaptureDimensions()V

    .line 124
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->computeSafeBottom()V

    .line 126
    iget v3, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    if-ne p1, v3, :cond_0

    iget p1, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    if-ne v1, p1, :cond_0

    iget p1, p0, Lcom/mastermod/survey/FloatingService;->captureDpi:I

    if-eq v2, p1, :cond_7

    .line 129
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 130
    iget-object p1, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    .line 131
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v1, :cond_6

    const/4 v1, 0x0

    .line 133
    :try_start_0
    iget v2, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    iget v3, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    const/4 v4, 0x1

    const/4 v5, 0x2

    invoke-static {v2, v3, v4, v5}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 135
    const-string/jumbo v3, "\u062a\u0639\u0630\u0651\u0631 \u062a\u062d\u062f\u064a\u062b \u0623\u0628\u0639\u0627\u062f \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629"

    check-cast v2, Ljava/lang/Throwable;

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_6

    .line 140
    :try_start_1
    iget-object v3, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v3, :cond_1

    iget v4, p0, Lcom/mastermod/survey/FloatingService;->captureW:I

    iget v5, p0, Lcom/mastermod/survey/FloatingService;->captureH:I

    iget v6, p0, Lcom/mastermod/survey/FloatingService;->captureDpi:I

    invoke-virtual {v3, v4, v5, v6}, Landroid/hardware/display/VirtualDisplay;->resize(III)V

    .line 141
    :cond_1
    iget-object v3, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V

    .line 142
    :cond_2
    iput-object v2, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    if-eqz p1, :cond_6

    .line 143
    invoke-virtual {p1}, Landroid/media/ImageReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 145
    invoke-virtual {v2}, Landroid/media/ImageReader;->close()V

    .line 149
    :try_start_2
    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 150
    :catch_2
    :cond_3
    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 151
    :try_start_3
    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/media/ImageReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 152
    :catch_3
    :cond_4
    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    .line 153
    :try_start_4
    iget-object v2, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 154
    :catch_4
    :cond_5
    iput-object v1, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    .line 155
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 156
    const-string/jumbo v1, "\u062a\u0639\u0630\u0651\u0631 \u0625\u0639\u0627\u062f\u0629 \u062a\u0647\u064a\u0626\u0629 \u0633\u0637\u062d \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    :cond_6
    :goto_1
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/mastermod/survey/ChatOverlay;->onScreenConfigurationChanged()Z

    :cond_7
    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 99
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    sput-object p0, Lcom/mastermod/survey/FloatingService;->running:Lcom/mastermod/survey/FloatingService;

    .line 100
    sget-object v0, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/AuthManager;->init(Landroid/content/Context;)V

    .line 101
    sget-object v0, Lcom/mastermod/survey/MemoryManager;->INSTANCE:Lcom/mastermod/survey/MemoryManager;

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/MemoryManager;->init(Landroid/content/Context;)V

    .line 102
    const-string v0, "ball_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/FloatingService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "getSharedPreferences(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->prefs:Landroid/content/SharedPreferences;

    .line 103
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->createNotificationChannel()V

    .line 104
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/16 v2, 0x3e9

    if-lt v0, v1, :cond_0

    .line 105
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->buildNotification()Landroid/app/Notification;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v2, v0, v1}, Lcom/mastermod/survey/FloatingService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 108
    :cond_0
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->buildNotification()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/mastermod/survey/FloatingService;->startForeground(ILandroid/app/Notification;)V

    .line 110
    :goto_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/FloatingService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->windowManager:Landroid/view/WindowManager;

    .line 111
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->computeCaptureDimensions()V

    .line 112
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->computeSafeBottom()V

    .line 113
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->initOverlay()V

    .line 114
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->registerSystemDialogsReceiver()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const/4 v0, 0x1

    .line 861
    iput-boolean v0, p0, Lcom/mastermod/survey/FloatingService;->serviceDestroyed:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/FloatingService;->running:Lcom/mastermod/survey/FloatingService;

    invoke-static {}, Lcom/mastermod/survey/EdgeStripHelper;->cleanup()V

    .line 862
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService;->activeChatCall:Lokhttp3/Call;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 863
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->activeChatCall:Lokhttp3/Call;

    .line 864
    invoke-direct {p0}, Lcom/mastermod/survey/FloatingService;->clearScreenSnapshot()V

    .line 865
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 866
    iget-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->systemDialogsReceiverRegistered:Z

    if-eqz v1, :cond_1

    .line 868
    :try_start_0
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->systemDialogsReceiver:Lcom/mastermod/survey/FloatingService$systemDialogsReceiver$1;

    check-cast v1, Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Lcom/mastermod/survey/FloatingService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x0

    .line 871
    iput-boolean v1, p0, Lcom/mastermod/survey/FloatingService;->systemDialogsReceiverRegistered:Z

    .line 873
    :cond_1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 874
    sget-object v1, Lcom/mastermod/survey/PermissionActivity;->Companion:Lcom/mastermod/survey/PermissionActivity$Companion;

    invoke-virtual {v1, v0}, Lcom/mastermod/survey/PermissionActivity$Companion;->setOnResult(Lkotlin/jvm/functions/Function2;)V

    .line 875
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->chatOverlay:Lcom/mastermod/survey/ChatOverlay;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/mastermod/survey/ChatOverlay;->destroy()V

    .line 876
    :cond_2
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 877
    :cond_3
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->imageReader:Landroid/media/ImageReader;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    .line 878
    :cond_4
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/media/projection/MediaProjection;->stop()V

    .line 879
    :cond_5
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->memoryOverlay:Lcom/mastermod/survey/MemoryOverlay;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/mastermod/survey/MemoryOverlay;->hide()V

    .line 880
    :cond_6
    iget-object v1, p0, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/mastermod/survey/CloseTargetOverlay;->destroy()V

    .line 881
    :cond_7
    iput-object v0, p0, Lcom/mastermod/survey/FloatingService;->closeTarget:Lcom/mastermod/survey/CloseTargetOverlay;

    return-void
.end method
