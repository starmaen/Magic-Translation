.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda11;->f$0:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda11;->f$0:Landroid/view/View;

    invoke-static {p0}, Lcom/mastermod/survey/FloatingService;->animateBallEntrance$lambda$12$lambda$11$lambda$10(Landroid/view/View;)V

    return-void
.end method
