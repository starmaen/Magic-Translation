.class Lcom/mastermod/survey/CaptureService$3;
.super Ljava/lang/Object;
.source "CaptureService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/CaptureService;->captureNow()V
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

    .line 182
    iput-object p1, p0, Lcom/mastermod/survey/CaptureService$3;->this$0:Lcom/mastermod/survey/CaptureService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 185
    iget-object v0, p0, Lcom/mastermod/survey/CaptureService$3;->this$0:Lcom/mastermod/survey/CaptureService;

    invoke-static {v0}, Lcom/mastermod/survey/CaptureService;->-$$Nest$mdoCapture(Lcom/mastermod/survey/CaptureService;)V

    .line 186
    return-void
.end method
