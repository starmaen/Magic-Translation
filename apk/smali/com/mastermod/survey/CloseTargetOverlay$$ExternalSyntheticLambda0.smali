.class public final synthetic Lcom/mastermod/survey/CloseTargetOverlay$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/CloseTargetOverlay;

.field public final synthetic f$1:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/CloseTargetOverlay;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/CloseTargetOverlay$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/CloseTargetOverlay;

    iput-object p2, p0, Lcom/mastermod/survey/CloseTargetOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/CloseTargetOverlay$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/CloseTargetOverlay;

    iget-object p0, p0, Lcom/mastermod/survey/CloseTargetOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/widget/FrameLayout;

    invoke-static {v0, p0}, Lcom/mastermod/survey/CloseTargetOverlay;->hide$lambda$4(Lcom/mastermod/survey/CloseTargetOverlay;Landroid/widget/FrameLayout;)V

    return-void
.end method
