.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/FloatingService;

.field public final synthetic f$1:Lcom/mastermod/survey/ServerClient$Err;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ServerClient$Err;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$0:Lcom/mastermod/survey/FloatingService;

    iput-object p2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$1:Lcom/mastermod/survey/ServerClient$Err;

    iput-object p3, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$0:Lcom/mastermod/survey/FloatingService;

    iget-object v1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$1:Lcom/mastermod/survey/ServerClient$Err;

    iget-object v2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$2:Ljava/lang/String;

    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda17;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/mastermod/survey/FloatingService;->sendToServer$lambda$37$lambda$36(Lcom/mastermod/survey/FloatingService;Lcom/mastermod/survey/ServerClient$Err;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
