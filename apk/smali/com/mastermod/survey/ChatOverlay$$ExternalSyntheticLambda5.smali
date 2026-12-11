.class public final synthetic Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/ChatOverlay;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/ChatOverlay;IIILkotlin/jvm/functions/Function0;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iput p2, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$1:I

    iput p3, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$2:I

    iput p4, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$3:I

    iput-object p5, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$4:Lkotlin/jvm/functions/Function0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iget v1, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$1:I

    iget v2, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$2:I

    iget v3, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$3:I

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda5;->f$4:Lkotlin/jvm/functions/Function0;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/mastermod/survey/ChatOverlay;->openChat$lambda$4(Lcom/mastermod/survey/ChatOverlay;IIILkotlin/jvm/functions/Function0;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
