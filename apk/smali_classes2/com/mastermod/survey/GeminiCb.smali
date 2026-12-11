.class public final Lcom/mastermod/survey/GeminiCb;
.super Ljava/lang/Object;
.source "GeminiCb.java"

# interfaces
.implements Lokhttp3/Callback;


# instance fields
.field private final body:Lorg/json/JSONObject;

.field private final modelIdx:I

.field private final onChunk:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onDone:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lorg/json/JSONObject;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;",
            "Lorg/json/JSONObject;",
            "I)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/mastermod/survey/GeminiCb;->onChunk:Lkotlin/jvm/functions/Function1;

    .line 30
    iput-object p2, p0, Lcom/mastermod/survey/GeminiCb;->onDone:Lkotlin/jvm/functions/Function2;

    .line 31
    iput-object p3, p0, Lcom/mastermod/survey/GeminiCb;->body:Lorg/json/JSONObject;

    .line 32
    iput p4, p0, Lcom/mastermod/survey/GeminiCb;->modelIdx:I

    .line 33
    return-void
.end method

.method private fail(Ljava/lang/String;)V
    .registers 6

    .line 37
    :try_start_0
    const-string v0, "com.mastermod.survey.ServerClient$Err"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 38
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 39
    iget-object v0, p0, Lcom/mastermod/survey/GeminiCb;->onDone:Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    .line 41
    goto :goto_22

    .line 40
    :catchall_21
    move-exception p1

    .line 42
    :goto_22
    return-void
.end method

.method private tryFallback()Z
    .registers 6

    .line 45
    sget-boolean v0, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 46
    return v1

    .line 48
    :cond_6
    iget v0, p0, Lcom/mastermod/survey/GeminiCb;->modelIdx:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 49
    sget-object v3, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_19

    .line 50
    iget-object v1, p0, Lcom/mastermod/survey/GeminiCb;->body:Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/mastermod/survey/GeminiCb;->onChunk:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Lcom/mastermod/survey/GeminiCb;->onDone:Lkotlin/jvm/functions/Function2;

    invoke-static {v1, v0, v3, v4}, Lcom/mastermod/survey/GeminiChat;->dispatch(Lorg/json/JSONObject;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    .line 51
    return v2

    .line 53
    :cond_19
    return v1
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 3

    .line 58
    const-string p1, "network"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    .line 59
    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 8

    .line 64
    const-string p1, "network"

    :try_start_2
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_bb

    .line 65
    const-string v1, ""

    if-eqz v0, :cond_f

    :try_start_a
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_f
    move-object v0, v1

    .line 67
    :goto_10
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result v2

    if-nez v2, :cond_5f

    .line 68
    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result p2

    .line 69
    const/16 v0, 0x194

    const/16 v1, 0x1f4

    const/16 v2, 0x1ad

    if-eq p2, v0, :cond_44

    if-eq p2, v2, :cond_44

    if-lt p2, v1, :cond_27

    goto :goto_44

    .line 80
    :cond_27
    const/16 v0, 0x191

    if-eq p2, v0, :cond_3e

    const/16 v0, 0x193

    if-ne p2, v0, :cond_30

    goto :goto_3e

    .line 82
    :cond_30
    const/16 v0, 0x192

    if-ne p2, v0, :cond_3a

    .line 83
    const-string p2, "payment"

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    goto :goto_5e

    .line 85
    :cond_3a
    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    goto :goto_5e

    .line 81
    :cond_3e
    :goto_3e
    const-string p2, "auth"

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    goto :goto_5e

    .line 70
    :cond_44
    :goto_44
    invoke-direct {p0}, Lcom/mastermod/survey/GeminiCb;->tryFallback()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 71
    return-void

    .line 73
    :cond_4b
    if-ne p2, v2, :cond_53

    .line 74
    const-string p2, "limit"

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    goto :goto_5e

    .line 75
    :cond_53
    if-lt p2, v1, :cond_5b

    .line 76
    const-string p2, "busy"

    invoke-direct {p0, p2}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    goto :goto_5e

    .line 78
    :cond_5b
    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    .line 87
    :goto_5e
    return-void

    .line 90
    :cond_5f
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 92
    const-string v2, "candidates"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 93
    if-eqz p2, :cond_a3

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_a3

    .line 94
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    .line 95
    const-string v3, "content"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 96
    if-eqz p2, :cond_a3

    .line 97
    const-string v3, "parts"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 98
    if-eqz p2, :cond_a3

    .line 99
    nop

    :goto_8d
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_a3

    .line 100
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "text"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    add-int/lit8 v2, v2, 0x1

    goto :goto_8d

    .line 106
    :cond_a3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 107
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_af

    .line 108
    const-string p2, "\u0644\u0645 \u0623\u0633\u062a\u0637\u0639 \u0642\u0631\u0627\u0621\u0629 \u0634\u064a\u0621."

    .line 110
    :cond_af
    iget-object v0, p0, Lcom/mastermod/survey/GeminiCb;->onChunk:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object v0, p0, Lcom/mastermod/survey/GeminiCb;->onDone:Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ba
    .catchall {:try_start_a .. :try_end_ba} :catchall_bb

    .line 114
    goto :goto_bf

    .line 112
    :catchall_bb
    move-exception p2

    .line 113
    invoke-direct {p0, p1}, Lcom/mastermod/survey/GeminiCb;->fail(Ljava/lang/String;)V

    .line 115
    :goto_bf
    return-void
.end method
