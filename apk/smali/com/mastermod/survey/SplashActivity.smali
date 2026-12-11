.class public final Lcom/mastermod/survey/SplashActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SplashActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0014J\u0008\u0010\u0008\u001a\u00020\u0005H\u0002\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/mastermod/survey/SplashActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "goToNextScreen",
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


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private final goToNextScreen()V
    .locals 3

    .line 45
    sget-object v0, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    invoke-virtual {v0}, Lcom/mastermod/survey/AuthManager;->isLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/mastermod/survey/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 48
    :cond_0
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/mastermod/survey/LoginGateActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    const v1, 0x10008000

    .line 50
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 51
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 55
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0}, Lcom/mastermod/survey/ActivityTransitionsKt;->applyLegacyMastermodTransitionIfNeeded(Landroid/app/Activity;)V

    return-void
.end method

.method static final onCreate$lambda$1(Lcom/mastermod/survey/SplashActivity;)Lkotlin/Unit;
    .locals 4

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/mastermod/survey/SplashActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/SplashActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mastermod/survey/SplashActivity;)V

    const-wide/16 v2, 0x898

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 39
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final onCreate$lambda$1$lambda$0(Lcom/mastermod/survey/SplashActivity;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/mastermod/survey/SplashActivity;->goToNextScreen()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 15
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 16
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lcom/mastermod/survey/ActivityTransitionsKt;->configureMastermodTransitions(Landroid/app/Activity;)V

    .line 17
    sget v0, Lcom/mastermod/survey/R$layout;->activity_splash:I

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/SplashActivity;->setContentView(I)V

    .line 19
    sget v0, Lcom/mastermod/survey/R$id;->splashLogo:I

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 20
    sget v1, Lcom/mastermod/survey/R$id;->splashTitle:I

    invoke-virtual {p0, v1}, Lcom/mastermod/survey/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 21
    sget v2, Lcom/mastermod/survey/R$id;->splashSubtitle:I

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x0

    .line 24
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 25
    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    sget v5, Lcom/mastermod/survey/R$anim;->splash_logo_zoom:I

    invoke-static {v4, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 28
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 29
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 30
    sget v0, Lcom/mastermod/survey/R$anim;->splash_text_fade:I

    invoke-static {v4, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 31
    sget v0, Lcom/mastermod/survey/R$anim;->splash_text_fade:I

    invoke-static {v4, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 34
    sget-object v0, Lcom/mastermod/survey/ForceUpdateManager;->INSTANCE:Lcom/mastermod/survey/ForceUpdateManager;

    new-instance v1, Lcom/mastermod/survey/SplashActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/SplashActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/SplashActivity;)V

    invoke-virtual {v0, p1, v1}, Lcom/mastermod/survey/ForceUpdateManager;->checkForUpdate(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
