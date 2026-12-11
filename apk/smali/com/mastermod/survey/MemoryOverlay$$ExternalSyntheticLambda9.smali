.class public final synthetic Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Lcom/mastermod/survey/MemoryOverlay;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Lcom/mastermod/survey/MemoryOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda9;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda9;->f$1:Lcom/mastermod/survey/MemoryOverlay;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda9;->f$0:Landroid/view/View;

    iget-object p0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda9;->f$1:Lcom/mastermod/survey/MemoryOverlay;

    invoke-static {v0, p0}, Lcom/mastermod/survey/MemoryOverlay;->showKeyboard$lambda$60(Landroid/view/View;Lcom/mastermod/survey/MemoryOverlay;)V

    return-void
.end method
