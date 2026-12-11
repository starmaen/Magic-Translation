.class public final synthetic Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/MemoryOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/MemoryOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda23;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda23;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    check-cast p1, Landroid/view/View;

    invoke-static {p0, p1}, Lcom/mastermod/survey/MemoryOverlay;->buildProfileSection$lambda$76$lambda$75$lambda$72(Lcom/mastermod/survey/MemoryOverlay;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
