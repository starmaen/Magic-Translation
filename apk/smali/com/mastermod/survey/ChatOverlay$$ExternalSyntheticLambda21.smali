.class public final synthetic Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/ChatOverlay;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda21;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iput-object p2, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda21;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/mastermod/survey/ChatOverlay;->addUserBubble$lambda$32(Lcom/mastermod/survey/ChatOverlay;Ljava/lang/String;)V

    return-void
.end method
