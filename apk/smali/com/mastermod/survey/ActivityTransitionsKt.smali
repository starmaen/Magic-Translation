.class public final Lcom/mastermod/survey/ActivityTransitionsKt;
.super Ljava/lang/Object;
.source "ActivityTransitions.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u000c\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u0014\u0010\u0003\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0004\u001a\u00020\u0005H\u0000\u001a\u000c\u0010\u0006\u001a\u00020\u0001*\u00020\u0002H\u0000\u00a8\u0006\u0007"
    }
    d2 = {
        "configureMastermodTransitions",
        "",
        "Landroid/app/Activity;",
        "startActivityWithMastermodTransition",
        "intent",
        "Landroid/content/Intent;",
        "applyLegacyMastermodTransitionIfNeeded",
        "app"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final applyLegacyMastermodTransitionIfNeeded(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_0

    .line 34
    sget v0, Lcom/mastermod/survey/R$anim;->fade_scale_in:I

    sget v1, Lcom/mastermod/survey/R$anim;->fade_scale_out:I

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_0
    return-void
.end method

.method public static final configureMastermodTransitions(Landroid/app/Activity;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    .line 12
    sget v0, Lcom/mastermod/survey/R$anim;->fade_scale_in:I

    .line 13
    sget v1, Lcom/mastermod/survey/R$anim;->fade_scale_out:I

    const/4 v2, 0x0

    .line 10
    invoke-virtual {p0, v2, v0, v1}, Landroid/app/Activity;->overrideActivityTransition(III)V

    .line 17
    sget v0, Lcom/mastermod/survey/R$anim;->fade_scale_in:I

    .line 18
    sget v1, Lcom/mastermod/survey/R$anim;->fade_scale_out:I

    const/4 v2, 0x1

    .line 15
    invoke-virtual {p0, v2, v0, v1}, Landroid/app/Activity;->overrideActivityTransition(III)V

    :cond_0
    return-void
.end method

.method public static final startActivityWithMastermodTransition(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 25
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-ge p1, v0, :cond_0

    .line 27
    sget p1, Lcom/mastermod/survey/R$anim;->fade_scale_in:I

    sget v0, Lcom/mastermod/survey/R$anim;->fade_scale_out:I

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_0
    return-void
.end method
