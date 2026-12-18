.class Lcom/mastermod/survey/CaptureService$2;
.super Landroid/media/projection/MediaProjection$Callback;
.source "CaptureService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/CaptureService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/CaptureService;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/CaptureService;)V
    .registers 2

    .line 105
    iput-object p1, p0, Lcom/mastermod/survey/CaptureService$2;->this$0:Lcom/mastermod/survey/CaptureService;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/mastermod/survey/CaptureService$2;->this$0:Lcom/mastermod/survey/CaptureService;

    invoke-static {v0}, Lcom/mastermod/survey/CaptureService;->-$$Nest$mreleaseSession(Lcom/mastermod/survey/CaptureService;)V

    .line 109
    return-void
.end method
