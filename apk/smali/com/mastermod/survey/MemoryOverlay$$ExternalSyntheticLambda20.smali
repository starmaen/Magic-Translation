.class public final synthetic Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/MemoryOverlay;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/MemoryOverlay;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda20;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    iput-object p2, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda20;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    iget-object p0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/mastermod/survey/MemoryOverlay;->showProfileOptions$lambda$25(Lcom/mastermod/survey/MemoryOverlay;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
