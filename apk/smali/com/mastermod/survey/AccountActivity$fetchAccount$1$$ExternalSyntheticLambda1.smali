.class public final synthetic Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/AccountActivity;

.field public final synthetic f$1:Lokhttp3/Call;

.field public final synthetic f$2:Lokhttp3/Response;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;Lokhttp3/Response;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$0:Lcom/mastermod/survey/AccountActivity;

    iput-object p2, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$1:Lokhttp3/Call;

    iput-object p3, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$2:Lokhttp3/Response;

    iput-object p4, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$0:Lcom/mastermod/survey/AccountActivity;

    iget-object v1, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$1:Lokhttp3/Call;

    iget-object v2, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$2:Lokhttp3/Response;

    iget-object p0, p0, Lcom/mastermod/survey/AccountActivity$fetchAccount$1$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/mastermod/survey/AccountActivity$fetchAccount$1;->onResponse$lambda$2$lambda$1(Lcom/mastermod/survey/AccountActivity;Lokhttp3/Call;Lokhttp3/Response;Ljava/lang/String;)V

    return-void
.end method
