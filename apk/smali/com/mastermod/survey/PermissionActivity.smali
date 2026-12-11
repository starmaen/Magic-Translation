.class public final Lcom/mastermod/survey/PermissionActivity;
.super Landroidx/activity/ComponentActivity;
.source "PermissionActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/PermissionActivity$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u000b2\u00020\u0001:\u0001\u000bB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0007\u001a\u00020\u00082\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0014R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/mastermod/survey/PermissionActivity;",
        "Landroidx/activity/ComponentActivity;",
        "<init>",
        "()V",
        "screenCaptureLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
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
.field public static final Companion:Lcom/mastermod/survey/PermissionActivity$Companion;

.field public static final REQ_CAPTURE:I = 0x3e9

.field private static onResult:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Landroid/content/Intent;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final screenCaptureLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mastermod/survey/PermissionActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mastermod/survey/PermissionActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/mastermod/survey/PermissionActivity;->Companion:Lcom/mastermod/survey/PermissionActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 18
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 17
    new-instance v1, Lcom/mastermod/survey/PermissionActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/PermissionActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/PermissionActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/PermissionActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/PermissionActivity;->screenCaptureLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$getOnResult$cp()Lkotlin/jvm/functions/Function2;
    .locals 1

    .line 10
    sget-object v0, Lcom/mastermod/survey/PermissionActivity;->onResult:Lkotlin/jvm/functions/Function2;

    return-object v0
.end method

.method public static final synthetic access$setOnResult$cp(Lkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 10
    sput-object p0, Lcom/mastermod/survey/PermissionActivity;->onResult:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method static final screenCaptureLauncher$lambda$0(Lcom/mastermod/survey/PermissionActivity;Landroidx/activity/result/ActivityResult;)V
    .locals 2

    const-string v0, "result"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    sget-object v0, Lcom/mastermod/survey/PermissionActivity;->onResult:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getResultCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getData()Landroid/content/Intent;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 p1, 0x0

    .line 21
    sput-object p1, Lcom/mastermod/survey/PermissionActivity;->onResult:Lkotlin/jvm/functions/Function2;

    .line 22
    invoke-virtual {p0}, Lcom/mastermod/survey/PermissionActivity;->finish()V

    .line 23
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0}, Lcom/mastermod/survey/ActivityTransitionsKt;->applyLegacyMastermodTransitionIfNeeded(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 27
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/mastermod/survey/ActivityTransitionsKt;->configureMastermodTransitions(Landroid/app/Activity;)V

    if-nez p1, :cond_0

    .line 30
    const-string p1, "media_projection"

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/PermissionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.media.projection.MediaProjectionManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    .line 31
    iget-object p0, p0, Lcom/mastermod/survey/PermissionActivity;->screenCaptureLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p1}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "createScreenCaptureIntent(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
