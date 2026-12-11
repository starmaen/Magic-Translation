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

.method private static customCommand(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 264
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 265
    invoke-static {p1}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "[]"

    const/4 v2, 0x0

    if-eqz v0, :cond_ab

    .line 266
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 268
    :try_start_12
    new-instance v0, Lorg/json/JSONArray;

    iget-object v3, p0, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    if-nez v3, :cond_19

    goto :goto_1b

    :cond_19
    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    :goto_1b
    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 269
    move v1, v2

    :goto_1f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_2f

    .line 270
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2c
    .catchall {:try_start_12 .. :try_end_2c} :catchall_30

    .line 269
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    .line 273
    :cond_2f
    goto :goto_31

    .line 272
    :catchall_30
    move-exception v0

    .line 274
    :goto_31
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u0632\u0648\u062f \u00ab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u00bb \u2014 \u0627\u0643\u062a\u0628 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645:\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v3, "  \u2190 \u0646\u0634\u0637 \u2b50"

    if-eqz v1, :cond_72

    .line 276
    const-string p1, "(\u0644\u0645 \u062a\u064f\u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0628\u0639\u062f \u2014 \u0639\u062f\u0651\u0644 \u0627\u0644\u0645\u0632\u0648\u062f \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0644\u062c\u0644\u0628\u0647\u0627)\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    const-string p1, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u062d\u0627\u0644\u064a: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 280
    :cond_72
    nop

    :goto_73
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_a6

    .line 281
    add-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ") "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v4, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9f

    .line 283
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    :cond_9f
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 280
    move v2, v1

    goto :goto_73

    .line 287
    :cond_a6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 289
    :cond_ab
    invoke-static {p1}, Lcom/mastermod/survey/GeminiChat;->isSwitchCmd(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 290
    nop

    .line 291
    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 292
    const/4 v3, 0x1

    if-ltz v0, :cond_c5

    add-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_c7

    :cond_c5
    const-string p1, ""

    .line 293
    :goto_c7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 295
    :try_start_cc
    new-instance v4, Lorg/json/JSONArray;

    iget-object v5, p0, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    if-nez v5, :cond_d3

    goto :goto_d5

    :cond_d3
    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    :goto_d5
    invoke-direct {v4, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 296
    move v1, v2

    :goto_d9
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v1, v5, :cond_e9

    .line 297
    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_e6
    .catchall {:try_start_cc .. :try_end_e6} :catchall_ea

    .line 296
    add-int/lit8 v1, v1, 0x1

    goto :goto_d9

    .line 300
    :cond_e9
    goto :goto_eb

    .line 299
    :catchall_ea
    move-exception v1

    .line 301
    :goto_eb
    nop

    .line 303
    const/4 v1, -0x1

    :try_start_ed
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 304
    if-lt v4, v3, :cond_fb

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5
    :try_end_f7
    .catch Ljava/lang/NumberFormatException; {:try_start_ed .. :try_end_f7} :catch_fc

    if-gt v4, v5, :cond_fb

    .line 305
    sub-int/2addr v4, v3

    move v1, v4

    .line 308
    :cond_fb
    goto :goto_fd

    .line 307
    :catch_fc
    move-exception v3

    .line 309
    :goto_fd
    if-gez v1, :cond_116

    .line 310
    nop

    :goto_100
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_116

    .line 311
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_113

    .line 312
    move v1, v2

    .line 310
    :cond_113
    add-int/lit8 v2, v2, 0x1

    goto :goto_100

    .line 316
    :cond_116
    if-ltz v1, :cond_151

    .line 317
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    .line 318
    sget-object p1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    if-eqz p1, :cond_129

    .line 319
    sget-object p1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/mastermod/survey/ProviderStore;->save(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 321
    :cond_129
    iget-object p1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2705 \u062a\u0645 \u0627\u0644\u062a\u0628\u062f\u064a\u0644 \u0625\u0644\u0649 \u0627\u0644\u0646\u0645\u0648\u0630\u062c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n(\u0627\u0644\u0645\u0632\u0648\u062f: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 323
    :cond_151
    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u274c \u0631\u0642\u0645 \u063a\u064a\u0631 \u0635\u062d\u064a\u062d \u2014 \u0627\u0643\u062a\u0628 /\u0646\u0645\u0627\u0630\u062c \u0644\u0639\u0631\u0636 \u0642\u0627\u0626\u0645\u0629 \u00ab"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u00bb"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 325
    :cond_16d
    iget-object p1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0627\u0644\u0645\u0632\u0648\u062f \u0627\u0644\u0646\u0634\u0637: \u00ab"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u00bb \u2022 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n\u0627\u0644\u0623\u0648\u0627\u0645\u0631: /\u0646\u0645\u0627\u0630\u062c \u2014 \u0639\u0631\u0636 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u2022 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u2014 \u0627\u0644\u062a\u0628\u062f\u064a\u0644\n(\u0644\u0644\u062a\u063a\u064a\u064a\u0631 \u0625\u0644\u0649 Google Gemini \u0623\u0648 \u0645\u0632\u0648\u062f \u0622\u062e\u0631: \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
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

    .line 336
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v0, v0, p1

    .line 337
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

    .line 338
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 339
    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 340
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    invoke-virtual {v1, v2, v3}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 341
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 342
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 343
    new-instance v1, Lcom/mastermod/survey/GeminiCb;

    invoke-direct {v1, p2, p3, p0, p1}, Lcom/mastermod/survey/GeminiCb;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lorg/json/JSONObject;I)V

    invoke-interface {v0, v1}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_50
    .catchall {:try_start_0 .. :try_end_50} :catchall_51

    .line 344
    return-object v0

    .line 345
    :catchall_51
    move-exception p0

    .line 346
    const-string p0, "network"

    invoke-static {p3, p0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 347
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
    .registers 10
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

    .line 201
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    if-eqz v1, :cond_1c

    .line 202
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    invoke-static {v1}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object v1

    .line 203
    if-eqz v1, :cond_1c

    iget-boolean v2, v1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-nez v2, :cond_1c

    .line 204
    invoke-static {v1, p0}, Lcom/mastermod/survey/GeminiChat;->customCommand(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 205
    invoke-interface {p1, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    invoke-interface {p2, v1, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    .line 207
    return-void

    .line 211
    :cond_1c
    goto :goto_1e

    .line 210
    :catchall_1d
    move-exception v1

    .line 212
    :goto_1e
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "auto"

    if-eqz v1, :cond_81

    .line 213
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "\u0627\u0644\u0646\u0645\u0627\u0630\u062c \u2014 \u0627\u0643\u062a\u0628 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u0623\u0648 /\u062a\u0644\u0642\u0627\u0626\u064a:\n"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 214
    const-string v1, "0) \u062a\u0644\u0642\u0627\u0626\u064a \u2014 fallback chain"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "  \u2190 \u0646\u0634\u0637 \u2b50"

    if-eqz v1, :cond_3f

    .line 216
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    :cond_3f
    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 219
    const/4 v3, 0x0

    :goto_45
    sget-object v4, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_7b

    .line 220
    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    sget-boolean v5, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    if-nez v5, :cond_6b

    sget v5, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    if-ne v3, v5, :cond_6b

    .line 222
    const-string v3, "  \u2190 \u0627\u0644\u0628\u062f\u0627\u064a\u0629 \u2b50"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_76

    .line 223
    :cond_6b
    sget-boolean v5, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    if-eqz v5, :cond_76

    sget v5, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    if-ne v3, v5, :cond_76

    .line 224
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    :cond_76
    :goto_76
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 219
    move v3, v4

    goto :goto_45

    .line 228
    :cond_7b
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 229
    goto/16 :goto_fc

    :cond_81
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isAutoCmd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 230
    invoke-static {v2}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 231
    const-string p0, "\u2705 \u0648\u0636\u0639 \u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u0633\u064a\u062a\u0645 \u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0623\u0633\u0631\u0639 \u062a\u0644\u0642\u0627\u0626\u064a\u064b\u0627 \u0645\u0639 fallback."

    goto/16 :goto_fc

    .line 232
    :cond_8e
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isSwitchCmd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_fa

    .line 233
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 234
    const/16 v1, 0x20

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 235
    const/4 v2, 0x1

    if-ltz v1, :cond_ab

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_ad

    :cond_ab
    const-string p0, ""

    .line 236
    :goto_ad
    nop

    .line 238
    const/4 v1, -0x1

    :try_start_af
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 239
    if-lt v3, v2, :cond_bc

    sget-object v4, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v4, v4
    :try_end_b8
    .catch Ljava/lang/NumberFormatException; {:try_start_af .. :try_end_b8} :catch_bd

    if-gt v3, v4, :cond_bc

    .line 240
    sub-int/2addr v3, v2

    move v1, v3

    .line 243
    :cond_bc
    goto :goto_be

    .line 242
    :catch_bd
    move-exception v2

    .line 244
    :goto_be
    if-gez v1, :cond_c4

    .line 245
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 247
    :cond_c4
    if-ltz v1, :cond_f7

    .line 248
    sget-object p0, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object p0, p0, v1

    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 249
    add-int/lit8 p0, v1, 0x1

    sget-object v2, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v1, v2, v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2705 \u062a\u0645 \u0627\u0644\u062a\u0628\u062f\u064a\u0644 \u0625\u0644\u0649 \u0627\u0644\u0646\u0645\u0648\u0630\u062c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " : "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n(\u062a\u062b\u0628\u064a\u062a \u064a\u062f\u0648\u064a \u2014 \u0628\u062f\u0648\u0646 fallback)"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_f9

    .line 252
    :cond_f7
    const-string p0, "\u274c \u0631\u0642\u0645 \u063a\u064a\u0631 \u0635\u062d\u064a\u062d \u2014 \u0627\u0643\u062a\u0628 /\u0646\u0645\u0627\u0630\u062c \u0644\u0639\u0631\u0636 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 (\u0645\u062b\u0627\u0644: /\u0645\u0648\u062f\u064a\u0644 2 \u0623\u0648 /\u062a\u0644\u0642\u0627\u0626\u064a)"

    .line 254
    :goto_f9
    goto :goto_fc

    .line 255
    :cond_fa
    const-string p0, "\u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0645\u062a\u0627\u062d\u0629:\n/\u0646\u0645\u0627\u0630\u062c \u2014 \u0639\u0631\u0636 \u0627\u0644\u0646\u0645\u0627\u0630\u062c\n/\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u2014 \u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0646\u0645\u0648\u0630\u062c\n/\u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u062a\u0644\u0642\u0627\u0626\u064a"

    .line 257
    :goto_fc
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    invoke-interface {p2, p0, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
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

    .line 357
    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    const-string v12, "model"

    const-string v13, ""

    if-nez p2, :cond_10

    move-object v0, v13

    goto :goto_14

    :cond_10
    :try_start_10
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 358
    :goto_14
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_16c

    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v1
    :try_end_20
    .catchall {:try_start_10 .. :try_end_20} :catchall_171

    if-eqz v1, :cond_24

    goto/16 :goto_16c

    .line 365
    :cond_24
    :try_start_24
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    if-eqz v0, :cond_45

    .line 366
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object v1

    .line 367
    if-eqz v1, :cond_45

    iget-boolean v0, v1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-nez v0, :cond_45

    .line 368
    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v7}, Lcom/mastermod/survey/GeminiChat;->startCustom(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object v0
    :try_end_44
    .catchall {:try_start_24 .. :try_end_44} :catchall_46

    return-object v0

    .line 372
    :cond_45
    goto :goto_47

    .line 371
    :catchall_46
    move-exception v0

    .line 374
    :goto_47
    :try_start_47
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V
    :try_end_4c
    .catchall {:try_start_47 .. :try_end_4c} :catchall_171

    .line 377
    const-string v1, "user"

    const-string v2, "role"

    const-string v3, "parts"

    const-string v4, "text"

    if-eqz v8, :cond_b2

    .line 378
    :try_start_56
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    .line 379
    add-int/lit8 v6, v5, -0x18

    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 380
    nop

    :goto_62
    if-ge v6, v5, :cond_b2

    .line 381
    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 382
    instance-of v15, v7, Lkotlin/Pair;

    if-nez v15, :cond_6d

    .line 383
    goto :goto_af

    .line 385
    :cond_6d
    check-cast v7, Lkotlin/Pair;

    .line 386
    invoke-virtual {v7}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 387
    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 388
    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_90

    const-string v14, "assistant"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_8e

    goto :goto_90

    .line 389
    :cond_8e
    move-object v14, v1

    goto :goto_91

    :cond_90
    :goto_90
    move-object v14, v12

    .line 391
    :goto_91
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 392
    invoke-virtual {v15, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 393
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 394
    invoke-virtual {v7, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 396
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 397
    invoke-virtual {v15, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 398
    invoke-virtual {v15, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 399
    invoke-virtual {v0, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 380
    :goto_af
    add-int/lit8 v6, v6, 0x1

    goto :goto_62

    .line 404
    :cond_b2
    nop

    .line 405
    sget-object v5, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    if-eqz v5, :cond_c6

    if-eqz v9, :cond_c6

    array-length v5, v9

    if-lez v5, :cond_c6

    .line 406
    sget-object v5, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    invoke-static {v9, v5}, Lcom/mastermod/survey/GeminiChat;->cropJpeg([B[F)[B

    move-result-object v5

    .line 407
    const/4 v6, 0x0

    sput-object v6, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    move-object v9, v5

    .line 409
    :cond_c6
    nop

    .line 410
    sget-object v5, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    if-eqz v5, :cond_d1

    .line 411
    sget-object v5, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 412
    const/4 v6, 0x0

    sput-object v6, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    goto :goto_d3

    .line 410
    :cond_d1
    move-object/from16 v5, p2

    .line 414
    :goto_d3
    if-eqz v5, :cond_dd

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_df

    if-eqz v9, :cond_df

    .line 415
    :cond_dd
    const-string v5, "\u0627\u0642\u0631\u0623 \u0627\u0644\u0634\u0627\u0634\u0629 \u0648\u0623\u062c\u0628."

    .line 419
    :cond_df
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 420
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 421
    invoke-virtual {v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 422
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 424
    if-eqz v9, :cond_11a

    array-length v5, v9

    if-lez v5, :cond_11a

    .line 425
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 426
    const-string v7, "mime_type"

    const-string v8, "image/jpeg"

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 427
    const-string v7, "data"

    invoke-static {v9}, Lokio/ByteString;->of([B)Lokio/ByteString;

    move-result-object v8

    invoke-virtual {v8}, Lokio/ByteString;->base64()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 428
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 429
    const-string v8, "inline_data"

    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 430
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 433
    :cond_11a
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 434
    invoke-virtual {v5, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 435
    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 436
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 439
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 440
    if-nez p4, :cond_130

    goto :goto_132

    :cond_130
    move-object/from16 v13, p4

    :goto_132
    invoke-virtual {v1, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 441
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 442
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 443
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 444
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 447
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 448
    const-string v3, "systemInstruction"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 449
    const-string v1, "contents"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 450
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 451
    const-string v1, "maxOutputTokens"

    const/16 v3, 0x1000

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 452
    const-string v1, "generationConfig"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 454
    sget v0, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    invoke-static {v2, v0, v10, v11}, Lcom/mastermod/survey/GeminiChat;->dispatch(Lorg/json/JSONObject;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object v0

    return-object v0

    .line 359
    :cond_16c
    :goto_16c
    invoke-static {v0, v10, v11}, Lcom/mastermod/survey/GeminiChat;->handleCommand(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    :try_end_16f
    .catchall {:try_start_56 .. :try_end_16f} :catchall_171

    .line 360
    const/4 v1, 0x0

    return-object v1

    .line 455
    :catchall_171
    move-exception v0

    .line 456
    const-string v0, "network"

    invoke-static {v11, v0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 457
    const/4 v1, 0x0

    return-object v1
.end method

.method private static startCustom(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mastermod/survey/ProviderStore$Provider;",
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

    .line 468
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p6

    const-string v5, "image_url"

    const-string v6, "type"

    .line 469
    const/4 v7, 0x0

    :try_start_f
    sget-object v8, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    if-eqz v8, :cond_20

    if-eqz v2, :cond_20

    array-length v8, v2

    if-lez v8, :cond_20

    .line 470
    sget-object v8, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    invoke-static {v2, v8}, Lcom/mastermod/survey/GeminiChat;->cropJpeg([B[F)[B

    move-result-object v2

    .line 471
    sput-object v7, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 473
    :cond_20
    nop

    .line 474
    sget-object v8, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    if-eqz v8, :cond_2a

    .line 475
    sget-object v8, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 476
    sput-object v7, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    goto :goto_2c

    .line 474
    :cond_2a
    move-object/from16 v8, p2

    .line 478
    :goto_2c
    if-eqz v8, :cond_36

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_38

    if-eqz v2, :cond_38

    .line 479
    :cond_36
    const-string v8, "\u0627\u0642\u0631\u0623 \u0627\u0644\u0634\u0627\u0634\u0629 \u0648\u0623\u062c\u0628."

    .line 482
    :cond_38
    iget-object v9, v0, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    invoke-static {v9}, Lcom/mastermod/survey/ProviderStore;->normalizeBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 483
    iget-object v10, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;
    :try_end_40
    .catchall {:try_start_f .. :try_end_40} :catchall_333

    const-string v11, ""

    if-nez v10, :cond_46

    move-object v10, v11

    goto :goto_4c

    :cond_46
    :try_start_46
    iget-object v10, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 484
    :goto_4c
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_32c

    iget-object v12, v0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    if-eqz v12, :cond_32c

    iget-object v12, v0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_60

    goto/16 :goto_32c

    .line 489
    :cond_60
    const-string v12, "gemini"

    iget-object v13, v0, Lcom/mastermod/survey/ProviderStore$Provider;->format:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_68
    .catchall {:try_start_46 .. :try_end_68} :catchall_333

    .line 492
    nop

    .line 494
    const-string v14, "assistant"

    const-string v7, "model"

    const-string v13, "user"

    const-string v15, "text"

    move-object/from16 v16, v11

    const-string v11, "role"

    if-eqz v12, :cond_1a3

    .line 495
    :try_start_77
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V
    :try_end_7c
    .catchall {:try_start_77 .. :try_end_7c} :catchall_328

    .line 496
    const-string v6, "parts"

    if-eqz v1, :cond_e4

    .line 497
    :try_start_80
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    .line 498
    move/from16 v17, v12

    add-int/lit8 v12, v4, -0x18

    move-object/from16 v18, v10

    const/4 v10, 0x0

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 499
    nop

    :goto_90
    if-ge v12, v4, :cond_e8

    .line 500
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 501
    move/from16 v19, v4

    instance-of v4, v10, Lkotlin/Pair;

    if-nez v4, :cond_9d

    .line 502
    goto :goto_dd

    .line 504
    :cond_9d
    check-cast v10, Lkotlin/Pair;

    .line 505
    invoke-virtual {v10}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 506
    invoke-virtual {v10}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 507
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 508
    invoke-virtual {v1, v15, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 509
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 510
    invoke-virtual {v10, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 511
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 512
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-nez v20, :cond_d3

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d1

    goto :goto_d3

    .line 513
    :cond_d1
    move-object v4, v13

    goto :goto_d4

    :cond_d3
    :goto_d3
    move-object v4, v7

    .line 512
    :goto_d4
    invoke-virtual {v1, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 514
    invoke-virtual {v1, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 515
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 499
    :goto_dd
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    move/from16 v4, v19

    goto :goto_90

    .line 496
    :cond_e4
    move-object/from16 v18, v10

    move/from16 v17, v12

    .line 518
    :cond_e8
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 519
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 520
    if-nez v8, :cond_f6

    move-object/from16 v8, v16

    :cond_f6
    invoke-virtual {v4, v15, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 521
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 522
    if-eqz v2, :cond_127

    array-length v4, v2

    if-lez v4, :cond_127

    .line 523
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 524
    const-string v7, "mime_type"

    const-string v8, "image/jpeg"

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 525
    const-string v7, "data"

    invoke-static {v2}, Lokio/ByteString;->of([B)Lokio/ByteString;

    move-result-object v2

    invoke-virtual {v2}, Lokio/ByteString;->base64()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 526
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 527
    const-string v7, "inline_data"

    invoke-virtual {v2, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 528
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 530
    :cond_127
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 531
    invoke-virtual {v2, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 532
    invoke-virtual {v2, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 533
    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 535
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 536
    if-eqz v3, :cond_15f

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_15f

    .line 537
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 538
    invoke-virtual {v2, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 539
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 540
    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 541
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 542
    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 543
    const-string v3, "systemInstruction"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 545
    :cond_15f
    const-string v2, "contents"

    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 546
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 547
    const-string v3, "maxOutputTokens"

    const/16 v4, 0x1000

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 548
    const-string v3, "generationConfig"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 549
    iget-object v2, v0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/v1beta/models/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v10, v18

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":streamGenerateContent?alt=sse&key="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 551
    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v21, v1

    move-object v1, v0

    move-object/from16 v0, v21

    goto/16 :goto_2d2

    .line 553
    :cond_1a3
    move/from16 v17, v12

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_1aa
    .catchall {:try_start_80 .. :try_end_1aa} :catchall_328

    .line 554
    const-string v4, "content"

    if-eqz v3, :cond_1c6

    :try_start_1ae
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_1c6

    .line 555
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "system"

    invoke-virtual {v12, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 557
    :cond_1c6
    move-object/from16 v0, p1

    if-eqz v0, :cond_221

    .line 558
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    .line 559
    add-int/lit8 v12, v3, -0x18

    move-object/from16 v18, v9

    const/4 v9, 0x0

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 560
    nop

    :goto_1d8
    if-ge v12, v3, :cond_223

    .line 561
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 562
    instance-of v0, v9, Lkotlin/Pair;

    if-nez v0, :cond_1e5

    .line 563
    move/from16 p4, v3

    goto :goto_219

    .line 565
    :cond_1e5
    check-cast v9, Lkotlin/Pair;

    .line 566
    invoke-virtual {v9}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 567
    invoke-virtual {v9}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 568
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_206

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_204

    goto :goto_206

    .line 569
    :cond_204
    move-object v0, v13

    goto :goto_207

    :cond_206
    :goto_206
    move-object v0, v14

    .line 570
    :goto_207
    move/from16 p4, v3

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 560
    :goto_219
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p1

    move/from16 v3, p4

    const/4 v9, 0x0

    goto :goto_1d8

    .line 557
    :cond_221
    move-object/from16 v18, v9

    .line 573
    :cond_223
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 574
    invoke-virtual {v0, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 575
    if-eqz v2, :cond_282

    array-length v3, v2

    if-lez v3, :cond_282

    .line 576
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 577
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v9, v6, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    .line 578
    if-nez v8, :cond_242

    move-object/from16 v8, v16

    :cond_242
    invoke-virtual {v9, v15, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    .line 577
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 579
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 580
    const-string v9, "url"

    .line 581
    invoke-static {v2}, Lokio/ByteString;->of([B)Lokio/ByteString;

    move-result-object v2

    invoke-virtual {v2}, Lokio/ByteString;->base64()Ljava/lang/String;

    move-result-object v2

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "data:image/jpeg;base64,"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 580
    invoke-virtual {v8, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 582
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 583
    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 584
    goto :goto_289

    .line 585
    :cond_282
    if-nez v8, :cond_286

    move-object/from16 v8, v16

    :cond_286
    invoke-virtual {v0, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 587
    :goto_289
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 589
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 590
    invoke-virtual {v0, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 591
    const-string v2, "stream"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 592
    const-string v2, "max_tokens"

    const/16 v4, 0x1000

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 593
    const-string v2, "messages"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 594
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v2, v18

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/chat/completions"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 595
    move-object/from16 v1, p0

    iget-object v4, v1, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bearer "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 598
    :goto_2d2
    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    .line 599
    invoke-virtual {v5, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    sget-object v5, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 600
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    invoke-virtual {v5, v0, v6}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v0

    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 601
    if-eqz v4, :cond_2f3

    .line 602
    const-string v2, "Authorization"

    invoke-virtual {v0, v2, v4}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 604
    :cond_2f3
    sget-object v2, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 605
    new-instance v2, Lcom/mastermod/survey/CustomCb;

    if-nez v17, :cond_303

    move v15, v3

    goto :goto_304

    :cond_303
    const/4 v15, 0x0

    :goto_304
    iget-object v1, v1, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2022 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_31d
    .catchall {:try_start_1ae .. :try_end_31d} :catchall_328

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    :try_start_321
    invoke-direct {v2, v3, v4, v15, v1}, Lcom/mastermod/survey/CustomCb;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;ZLjava/lang/String;)V

    invoke-interface {v0, v2}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    .line 607
    return-object v0

    .line 608
    :catchall_328
    move-exception v0

    move-object/from16 v4, p6

    goto :goto_334

    .line 485
    :cond_32c
    :goto_32c
    const-string v0, "nokey"

    invoke-static {v4, v0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V
    :try_end_331
    .catchall {:try_start_321 .. :try_end_331} :catchall_333

    .line 486
    const/4 v1, 0x0

    return-object v1

    .line 608
    :catchall_333
    move-exception v0

    .line 609
    :goto_334
    const-string v0, "network"

    invoke-static {v4, v0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 610
    const/4 v1, 0x0

    return-object v1
.end method
