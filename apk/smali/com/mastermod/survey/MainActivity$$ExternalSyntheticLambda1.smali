.class public final synthetic Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/mastermod/survey/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/mastermod/survey/MainActivity;

    invoke-static {p0, p1, p2}, Lcom/mastermod/survey/MainActivity;->beginPostLoginPermissionFlow$lambda$5(Lcom/mastermod/survey/MainActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method
