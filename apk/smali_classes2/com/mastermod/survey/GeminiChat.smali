.class public final Lcom/mastermod/survey/GeminiChat;
.super Ljava/lang/Object;
.source "GeminiChat.java"


# static fields
.field private static final BASE_URL:Ljava/lang/String; = "https://generativelanguage.googleapis.com/v1beta/models/"

.field static final CLIENT:Lokhttp3/OkHttpClient;

.field public static final DEFAULT_API_KEY:Ljava/lang/String; = "__PUT_YOUR_GEMINI_KEY_HERE__"

.field static final JSON_TYPE:Lokhttp3/MediaType;

.field public static final MODELS:[Ljava/lang/String;

.field public static volatile activeModel:I

.field private static volatile appCtx:Landroid/content/Context;

.field public static volatile cropRect:[F

.field public static volatile fallbackOff:Z

.field private static volatile keyCache:Ljava/lang/String;

.field public static volatile overridePrompt:Ljava/lang/String;

.field public static volatile prefModel:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 31
    const-string v13, "gemini-flash-latest"

    const-string v14, "gemini-pro-latest"

    const-string v0, "gemini-3.5-flash-lite"

    const-string v1, "gemini-3.5-flash"

    const-string v2, "gemini-3.6-flash"

    const-string v3, "gemini-3.7-flash"

    const-string v4, "gemini-3.8-flash"

    const-string v5, "gemini-4-neon"

    const-string v6, "gemini-4-argon"

    const-string v7, "gemini-4-hydrogen"

    const-string v8, "gemini-4-carbon"

    const-string v9, "gemini-3.1-flash-lite"

    const-string v10, "gemini-3.1-flash-image"

    const-string v11, "gemini-3-pro-image"

    const-string v12, "gemini-flash-lite-latest"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    .line 49
    const/4 v0, 0x0

    sput v0, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    .line 51
    sput-boolean v0, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    .line 52
    const-string v0, "auto"

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 60
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 65
    nop

    .line 66
    const-string v0, "application/json; charset=utf-8"

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    .line 68
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 69
    const-wide/16 v2, 0x1e

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 70
    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 71
    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    .line 68
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    return-void
.end method

.method public static applyKey(Ljava/lang/String;)V
    .registers 3

    .line 95
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_9
    sput-object p0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 97
    :try_start_b
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "api_key"

    sget-object v1, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_1f

    .line 99
    goto :goto_20

    .line 98
    :catchall_1f
    move-exception p0

    .line 100
    :goto_20
    return-void
.end method

.method public static applyModel(Ljava/lang/String;)V
    .registers 3

    .line 103
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->applyModelInternal(Ljava/lang/String;)V

    .line 105
    :try_start_3
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "model"

    sget-object v1, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_17

    .line 107
    goto :goto_18

    .line 106
    :catchall_17
    move-exception p0

    .line 108
    :goto_18
    return-void
.end method

.method private static applyModelInternal(Ljava/lang/String;)V
    .registers 3

    .line 111
    const-string v0, "auto"

    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1f

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_1f

    .line 116
    :cond_11
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 117
    if-ltz v0, :cond_19

    .line 118
    sput v0, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    .line 120
    :cond_19
    sput-object p0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 121
    const/4 p0, 0x1

    sput-boolean p0, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    .line 122
    return-void

    .line 112
    :cond_1f
    :goto_1f
    sput-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 113
    const/4 p0, 0x0

    sput-boolean p0, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    .line 114
    return-void
.end method

.method static cropJpeg([B[F)[B
    .registers 10

    .line 142
    :try_start_0
    array-length v0, p0

    .line 143
    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 144
    if-nez v0, :cond_9

    .line 145
    return-object p0

    .line 147
    :cond_9
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 148
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 149
    aget v4, p1, v1

    int-to-float v5, v2

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 150
    const/4 v6, 0x1

    aget v6, p1, v6

    int-to-float v7, v3

    mul-float/2addr v6, v7

    float-to-int v6, v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 151
    sub-int/2addr v2, v4

    const/4 v6, 0x2

    aget v6, p1, v6

    mul-float/2addr v6, v5

    float-to-int v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 152
    sub-int/2addr v3, v1

    const/4 v5, 0x3

    aget p1, p1, v5

    mul-float/2addr p1, v7

    float-to-int p1, p1

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 153
    const/4 v3, 0x4

    if-le v2, v3, :cond_59

    if-gt p1, v3, :cond_3e

    goto :goto_59

    .line 157
    :cond_3e
    invoke-static {v0, v4, v1, v2, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 158
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 159
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x58

    invoke-virtual {p1, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 160
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 161
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 162
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 154
    :cond_59
    :goto_59
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_5c
    .catchall {:try_start_0 .. :try_end_5c} :catchall_5d

    .line 155
    return-object p0

    .line 163
    :catchall_5d
    move-exception p1

    .line 164
    return-object p0
.end method

.method public static currentKey()Ljava/lang/String;
    .registers 2

    .line 125
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 126
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    :cond_a
    const-string v0, "__PUT_YOUR_GEMINI_KEY_HERE__"

    :cond_c
    return-object v0
.end method

.method static dispatch(Lorg/json/JSONObject;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;)",
            "Lokhttp3/Call;"
        }
    .end annotation

    .line 254
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v0, v0, p1

    .line 255
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->currentKey()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://generativelanguage.googleapis.com/v1beta/models/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":generateContent?key="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 256
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 257
    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 258
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    invoke-virtual {v1, v2, v3}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 259
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 260
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 261
    new-instance v1, Lcom/mastermod/survey/GeminiCb;

    invoke-direct {v1, p2, p3, p0, p1}, Lcom/mastermod/survey/GeminiCb;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lorg/json/JSONObject;I)V

    invoke-interface {v0, v1}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_50
    .catchall {:try_start_0 .. :try_end_50} :catchall_51

    .line 262
    return-object v0

    .line 263
    :catchall_51
    move-exception p0

    .line 264
    const-string p0, "network"

    invoke-static {p3, p0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 265
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 172
    :try_start_0
    const-string v0, "com.mastermod.survey.ServerClient$Err"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 173
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 174
    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 176
    goto :goto_20

    .line 175
    :catchall_1f
    move-exception p0

    .line 177
    :goto_20
    return-void
.end method

.method private static handleCommand(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 199
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "auto"

    if-eqz v0, :cond_63

    .line 200
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u0627\u0644\u0646\u0645\u0627\u0630\u062c \u2014 \u0627\u0643\u062a\u0628 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u0623\u0648 /\u062a\u0644\u0642\u0627\u0626\u064a:\n"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 201
    const-string v0, "0) \u062a\u0644\u0642\u0627\u0626\u064a \u2014 fallback chain"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "  \u2190 \u0646\u0634\u0637 \u2b50"

    if-eqz v0, :cond_21

    .line 203
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    :cond_21
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    const/4 v2, 0x0

    :goto_27
    sget-object v3, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_5d

    .line 207
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ") "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    sget-boolean v4, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    if-nez v4, :cond_4d

    sget v4, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    if-ne v2, v4, :cond_4d

    .line 209
    const-string v2, "  \u2190 \u0627\u0644\u0628\u062f\u0627\u064a\u0629 \u2b50"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_58

    .line 210
    :cond_4d
    sget-boolean v4, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    if-eqz v4, :cond_58

    sget v4, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    if-ne v2, v4, :cond_58

    .line 211
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    :cond_58
    :goto_58
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    move v2, v3

    goto :goto_27

    .line 215
    :cond_5d
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 216
    goto/16 :goto_de

    :cond_63
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isAutoCmd(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 217
    invoke-static {v1}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 218
    const-string p0, "\u2705 \u0648\u0636\u0639 \u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u0633\u064a\u062a\u0645 \u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0623\u0633\u0631\u0639 \u062a\u0644\u0642\u0627\u0626\u064a\u064b\u0627 \u0645\u0639 fallback."

    goto/16 :goto_de

    .line 219
    :cond_70
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isSwitchCmd(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 220
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 221
    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 222
    const/4 v1, 0x1

    if-ltz v0, :cond_8d

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_8f

    :cond_8d
    const-string p0, ""

    .line 223
    :goto_8f
    nop

    .line 225
    const/4 v0, -0x1

    :try_start_91
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 226
    if-lt v2, v1, :cond_9e

    sget-object v3, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v3, v3
    :try_end_9a
    .catch Ljava/lang/NumberFormatException; {:try_start_91 .. :try_end_9a} :catch_9f

    if-gt v2, v3, :cond_9e

    .line 227
    sub-int/2addr v2, v1

    move v0, v2

    .line 230
    :cond_9e
    goto :goto_a0

    .line 229
    :catch_9f
    move-exception v1

    .line 231
    :goto_a0
    if-gez v0, :cond_a6

    .line 232
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 234
    :cond_a6
    if-ltz v0, :cond_d9

    .line 235
    sget-object p0, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object p0, p0, v0

    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 236
    add-int/lit8 p0, v0, 0x1

    sget-object v1, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v0, v1, v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2705 \u062a\u0645 \u0627\u0644\u062a\u0628\u062f\u064a\u0644 \u0625\u0644\u0649 \u0627\u0644\u0646\u0645\u0648\u0630\u062c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " : "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n(\u062a\u062b\u0628\u064a\u062a \u064a\u062f\u0648\u064a \u2014 \u0628\u062f\u0648\u0646 fallback)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_db

    .line 239
    :cond_d9
    const-string p0, "\u274c \u0631\u0642\u0645 \u063a\u064a\u0631 \u0635\u062d\u064a\u062d \u2014 \u0627\u0643\u062a\u0628 /\u0646\u0645\u0627\u0630\u062c \u0644\u0639\u0631\u0636 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 (\u0645\u062b\u0627\u0644: /\u0645\u0648\u062f\u064a\u0644 2 \u0623\u0648 /\u062a\u0644\u0642\u0627\u0626\u064a)"

    .line 241
    :goto_db
    goto :goto_de

    .line 242
    :cond_dc
    const-string p0, "\u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0645\u062a\u0627\u062d\u0629:\n/\u0646\u0645\u0627\u0630\u062c \u2014 \u0639\u0631\u0636 \u0627\u0644\u0646\u0645\u0627\u0630\u062c\n/\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u2014 \u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0646\u0645\u0648\u0630\u062c\n/\u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u062a\u0644\u0642\u0627\u0626\u064a"

    .line 244
    :goto_de
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    const/4 p1, 0x0

    invoke-interface {p2, p0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    return-void
.end method

.method public static indexOf(Ljava/lang/String;)I
    .registers 3

    .line 130
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    .line 131
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 132
    return v0

    .line 130
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 135
    :cond_14
    const/4 p0, -0x1

    return p0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 3

    .line 81
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    .line 82
    invoke-static {p0}, Lcom/mastermod/survey/LoginManager;->init(Landroid/content/Context;)V

    .line 83
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 84
    const-string v0, "api_key"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 85
    const-string v0, "model"

    const-string v1, "auto"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->applyModelInternal(Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 87
    goto :goto_24

    .line 86
    :catchall_23
    move-exception p0

    .line 88
    :goto_24
    return-void
.end method

.method private static isAutoCmd(Ljava/lang/String;)Z
    .registers 2

    .line 193
    const-string v0, "/auto"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "/\u062a\u0644\u0642\u0627\u0626\u064a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "/\u0627\u0644\u062a\u0644\u0642\u0627\u0626\u064a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method private static isListCmd(Ljava/lang/String;)Z
    .registers 2

    .line 182
    const-string v0, "/m"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    const-string v0, "/models"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4b

    const-string v0, "/model"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 183
    const-string v0, "/\u0646\u0645\u0627\u0630\u062c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    const-string v0, "/\u0627\u0644\u0645\u0648\u062f\u064a\u0644\u0627\u062a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    const-string v0, "/\u0627\u0644\u0645\u0648\u062f\u064a\u0644"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 184
    const-string v0, "/\u0627\u0644\u0646\u0645\u0627\u0630\u062c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    const-string v0, "\u0627\u0644\u0646\u0645\u0627\u0630\u062c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    const-string v0, "\u0627\u0644\u0645\u0648\u062f\u064a\u0644\u0627\u062a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_49

    goto :goto_4b

    :cond_49
    const/4 p0, 0x0

    goto :goto_4c

    :cond_4b
    :goto_4b
    const/4 p0, 0x1

    .line 182
    :goto_4c
    return p0
.end method

.method private static isSwitchCmd(Ljava/lang/String;)Z
    .registers 3

    .line 188
    const-string v0, "/\u0645\u0648\u062f\u064a\u0644"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 189
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/m "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_27

    :cond_25
    const/4 p0, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 p0, 0x1

    .line 188
    :goto_28
    return p0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 91
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    const-string v1, "magic_translation"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;)",
            "Lokhttp3/Call;"
        }
    .end annotation

    .line 275
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    const-string v4, "model"

    const-string v5, ""

    if-nez p2, :cond_10

    move-object v7, v5

    goto :goto_14

    :cond_10
    :try_start_10
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 276
    :goto_14
    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_14a

    invoke-static {v7}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_24

    goto/16 :goto_14a

    .line 281
    :cond_24
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_14f

    .line 284
    const-string v8, "user"

    const-string v9, "role"

    const-string v10, "parts"

    const-string v11, "text"

    if-eqz v0, :cond_8f

    .line 285
    :try_start_33
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    .line 286
    add-int/lit8 v13, v12, -0x18

    const/4 v14, 0x0

    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 287
    nop

    :goto_3f
    if-ge v13, v12, :cond_8f

    .line 288
    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 289
    instance-of v15, v14, Lkotlin/Pair;

    if-nez v15, :cond_4a

    .line 290
    goto :goto_8c

    .line 292
    :cond_4a
    check-cast v14, Lkotlin/Pair;

    .line 293
    invoke-virtual {v14}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 294
    invoke-virtual {v14}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 295
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_6d

    const-string v6, "assistant"

    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6b

    goto :goto_6d

    .line 296
    :cond_6b
    move-object v6, v8

    goto :goto_6e

    :cond_6d
    :goto_6d
    move-object v6, v4

    .line 298
    :goto_6e
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 299
    invoke-virtual {v15, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 300
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    .line 301
    invoke-virtual {v14, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 303
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 304
    invoke-virtual {v15, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    invoke-virtual {v15, v10, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    invoke-virtual {v7, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 287
    :goto_8c
    add-int/lit8 v13, v13, 0x1

    goto :goto_3f

    .line 311
    :cond_8f
    nop

    .line 312
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    if-eqz v0, :cond_a3

    if-eqz v1, :cond_a3

    array-length v0, v1

    if-lez v0, :cond_a3

    .line 313
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    invoke-static {v1, v0}, Lcom/mastermod/survey/GeminiChat;->cropJpeg([B[F)[B

    move-result-object v0

    .line 314
    const/4 v1, 0x0

    sput-object v1, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    goto :goto_a4

    .line 316
    :cond_a3
    move-object v0, v1

    :goto_a4
    nop

    .line 317
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    if-eqz v1, :cond_af

    .line 318
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 319
    const/4 v4, 0x0

    sput-object v4, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    goto :goto_b1

    .line 317
    :cond_af
    move-object/from16 v1, p2

    .line 321
    :goto_b1
    if-eqz v1, :cond_bb

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_bd

    if-eqz v0, :cond_bd

    .line 322
    :cond_bb
    const-string v1, "\u0627\u0642\u0631\u0623 \u0627\u0644\u0634\u0627\u0634\u0629 \u0648\u0623\u062c\u0628."

    .line 326
    :cond_bd
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 327
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 328
    invoke-virtual {v6, v11, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 329
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 331
    if-eqz v0, :cond_f8

    array-length v1, v0

    if-lez v1, :cond_f8

    .line 332
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 333
    const-string v6, "mime_type"

    const-string v12, "image/jpeg"

    invoke-virtual {v1, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 334
    const-string v6, "data"

    invoke-static {v0}, Lokio/ByteString;->of([B)Lokio/ByteString;

    move-result-object v0

    invoke-virtual {v0}, Lokio/ByteString;->base64()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 335
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 336
    const-string v6, "inline_data"

    invoke-virtual {v0, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 337
    invoke-virtual {v4, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 340
    :cond_f8
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 341
    invoke-virtual {v0, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 342
    invoke-virtual {v0, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 343
    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 346
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 347
    if-nez p4, :cond_10e

    goto :goto_110

    :cond_10e
    move-object/from16 v5, p4

    :goto_110
    invoke-virtual {v0, v11, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 348
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 349
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 350
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 351
    invoke-virtual {v0, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 354
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 355
    const-string v4, "systemInstruction"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 356
    const-string v0, "contents"

    invoke-virtual {v1, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 357
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 358
    const-string v4, "maxOutputTokens"

    const/16 v5, 0x1000

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 359
    const-string v4, "generationConfig"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 361
    sget v0, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    invoke-static {v1, v0, v2, v3}, Lcom/mastermod/survey/GeminiChat;->dispatch(Lorg/json/JSONObject;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object v0

    return-object v0

    .line 277
    :cond_14a
    :goto_14a
    invoke-static {v7, v2, v3}, Lcom/mastermod/survey/GeminiChat;->handleCommand(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    :try_end_14d
    .catchall {:try_start_33 .. :try_end_14d} :catchall_14f

    .line 278
    const/4 v1, 0x0

    return-object v1

    .line 362
    :catchall_14f
    move-exception v0

    .line 363
    const-string v0, "network"

    invoke-static {v3, v0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 364
    const/4 v1, 0x0

    return-object v1
.end method
