.class public final Lcom/mastermod/survey/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/MainActivity$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014J\u0008\u0010\r\u001a\u00020\nH\u0002J\u0008\u0010\u000e\u001a\u00020\nH\u0002J\u0008\u0010\u000f\u001a\u00020\nH\u0002J\u0012\u0010\u0010\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/mastermod/survey/MainActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "<init>",
        "()V",
        "keepActivityVisibleForAutomaticLoginReturn",
        "",
        "overlayPermissionLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "beginPostLoginPermissionFlow",
        "requestOverlayPermissionIfNeeded",
        "startFloatingServiceForCurrentEntry",
        "startFloatingService",
        "moveTaskToBack",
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
.field public static final Companion:Lcom/mastermod/survey/MainActivity$Companion;

.field public static final EXTRA_POST_LOGIN_PERMISSION_FLOW:Ljava/lang/String; = "com.mastermod.survey.POST_LOGIN_PERMISSION_FLOW"


# instance fields
.field private keepActivityVisibleForAutomaticLoginReturn:Z

.field private final overlayPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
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

    new-instance v0, Lcom/mastermod/survey/MainActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mastermod/survey/MainActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/mastermod/survey/MainActivity;->Companion:Lcom/mastermod/survey/MainActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 26
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 25
    new-instance v1, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/MainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mastermod/survey/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/MainActivity;->overlayPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method private final beginPostLoginPermissionFlow()V
    .locals 3

    .line 83
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 85
    invoke-direct {p0}, Lcom/mastermod/survey/MainActivity;->startFloatingServiceForCurrentEntry()V

    return-void

    .line 89
    :cond_0
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 90
    const-string/jumbo v0, "\u0625\u0639\u062f\u0627\u062f \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 91
    const-string/jumbo v1, "\u064a\u062d\u062a\u0627\u062c \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0625\u0644\u0649 \u0628\u0639\u0636 \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0627\u062a \u0644\u064a\u0639\u0645\u0644 \u0628\u0634\u0643\u0644 \u0635\u062d\u064a\u062d. \u0627\u0636\u063a\u0637 \u00ab\u0645\u062a\u0627\u0628\u0639\u0629\u00bb \u0644\u0645\u0646\u062d \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0627\u062a \u0627\u0644\u0645\u0637\u0644\u0648\u0628\u0629."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 92
    const-string/jumbo v1, "\u0645\u062a\u0627\u0628\u0639\u0629"

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mastermod/survey/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 95
    const-string/jumbo v0, "\u0644\u0627\u062d\u0642\u064b\u0627"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 96
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method static final beginPostLoginPermissionFlow$lambda$5(Lcom/mastermod/survey/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mastermod/survey/MainActivity;->requestOverlayPermissionIfNeeded()V

    return-void
.end method

.method static final onCreate$lambda$1(Lcom/mastermod/survey/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/mastermod/survey/MainActivity;->requestOverlayPermissionIfNeeded()V

    return-void
.end method

.method static final onCreate$lambda$2(Lcom/mastermod/survey/MainActivity;Landroid/view/View;)V
    .locals 2

    .line 59
    new-instance p1, Landroid/content/Intent;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-class v1, Lcom/mastermod/survey/FloatingService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 60
    const-string/jumbo p0, "\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p1, 0x0

    invoke-static {v0, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static final onCreate$lambda$3(Lcom/mastermod/survey/MainActivity;Landroid/view/View;)V
    .locals 2

    .line 64
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    check-cast p0, Landroid/content/Context;

    const-class v1, Lcom/mastermod/survey/AccountActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p1, v0}, Lcom/mastermod/survey/ActivityTransitionsKt;->startActivityWithMastermodTransition(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method

.method static final onCreate$lambda$4(Lcom/mastermod/survey/MainActivity;)V
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/mastermod/survey/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mastermod/survey/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 76
    invoke-direct {p0}, Lcom/mastermod/survey/MainActivity;->beginPostLoginPermissionFlow()V

    :cond_0
    return-void
.end method

.method static final overlayPermissionLauncher$lambda$0(Lcom/mastermod/survey/MainActivity;Landroidx/activity/result/ActivityResult;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 31
    invoke-direct {p0}, Lcom/mastermod/survey/MainActivity;->startFloatingServiceForCurrentEntry()V

    return-void

    .line 35
    :cond_0
    const-string/jumbo p0, "\u0644\u0645 \u064a\u062a\u0645 \u062a\u0641\u0639\u064a\u0644 \u0635\u0644\u0627\u062d\u064a\u0629 \u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a. \u064a\u0645\u0643\u0646\u0643 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u0646 \u0632\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629."

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    .line 33
    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 37
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final requestOverlayPermissionIfNeeded()V
    .locals 5

    .line 100
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 101
    invoke-direct {p0}, Lcom/mastermod/survey/MainActivity;->startFloatingServiceForCurrentEntry()V

    return-void

    .line 105
    :cond_0
    new-instance v1, Landroid/content/Intent;

    .line 107
    invoke-virtual {p0}, Lcom/mastermod/survey/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "package:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 105
    const-string v3, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 111
    :try_start_0
    iget-object p0, p0, Lcom/mastermod/survey/MainActivity;->overlayPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 115
    :catch_0
    const-string/jumbo p0, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0629. \u0627\u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0623\u0646\u062f\u0631\u0648\u064a\u062f \u062b\u0645 \u0641\u0639\u0651\u0644 \u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0644\u0647\u0630\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642."

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    .line 113
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 117
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final startFloatingService(Z)Z
    .locals 6

    .line 132
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    .line 135
    const-string/jumbo p0, "\u064a\u062c\u0628 \u062a\u0641\u0639\u064a\u0644 \u0625\u0630\u0646 \u0627\u0644\u0638\u0647\u0648\u0631 \u0641\u0648\u0642 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0623\u0648\u0644\u064b\u0627."

    check-cast p0, Ljava/lang/CharSequence;

    .line 133
    invoke-static {v0, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 137
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v2

    .line 142
    :cond_0
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    const-class v5, Lcom/mastermod/survey/FloatingService;

    invoke-direct {v1, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lcom/mastermod/survey/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 143
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-string/jumbo v4, "\u062a\u0645 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0643\u0631\u0629 \u0627\u0644\u0639\u0627\u0626\u0645\u0629"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    if-eqz p1, :cond_1

    .line 145
    invoke-virtual {p0, v3}, Lcom/mastermod/survey/MainActivity;->moveTaskToBack(Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return v3

    .line 151
    :catch_0
    const-string/jumbo p0, "\u062a\u0639\u0630\u0651\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u062e\u062f\u0645\u0629. \u0627\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0645\u062c\u062f\u062f\u064b\u0627 \u0648\u062a\u0623\u0643\u062f \u0645\u0646 \u0645\u0646\u062d \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0627\u062a \u0627\u0644\u0645\u0637\u0644\u0648\u0628\u0629."

    check-cast p0, Ljava/lang/CharSequence;

    .line 149
    invoke-static {v0, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 153
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v2
.end method

.method static synthetic startFloatingService$default(Lcom/mastermod/survey/MainActivity;ZILjava/lang/Object;)Z
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 130
    :cond_0
    invoke-direct {p0, p1}, Lcom/mastermod/survey/MainActivity;->startFloatingService(Z)Z

    move-result p0

    return p0
.end method

.method private final startFloatingServiceForCurrentEntry()V
    .locals 1

    .line 122
    iget-boolean v0, p0, Lcom/mastermod/survey/MainActivity;->keepActivityVisibleForAutomaticLoginReturn:Z

    xor-int/lit8 v0, v0, 0x1

    .line 123
    invoke-direct {p0, v0}, Lcom/mastermod/survey/MainActivity;->startFloatingService(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/mastermod/survey/MainActivity;->keepActivityVisibleForAutomaticLoginReturn:Z

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 42
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    sget-object v0, Lcom/mastermod/survey/TelegramAuthPollingService;->Companion:Lcom/mastermod/survey/TelegramAuthPollingService$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/TelegramAuthPollingService$Companion;->clearSuccessNotification(Landroid/content/Context;)V

    .line 44
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/mastermod/survey/ActivityTransitionsKt;->configureMastermodTransitions(Landroid/app/Activity;)V

    .line 46
    invoke-virtual {p0}, Lcom/mastermod/survey/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "com.mastermod.survey.POST_LOGIN_PERMISSION_FLOW"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 45
    iput-boolean v0, p0, Lcom/mastermod/survey/MainActivity;->keepActivityVisibleForAutomaticLoginReturn:Z

    .line 47
    sget v0, Lcom/mastermod/survey/R$layout;->activity_main:I

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/MainActivity;->setContentView(I)V

    .line 49
    sget v0, Lcom/mastermod/survey/R$id;->mainCard:I

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 51
    sget v2, Lcom/mastermod/survey/R$anim;->slide_up_fade:I

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    .line 50
    invoke-virtual {v0, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 54
    sget v2, Lcom/mastermod/survey/R$id;->btnStartService:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    new-instance v3, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mastermod/survey/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    sget v2, Lcom/mastermod/survey/R$id;->btnStopService:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    new-instance v3, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mastermod/survey/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    sget v2, Lcom/mastermod/survey/R$id;->btnAccount:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    new-instance v3, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mastermod/survey/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-boolean v2, p0, Lcom/mastermod/survey/MainActivity;->keepActivityVisibleForAutomaticLoginReturn:Z

    .line 72
    invoke-static {v1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez p1, :cond_1

    if-nez v2, :cond_0

    if-nez v1, :cond_1

    .line 74
    :cond_0
    new-instance p1, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mastermod/survey/MainActivity;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    invoke-static {p0}, Lcom/mastermod/survey/SettingsLauncher;->attach(Landroid/app/Activity;)V

    return-void
.end method
