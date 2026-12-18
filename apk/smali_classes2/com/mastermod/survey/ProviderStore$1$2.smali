.class Lcom/mastermod/survey/ProviderStore$1$2;
.super Ljava/lang/Object;
.source "ProviderStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProviderStore$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProviderStore$1;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProviderStore$1;Ljava/lang/Throwable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 200
    iput-object p1, p0, Lcom/mastermod/survey/ProviderStore$1$2;->this$0:Lcom/mastermod/survey/ProviderStore$1;

    iput-object p2, p0, Lcom/mastermod/survey/ProviderStore$1$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 203
    iget-object v0, p0, Lcom/mastermod/survey/ProviderStore$1$2;->this$0:Lcom/mastermod/survey/ProviderStore$1;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$1;->val$cb:Lcom/mastermod/survey/ProviderStore$Callback;

    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$1$2;->val$t:Ljava/lang/Throwable;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3, v1}, Lcom/mastermod/survey/ProviderStore$Callback;->onResult(ZLjava/lang/Object;Ljava/lang/String;)V

    .line 204
    return-void
.end method
