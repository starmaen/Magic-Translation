.class Lcom/mastermod/survey/ProviderStore$1;
.super Ljava/lang/Object;
.source "ProviderStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProviderStore;->fetchModels(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;Lcom/mastermod/survey/ProviderStore$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$cb:Lcom/mastermod/survey/ProviderStore$Callback;

.field final synthetic val$p:Lcom/mastermod/survey/ProviderStore$Provider;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProviderStore$Provider;Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Callback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 186
    iput-object p1, p0, Lcom/mastermod/survey/ProviderStore$1;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iput-object p2, p0, Lcom/mastermod/survey/ProviderStore$1;->val$c:Landroid/content/Context;

    iput-object p3, p0, Lcom/mastermod/survey/ProviderStore$1;->val$cb:Lcom/mastermod/survey/ProviderStore$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 190
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/ProviderStore$1;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-static {v0}, Lcom/mastermod/survey/ProviderStore;->fetchModelsSync(Lcom/mastermod/survey/ProviderStore$Provider;)Ljava/util/List;

    move-result-object v0

    .line 191
    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$1;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    .line 192
    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$1;->val$c:Landroid/content/Context;

    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$1;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-static {v1, v2}, Lcom/mastermod/survey/ProviderStore;->save(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 193
    invoke-static {}, Lcom/mastermod/survey/ProviderStore;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mastermod/survey/ProviderStore$1$1;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/ProviderStore$1$1;-><init>(Lcom/mastermod/survey/ProviderStore$1;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    .line 206
    goto :goto_34

    .line 199
    :catchall_27
    move-exception v0

    .line 200
    invoke-static {}, Lcom/mastermod/survey/ProviderStore;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mastermod/survey/ProviderStore$1$2;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/ProviderStore$1$2;-><init>(Lcom/mastermod/survey/ProviderStore$1;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 207
    :goto_34
    return-void
.end method
