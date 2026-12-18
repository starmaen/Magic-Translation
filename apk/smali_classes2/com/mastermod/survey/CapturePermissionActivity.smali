.class public final Lcom/mastermod/survey/CapturePermissionActivity;
.super Landroid/app/Activity;
.source "CapturePermissionActivity.java"


# static fields
.field private static final REQ:I = 0x1e1f


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 8

    .line 33
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 34
    const/16 v0, 0x1e1f

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-ne p1, v0, :cond_33

    const/4 p1, -0x1

    if-ne p2, p1, :cond_33

    if-eqz p3, :cond_33

    .line 36
    :try_start_e
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/mastermod/survey/CaptureService;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 37
    const-string v3, "com.mastermod.survey.CAPTURE_START"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    const-string v3, "code"

    invoke-virtual {v0, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 39
    const-string p2, "data"

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 40
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/CapturePermissionActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 41
    invoke-virtual {p0, p1, p3}, Lcom/mastermod/survey/CapturePermissionActivity;->setResult(ILandroid/content/Intent;)V
    :try_end_2a
    .catchall {:try_start_e .. :try_end_2a} :catchall_2b

    goto :goto_32

    .line 42
    :catchall_2b
    move-exception p1

    .line 43
    invoke-static {v2}, Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z

    .line 44
    invoke-virtual {p0, v1}, Lcom/mastermod/survey/CapturePermissionActivity;->setResult(I)V

    .line 45
    :goto_32
    goto :goto_3c

    .line 47
    :cond_33
    invoke-static {}, Lcom/mastermod/survey/CaptureService;->cancelPending()V

    .line 48
    invoke-static {v2}, Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z

    .line 49
    invoke-virtual {p0, v1}, Lcom/mastermod/survey/CapturePermissionActivity;->setResult(I)V

    .line 51
    :goto_3c
    invoke-virtual {p0}, Lcom/mastermod/survey/CapturePermissionActivity;->finish()V

    .line 52
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    :try_start_3
    const-string p1, "media_projection"

    .line 23
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/CapturePermissionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    .line 24
    invoke-virtual {p1}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x1e1f

    invoke-virtual {p0, p1, v0}, Lcom/mastermod/survey/CapturePermissionActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_15

    .line 28
    goto :goto_1d

    .line 25
    :catchall_15
    move-exception p1

    .line 26
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z

    .line 27
    invoke-virtual {p0}, Lcom/mastermod/survey/CapturePermissionActivity;->finish()V

    .line 29
    :goto_1d
    return-void
.end method
