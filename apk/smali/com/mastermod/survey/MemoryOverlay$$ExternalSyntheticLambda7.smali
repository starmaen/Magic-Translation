.class public final synthetic Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/mastermod/survey/MemoryOverlay;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Ljava/lang/String;Lcom/mastermod/survey/MemoryOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda7;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda7;->f$2:Lcom/mastermod/survey/MemoryOverlay;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda7;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/mastermod/survey/MemoryOverlay$$ExternalSyntheticLambda7;->f$2:Lcom/mastermod/survey/MemoryOverlay;

    invoke-static {v0, v1, p0}, Lcom/mastermod/survey/MemoryOverlay;->showRenameDialog$lambda$57$lambda$51(Landroid/widget/EditText;Ljava/lang/String;Lcom/mastermod/survey/MemoryOverlay;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
