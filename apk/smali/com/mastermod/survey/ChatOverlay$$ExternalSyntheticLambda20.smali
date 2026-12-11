.class public final synthetic Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/mastermod/survey/ChatOverlay;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;->f$2:Lcom/mastermod/survey/ChatOverlay;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda20;->f$2:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {v0, v1, p0, p1}, Lcom/mastermod/survey/ChatOverlay;->buildResponseCard$lambda$53$lambda$52(Landroid/widget/TextView;Ljava/lang/String;Lcom/mastermod/survey/ChatOverlay;Landroid/view/View;)V

    return-void
.end method
