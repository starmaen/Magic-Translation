.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/FloatingService;

.field public final synthetic f$1:Lcom/mastermod/survey/ChatOverlay;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;->f$0:Lcom/mastermod/survey/FloatingService;

    iput-object p2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;->f$1:Lcom/mastermod/survey/ChatOverlay;

    iput-object p3, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;->f$0:Lcom/mastermod/survey/FloatingService;

    iget-object v1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;->f$1:Lcom/mastermod/survey/ChatOverlay;

    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda14;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/mastermod/survey/FloatingService;->finishCaptureFailure$lambda$25(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
