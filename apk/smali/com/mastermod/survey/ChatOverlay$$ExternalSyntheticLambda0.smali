.class public final synthetic Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/ChatOverlay;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/ChatOverlay;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iput-object p2, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    invoke-static {v0, p0, p1}, Lcom/mastermod/survey/ChatOverlay;->buildInputBar$lambda$99$lambda$90$lambda$89$lambda$88(Lcom/mastermod/survey/ChatOverlay;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
