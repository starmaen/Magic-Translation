.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/FloatingService;

.field public final synthetic f$1:Lcom/mastermod/survey/ChatOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda3;->f$0:Lcom/mastermod/survey/FloatingService;

    iput-object p2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda3;->f$1:Lcom/mastermod/survey/ChatOverlay;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda3;->f$0:Lcom/mastermod/survey/FloatingService;

    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda3;->f$1:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {v0, p0}, Lcom/mastermod/survey/FloatingService;->requestScreenCapturePermissionOnChatOpen$lambda$24(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V

    return-void
.end method
