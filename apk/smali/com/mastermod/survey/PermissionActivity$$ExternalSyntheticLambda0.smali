.class public final synthetic Lcom/mastermod/survey/PermissionActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/PermissionActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/PermissionActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/PermissionActivity$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/PermissionActivity;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/PermissionActivity$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/PermissionActivity;

    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-static {p0, p1}, Lcom/mastermod/survey/PermissionActivity;->screenCaptureLauncher$lambda$0(Lcom/mastermod/survey/PermissionActivity;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method
