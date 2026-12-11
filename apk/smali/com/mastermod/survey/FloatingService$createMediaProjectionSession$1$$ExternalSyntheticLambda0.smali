.class public final synthetic Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/FloatingService;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/FloatingService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/FloatingService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/FloatingService;

    invoke-static {p0}, Lcom/mastermod/survey/FloatingService$createMediaProjectionSession$1;->onStop$lambda$0(Lcom/mastermod/survey/FloatingService;)V

    return-void
.end method
