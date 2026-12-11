.class public final synthetic Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/MainActivity;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/MainActivity$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/MainActivity;

    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-static {p0, p1}, Lcom/mastermod/survey/MainActivity;->overlayPermissionLauncher$lambda$0(Lcom/mastermod/survey/MainActivity;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method
