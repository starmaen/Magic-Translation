.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/FloatingService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:[B


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$0:Lcom/mastermod/survey/FloatingService;

    iput-object p2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$3:[B

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$0:Lcom/mastermod/survey/FloatingService;

    iget-object v1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda15;->f$3:[B

    invoke-static {v0, v1, v2, p0}, Lcom/mastermod/survey/FloatingService;->onScreenCaptured$lambda$32$lambda$31(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;[B)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
