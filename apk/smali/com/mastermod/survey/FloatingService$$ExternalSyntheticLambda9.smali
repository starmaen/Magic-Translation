.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/FloatingService;

.field public final synthetic f$1:Lcom/mastermod/survey/ChatOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda9;->f$0:Lcom/mastermod/survey/FloatingService;

    iput-object p2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda9;->f$1:Lcom/mastermod/survey/ChatOverlay;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda9;->f$0:Lcom/mastermod/survey/FloatingService;

    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda9;->f$1:Lcom/mastermod/survey/ChatOverlay;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Landroid/content/Intent;

    invoke-static {v0, p0, p1, p2}, Lcom/mastermod/survey/FloatingService;->requestScreenCapturePermissionOnChatOpen$lambda$24$lambda$22(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ChatOverlay;ILandroid/content/Intent;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
