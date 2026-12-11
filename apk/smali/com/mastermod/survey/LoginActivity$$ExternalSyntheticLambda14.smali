.class public final synthetic Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/LoginActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/LoginActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda14;->f$0:Lcom/mastermod/survey/LoginActivity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/mastermod/survey/LoginActivity$$ExternalSyntheticLambda14;->f$0:Lcom/mastermod/survey/LoginActivity;

    invoke-static {p0}, Lcom/mastermod/survey/LoginActivity;->authSessionPrefs_delegate$lambda$1(Lcom/mastermod/survey/LoginActivity;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
