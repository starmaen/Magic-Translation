.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/FloatingService;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/FloatingService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda25;->f$0:Lcom/mastermod/survey/FloatingService;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda25;->f$0:Lcom/mastermod/survey/FloatingService;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    invoke-static {p0, p1, p2, p3}, Lcom/mastermod/survey/FloatingService;->initOverlay$lambda$8$lambda$5(Lcom/mastermod/survey/FloatingService;Ljava/lang/String;Ljava/lang/String;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
