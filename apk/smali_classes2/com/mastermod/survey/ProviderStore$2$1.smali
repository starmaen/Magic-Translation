.class Lcom/mastermod/survey/ProviderStore$2$1;
.super Ljava/lang/Object;
.source "ProviderStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProviderStore$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProviderStore$2;

.field final synthetic val$r:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProviderStore$2;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 316
    iput-object p1, p0, Lcom/mastermod/survey/ProviderStore$2$1;->this$0:Lcom/mastermod/survey/ProviderStore$2;

    iput-object p2, p0, Lcom/mastermod/survey/ProviderStore$2$1;->val$r:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 319
    iget-object v0, p0, Lcom/mastermod/survey/ProviderStore$2$1;->this$0:Lcom/mastermod/survey/ProviderStore$2;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$2;->val$cb:Lcom/mastermod/survey/ProviderStore$Callback;

    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$2$1;->val$r:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v0, v3, v1, v2}, Lcom/mastermod/survey/ProviderStore$Callback;->onResult(ZLjava/lang/Object;Ljava/lang/String;)V

    .line 320
    return-void
.end method
