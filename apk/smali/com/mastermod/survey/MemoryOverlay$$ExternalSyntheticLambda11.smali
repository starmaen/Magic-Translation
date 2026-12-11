.class public final synthetic Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/MemoryOverlay;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/MemoryOverlay;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda11;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    iput-object p2, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda11;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda11;->f$0:Lcom/mastermod/survey/MemoryOverlay;

    iget-object p0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda11;->f$1:Landroid/widget/EditText;

    invoke-static {v0, p0, p1}, Lcom/mastermod/survey/MemoryOverlay;->buildProfileSection$lambda$76$lambda$70$lambda$69(Lcom/mastermod/survey/MemoryOverlay;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method
