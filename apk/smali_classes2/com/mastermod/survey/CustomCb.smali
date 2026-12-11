.class public final Lcom/mastermod/survey/CustomCb;
.super Ljava/lang/Object;
.source "CustomCb.java"

# interfaces
.implements Lokhttp3/Callback;


# instance fields
.field private final all:Ljava/lang/StringBuilder;

.field private finished:Z

.field private footerDone:Z

.field private final label:Ljava/lang/String;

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

.field private final openai:Z


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;ZLjava/lang/String;)V
    .registers 6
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
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/mastermod/survey/CustomCb;->all:Ljava/lang/StringBuilder;

    .line 36
    iput-object p1, p0, Lcom/mastermod/survey/CustomCb;->onChunk:Lkotlin/jvm/functions/Function1;

    .line 37
    iput-object p2, p0, Lcom/mastermod/survey/CustomCb;->onDone:Lkotlin/jvm/functions/Function2;

    .line 38
    iput-boolean p3, p0, Lcom/mastermod/survey/CustomCb;->openai:Z

    .line 39
    iput-object p4, p0, Lcom/mastermod/survey/CustomCb;->label:Ljava/lang/String;

    .line 40
    return-void
.end method

.method private complete()V
    .registers 4

    .line 56
    iget-boolean v0, p0, Lcom/mastermod/survey/CustomCb;->finished:Z

    if-eqz v0, :cond_5

    .line 57
    return-void

    .line 59
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mastermod/survey/CustomCb;->finished:Z

    .line 61
    :try_start_8
    iget-object v0, p0, Lcom/mastermod/survey/CustomCb;->onDone:Lkotlin/jvm/functions/Function2;

    iget-object v1, p0, Lcom/mastermod/survey/CustomCb;->all:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_15

    .line 63
    goto :goto_16

    .line 62
    :catchall_15
    move-exception v0

    .line 64
    :goto_16
    return-void
.end method

.method private emit(Ljava/lang/String;)V
    .registers 5

    .line 67
    if-eqz p1, :cond_3c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_3c

    .line 70
    :cond_9
    iget-boolean v0, p0, Lcom/mastermod/survey/CustomCb;->footerDone:Z

    if-nez v0, :cond_2f

    .line 71
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mastermod/survey/CustomCb;->footerDone:Z

    .line 72
    iget-object v0, p0, Lcom/mastermod/survey/CustomCb;->label:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n\u26a1 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 74
    :cond_2f
    iget-object v0, p0, Lcom/mastermod/survey/CustomCb;->all:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    :try_start_34
    iget-object v0, p0, Lcom/mastermod/survey/CustomCb;->onChunk:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_3a

    .line 78
    goto :goto_3b

    .line 77
    :catchall_3a
    move-exception p1

    .line 79
    :goto_3b
    return-void

    .line 68
    :cond_3c
    :goto_3c
    return-void
.end method

.method private fail(Ljava/lang/String;)V
    .registers 6

    .line 43
    iget-boolean v0, p0, Lcom/mastermod/survey/CustomCb;->finished:Z

    if-eqz v0, :cond_5

    .line 44
    return-void

    .line 46
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mastermod/survey/CustomCb;->finished:Z

    .line 48
    :try_start_8
    const-string v1, "com.mastermod.survey.ServerClient$Err"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 49
    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 50
    iget-object v0, p0, Lcom/mastermod/survey/CustomCb;->onDone:Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_28

    .line 52
    goto :goto_29

    .line 51
    :catchall_28
    move-exception p1

    .line 53
    :goto_29
    return-void
.end method

.method private handlePayload(Ljava/lang/String;)V
    .registers 6

    .line 132
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_92

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x7b

    if-eq v1, v2, :cond_11

    goto/16 :goto_92

    .line 135
    :cond_11
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 136
    const-string p1, "error"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_24

    .line 137
    const-string p1, "err"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    .line 138
    return-void

    .line 140
    :cond_24
    iget-boolean p1, p0, Lcom/mastermod/survey/CustomCb;->openai:Z
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_93

    const-string v2, ""

    const-string v3, "content"

    if-eqz p1, :cond_54

    .line 141
    :try_start_2c
    const-string p1, "choices"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 142
    if-eqz p1, :cond_53

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_53

    .line 143
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "delta"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 144
    if-eqz p1, :cond_53

    .line 145
    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_53

    .line 147
    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->emit(Ljava/lang/String;)V

    .line 151
    :cond_53
    goto :goto_91

    .line 152
    :cond_54
    const-string p1, "candidates"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 153
    if-eqz p1, :cond_91

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_91

    .line 154
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 155
    if-eqz p1, :cond_91

    .line 156
    const-string v1, "parts"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 157
    if-eqz p1, :cond_91

    .line 158
    nop

    :goto_75
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_91

    .line 159
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "text"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 160
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_8e

    .line 161
    invoke-direct {p0, v1}, Lcom/mastermod/survey/CustomCb;->emit(Ljava/lang/String;)V
    :try_end_8e
    .catchall {:try_start_2c .. :try_end_8e} :catchall_93

    .line 158
    :cond_8e
    add-int/lit8 v0, v0, 0x1

    goto :goto_75

    .line 169
    :cond_91
    :goto_91
    goto :goto_94

    .line 133
    :cond_92
    :goto_92
    return-void

    .line 168
    :catchall_93
    move-exception p1

    .line 170
    :goto_94
    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 3

    .line 83
    const-string p1, "network"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    .line 84
    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 5

    .line 89
    :try_start_0
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-nez p1, :cond_38

    .line 90
    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result p1

    .line 91
    const/16 p2, 0x191

    if-ne p1, p2, :cond_14

    .line 92
    const-string p1, "auth"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    goto :goto_37

    .line 93
    :cond_14
    const/16 p2, 0x192

    if-ne p1, p2, :cond_1e

    .line 94
    const-string p1, "payment"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    goto :goto_37

    .line 95
    :cond_1e
    const/16 p2, 0x193

    if-ne p1, p2, :cond_28

    .line 96
    const-string p1, "banned"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    goto :goto_37

    .line 97
    :cond_28
    const/16 p2, 0x1ad

    if-ne p1, p2, :cond_32

    .line 98
    const-string p1, "limit"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    goto :goto_37

    .line 100
    :cond_32
    const-string p1, "err"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    .line 102
    :goto_37
    return-void

    .line 104
    :cond_38
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    .line 105
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p2

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 107
    :goto_4c
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_7f

    .line 108
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 109
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5d

    .line 110
    goto :goto_4c

    .line 112
    :cond_5d
    const-string v0, "data:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_69

    .line 114
    invoke-direct {p0, p2}, Lcom/mastermod/survey/CustomCb;->handlePayload(Ljava/lang/String;)V

    .line 115
    goto :goto_4c

    .line 117
    :cond_69
    const/4 v0, 0x5

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 118
    const-string v0, "[DONE]"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 119
    goto :goto_7f

    .line 121
    :cond_7b
    invoke-direct {p0, p2}, Lcom/mastermod/survey/CustomCb;->handlePayload(Ljava/lang/String;)V

    .line 122
    goto :goto_4c

    .line 123
    :cond_7f
    :goto_7f
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 124
    invoke-direct {p0}, Lcom/mastermod/survey/CustomCb;->complete()V
    :try_end_85
    .catchall {:try_start_0 .. :try_end_85} :catchall_86

    .line 127
    goto :goto_8c

    .line 125
    :catchall_86
    move-exception p1

    .line 126
    const-string p1, "network"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/CustomCb;->fail(Ljava/lang/String;)V

    .line 128
    :goto_8c
    return-void
.end method
