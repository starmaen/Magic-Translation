.class public final synthetic Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/ChatOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/ChatOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda11;->f$0:Lcom/mastermod/survey/ChatOverlay;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$$ExternalSyntheticLambda11;->f$0:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {p0, p1, p2, p3}, Lcom/mastermod/survey/ChatOverlay;->buildInputBar$lambda$99$lambda$98$lambda$93$lambda$92(Lcom/mastermod/survey/ChatOverlay;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
