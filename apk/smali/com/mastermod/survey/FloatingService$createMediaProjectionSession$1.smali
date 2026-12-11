.class public final Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1;
.super Landroid/media/projection/MediaProjection$Callback;
.source "FloatingService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/FloatingService;->createMediaProjectionSession(ILandroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/mastermod/survey/FloatingService$createMediaProjectionSession$1",
        "Landroid/media/projection/MediaProjection$Callback;",
        "onStop",
        "",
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

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1;->this$0:Lcom/mastermod/survey/FloatingService;

    .line 618
    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method

.method static final onStop$lambda$0(Lcom/mastermod/survey/FloatingService;)V
    .locals 2

    .line 621
    invoke-static {p0}, Lcom/mastermod/survey/FloatingService;->access$getVirtualDisplay$p(Lcom/mastermod/survey/FloatingService;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 622
    invoke-static {p0, v0}, Lcom/mastermod/survey/FloatingService;->access$setVirtualDisplay$p(Lcom/mastermod/survey/FloatingService;Landroid/hardware/display/VirtualDisplay;)V

    .line 623
    invoke-static {p0}, Lcom/mastermod/survey/FloatingService;->access$getImageReader$p(Lcom/mastermod/survey/FloatingService;)Landroid/media/ImageReader;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    .line 624
    :cond_1
    invoke-static {p0, v0}, Lcom/mastermod/survey/FloatingService;->access$setImageReader$p(Lcom/mastermod/survey/FloatingService;Landroid/media/ImageReader;)V

    .line 625
    invoke-static {p0, v0}, Lcom/mastermod/survey/FloatingService;->access$setMediaProjection$p(Lcom/mastermod/survey/FloatingService;Landroid/media/projection/MediaProjection;)V

    .line 626
    invoke-static {p0}, Lcom/mastermod/survey/FloatingService;->access$clearScreenSnapshot(Lcom/mastermod/survey/FloatingService;)V

    const/4 v0, 0x0

    .line 627
    invoke-static {p0, v0}, Lcom/mastermod/survey/FloatingService;->access$setScreenPermissionRequestInProgress$p(Lcom/mastermod/survey/FloatingService;Z)V

    .line 629
    invoke-static {p0}, Lcom/mastermod/survey/FloatingService;->access$getServiceDestroyed$p(Lcom/mastermod/survey/FloatingService;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lcom/mastermod/survey/FloatingService;->access$isCapturing$p(Lcom/mastermod/survey/FloatingService;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 630
    const-string/jumbo v0, "\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0634\u0627\u0634\u0629. \u0627\u0636\u063a\u0637 \u0627\u0644\u0643\u0631\u0629 \u0644\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629."

    invoke-static {p0, v0}, Lcom/mastermod/survey/FloatingService;->access$finishCaptureFailure(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 2

    .line 620
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1;->this$0:Lcom/mastermod/survey/FloatingService;

    invoke-static {v0}, Lcom/mastermod/survey/FloatingService;->access$getMain$p(Lcom/mastermod/survey/FloatingService;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1;->this$0:Lcom/mastermod/survey/FloatingService;

    new-instance v1, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1$$ExternalSyntheticLambda0;-><init>(Lcom/mastermod/survey/FloatingService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
