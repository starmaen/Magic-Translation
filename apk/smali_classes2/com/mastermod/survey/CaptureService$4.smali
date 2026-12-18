.class Lcom/mastermod/survey/CaptureService$4;
.super Ljava/lang/Object;
.source "CaptureService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/CaptureService;->doCapture()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/CaptureService;

.field final synthetic val$result:[B


# direct methods
.method constructor <init>(Lcom/mastermod/survey/CaptureService;[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lcom/mastermod/survey/CaptureService$4;->this$0:Lcom/mastermod/survey/CaptureService;

    iput-object p2, p0, Lcom/mastermod/survey/CaptureService$4;->val$result:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 199
    iget-object v0, p0, Lcom/mastermod/survey/CaptureService$4;->val$result:[B

    invoke-static {v0}, Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z

    .line 200
    return-void
.end method
