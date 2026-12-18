.class Lcom/mastermod/survey/ProviderStore$2;
.super Ljava/lang/Object;
.source "ProviderStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProviderStore;->test(Lcom/mastermod/survey/ProviderStore$Provider;Lcom/mastermod/survey/ProviderStore$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/mastermod/survey/ProviderStore$Callback;

.field final synthetic val$p:Lcom/mastermod/survey/ProviderStore$Provider;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProviderStore$Provider;Lcom/mastermod/survey/ProviderStore$Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iput-object p2, p0, Lcom/mastermod/survey/ProviderStore$2;->val$cb:Lcom/mastermod/survey/ProviderStore$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 273
    const-string v0, "parts"

    const-string v1, "text"

    :try_start_4
    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v2, v2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_1a

    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v2, v2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1a

    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v2, v2, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v2, v3

    .line 274
    :goto_1b
    const/4 v4, 0x0

    if-nez v2, :cond_39

    .line 275
    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-static {v2}, Lcom/mastermod/survey/ProviderStore;->fetchModelsSync(Lcom/mastermod/survey/ProviderStore$Provider;)Ljava/util/List;

    move-result-object v2

    .line 276
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_31

    .line 279
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_39

    .line 277
    :cond_31
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0646\u0645\u0627\u0630\u062c"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 282
    :cond_39
    :goto_39
    const-string v5, "gemini"

    iget-object v6, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v6, v6, Lcom/mastermod/survey/ProviderStore$Provider;->format:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_43
    .catchall {:try_start_4 .. :try_end_43} :catchall_17d

    const-string v6, "ok"

    const-string v7, "hi"

    const-string v8, "user"

    const-string v9, "role"

    const/16 v10, 0x8

    const-string v11, "content"

    if-eqz v5, :cond_e4

    .line 283
    :try_start_51
    iget-object v5, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v5, v5, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    invoke-static {v5}, Lcom/mastermod/survey/ProviderStore;->normalizeBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 284
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 285
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 286
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 287
    invoke-virtual {v14, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 288
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 289
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v9, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v8, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 290
    invoke-virtual {v14, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 291
    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 292
    const-string v7, "contents"

    invoke-virtual {v12, v7, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 293
    const-string v7, "generationConfig"

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "maxOutputTokens"

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v12, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 294
    iget-object v7, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v7, v7, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "/v1beta/models/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ":generateContent?key="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 296
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 294
    invoke-static {v2, v5, v3}, Lcom/mastermod/survey/ProviderStore;->httpPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 297
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "candidates"

    .line 298
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 299
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 300
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 301
    goto :goto_160

    .line 302
    :cond_e4
    iget-object v0, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    invoke-static {v0}, Lcom/mastermod/survey/ProviderStore;->normalizeBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 303
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 304
    const-string v3, "model"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    const-string v2, "max_tokens"

    invoke-virtual {v1, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 306
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 307
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v11, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 308
    const-string v3, "messages"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 309
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/chat/completions"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v2, v2, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bearer "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/mastermod/survey/ProviderStore;->httpPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 311
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "choices"

    .line 312
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "message"

    .line 313
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 315
    :goto_160
    if-eqz v0, :cond_16e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_169

    goto :goto_16e

    :cond_169
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_170

    :cond_16e
    :goto_16e
    const-string v0, "\u2705 \u0627\u062a\u0635\u0627\u0644 \u0646\u0627\u062c\u062d"

    .line 316
    :goto_170
    invoke-static {}, Lcom/mastermod/survey/ProviderStore;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mastermod/survey/ProviderStore$2$1;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/ProviderStore$2$1;-><init>(Lcom/mastermod/survey/ProviderStore$2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_17c
    .catchall {:try_start_51 .. :try_end_17c} :catchall_17d

    .line 330
    goto :goto_18e

    .line 322
    :catchall_17d
    move-exception v0

    .line 323
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 324
    invoke-static {}, Lcom/mastermod/survey/ProviderStore;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mastermod/survey/ProviderStore$2$2;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/ProviderStore$2$2;-><init>(Lcom/mastermod/survey/ProviderStore$2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 331
    :goto_18e
    return-void
.end method
