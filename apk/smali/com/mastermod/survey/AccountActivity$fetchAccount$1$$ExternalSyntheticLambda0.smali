.class public final synthetic Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/AccountActivity;

.field public final synthetic f$1:Lokhttp3/Call;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/AccountActivity;

    iput-object p2, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda0;->f$1:Lokhttp3/Call;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda0;->f$0:Lcom/mastermod/survey/AccountActivity;

    iget-object p0, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda0;->f$1:Lokhttp3/Call;

    invoke-static {v0, p0}, Lcom/mastermod/survey/AccountActivity$fetchAccount$1;->onFailure$lambda$0(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;)V

    return-void
.end method
