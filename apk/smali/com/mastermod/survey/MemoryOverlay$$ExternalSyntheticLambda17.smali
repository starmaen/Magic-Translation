.class public final synthetic Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/MemoryOverlay;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/MemoryOverlay;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda17;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    iput-object p2, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda17;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    iget-object p0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/mastermod/survey/MemoryOverlay;->refreshProfilesBar$lambda$17$lambda$16(Lcom/mastermod/survey/MemoryOverlay;Ljava/lang/String;Landroid/view/View;)Z

    move-result p0

    return p0
.end method
