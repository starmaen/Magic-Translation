.class public final Lcom/mastermod/survey/GeminiChat;
.super Ljava/lang/Object;
.source "GeminiChat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/GeminiChat$Chain;
    }
.end annotation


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

.field public static volatile lastProviderName:Ljava/lang/String;

.field public static volatile overridePrompt:Ljava/lang/String;

.field public static volatile prefModel:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smrunChain(Lcom/mastermod/survey/GeminiChat$Chain;)Lokhttp3/Call;
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->runChain(Lcom/mastermod/survey/GeminiChat$Chain;)Lokhttp3/Call;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 15

    .line 34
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

    .line 52
    const/4 v0, 0x0

    sput v0, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    .line 54
    sput-boolean v0, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    .line 55
    const-string v0, "auto"

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 62
    const-string v0, ""

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->lastProviderName:Ljava/lang/String;

    .line 65
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 70
    nop

    .line 71
    const-string v0, "application/json; charset=utf-8"

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    .line 73
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 74
    const-wide/16 v2, 0x1e

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 75
    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 76
    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    .line 73
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    return-void
.end method

.method public static applyKey(Ljava/lang/String;)V
    .registers 3

    .line 100
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_9
    sput-object p0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 102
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

    .line 104
    goto :goto_20

    .line 103
    :catchall_1f
    move-exception p0

    .line 105
    :goto_20
    return-void
.end method

.method public static applyModel(Ljava/lang/String;)V
    .registers 3

    .line 108
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->applyModelInternal(Ljava/lang/String;)V

    .line 110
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

    .line 112
    goto :goto_18

    .line 111
    :catchall_17
    move-exception p0

    .line 113
    :goto_18
    return-void
.end method

.method private static applyModelInternal(Ljava/lang/String;)V
    .registers 3

    .line 116
    const-string v0, "auto"

    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1f

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_1f

    .line 121
    :cond_11
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 122
    if-ltz v0, :cond_19

    .line 123
    sput v0, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    .line 125
    :cond_19
    sput-object p0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 126
    const/4 p0, 0x1

    sput-boolean p0, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    .line 127
    return-void

    .line 117
    :cond_1f
    :goto_1f
    sput-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    .line 118
    const/4 p0, 0x0

    sput-boolean p0, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    .line 119
    return-void
.end method

.method static buildChain(Landroid/content/Context;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mastermod/survey/ProviderStore$Provider;",
            ">;"
        }
    .end annotation

    .line 467
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 468
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object v1

    .line 469
    invoke-static {v1}, Lcom/mastermod/survey/GeminiChat;->usable(Lcom/mastermod/survey/ProviderStore$Provider;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 470
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 472
    :cond_12
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->isFailoverOn()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 473
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_20
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mastermod/survey/ProviderStore$Provider;

    .line 474
    if-eqz v1, :cond_39

    iget-object v3, v2, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    iget-object v4, v1, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 475
    goto :goto_20

    .line 477
    :cond_39
    invoke-static {v2}, Lcom/mastermod/survey/GeminiChat;->usable(Lcom/mastermod/survey/ProviderStore$Provider;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 478
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    :cond_42
    goto :goto_20

    .line 482
    :cond_43
    return-object v0
.end method

.method static cropJpeg([B[F)[B
    .registers 10

    .line 163
    :try_start_0
    array-length v0, p0

    .line 164
    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 165
    if-nez v0, :cond_9

    .line 166
    return-object p0

    .line 168
    :cond_9
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 169
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 170
    aget v4, p1, v1

    int-to-float v5, v2

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 171
    const/4 v6, 0x1

    aget v6, p1, v6

    int-to-float v7, v3

    mul-float/2addr v6, v7

    float-to-int v6, v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 172
    sub-int/2addr v2, v4

    const/4 v6, 0x2

    aget v6, p1, v6

    mul-float/2addr v6, v5

    float-to-int v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 173
    sub-int/2addr v3, v1

    const/4 v5, 0x3

    aget p1, p1, v5

    mul-float/2addr p1, v7

    float-to-int p1, p1

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 174
    const/4 v3, 0x4

    if-le v2, v3, :cond_59

    if-gt p1, v3, :cond_3e

    goto :goto_59

    .line 178
    :cond_3e
    invoke-static {v0, v4, v1, v2, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 179
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 180
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x58

    invoke-virtual {p1, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 181
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 182
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 183
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 175
    :cond_59
    :goto_59
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_5c
    .catchall {:try_start_0 .. :try_end_5c} :catchall_5d

    .line 176
    return-object p0

    .line 184
    :catchall_5d
    move-exception p1

    .line 185
    return-object p0
.end method

.method public static currentKey()Ljava/lang/String;
    .registers 2

    .line 130
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 131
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

    .line 297
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 298
    invoke-static {p1}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_89

    .line 299
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->modelsOf(Lcom/mastermod/survey/ProviderStore$Provider;)Ljava/util/List;

    move-result-object p1

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u0632\u0648\u062f \u00ab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u00bb \u2014 \u0627\u0643\u062a\u0628 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 301
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-string v3, "  \u2190 \u0646\u0634\u0637 \u2b50"

    if-eqz v2, :cond_50

    .line 302
    const-string p1, "(\u0644\u0645 \u062a\u064f\u062c\u0644\u0628 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0628\u0639\u062f \u2014 \u0639\u062f\u0651\u0644 \u0627\u0644\u0645\u0632\u0648\u062f \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0644\u062c\u0644\u0628\u0647\u0627)\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    const-string p1, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u062d\u0627\u0644\u064a: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 306
    :cond_50
    nop

    :goto_51
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_84

    .line 307
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ") "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v4, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7d

    .line 309
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    :cond_7d
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 306
    move v1, v2

    goto :goto_51

    .line 313
    :cond_84
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 315
    :cond_89
    invoke-static {p1}, Lcom/mastermod/survey/GeminiChat;->isSwitchCmd(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12b

    .line 316
    nop

    .line 317
    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 318
    const/4 v2, 0x1

    if-ltz v0, :cond_a3

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_a5

    :cond_a3
    const-string p1, ""

    .line 319
    :goto_a5
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->modelsOf(Lcom/mastermod/survey/ProviderStore$Provider;)Ljava/util/List;

    move-result-object v0

    .line 320
    nop

    .line 322
    const/4 v3, -0x1

    :try_start_ab
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 323
    if-lt v4, v2, :cond_b9

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5
    :try_end_b5
    .catch Ljava/lang/NumberFormatException; {:try_start_ab .. :try_end_b5} :catch_ba

    if-gt v4, v5, :cond_b9

    .line 324
    sub-int/2addr v4, v2

    move v3, v4

    .line 327
    :cond_b9
    goto :goto_bb

    .line 326
    :catch_ba
    move-exception v2

    .line 328
    :goto_bb
    if-gez v3, :cond_d4

    .line 329
    nop

    :goto_be
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_d4

    .line 330
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d1

    .line 331
    move v3, v1

    .line 329
    :cond_d1
    add-int/lit8 v1, v1, 0x1

    goto :goto_be

    .line 335
    :cond_d4
    if-ltz v3, :cond_10f

    .line 336
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    .line 337
    sget-object p1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    if-eqz p1, :cond_e7

    .line 338
    sget-object p1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/mastermod/survey/ProviderStore;->save(Landroid/content/Context;Lcom/mastermod/survey/ProviderStore$Provider;)V

    .line 340
    :cond_e7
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

    .line 342
    :cond_10f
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

    .line 344
    :cond_12b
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

    .line 355
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v0, v0, p1

    .line 356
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

    .line 357
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 358
    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 359
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    invoke-virtual {v1, v2, v3}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 360
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 361
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 362
    new-instance v1, Lcom/mastermod/survey/GeminiCb;

    invoke-direct {v1, p2, p3, p0, p1}, Lcom/mastermod/survey/GeminiCb;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lorg/json/JSONObject;I)V

    invoke-interface {v0, v1}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_50
    .catchall {:try_start_0 .. :try_end_50} :catchall_51

    .line 363
    return-object v0

    .line 364
    :catchall_51
    move-exception p0

    .line 365
    const-string p0, "network"

    invoke-static {p3, p0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 366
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

    .line 193
    :try_start_0
    const-string v0, "com.mastermod.survey.ServerClient$Err"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 195
    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 197
    goto :goto_20

    .line 196
    :catchall_1f
    move-exception p0

    .line 198
    :goto_20
    return-void
.end method

.method private static geminiHistory(Ljava/util/List;)Lorg/json/JSONArray;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 373
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 374
    if-nez p0, :cond_8

    .line 375
    return-object v0

    .line 377
    :cond_8
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    .line 378
    add-int/lit8 v2, v1, -0x18

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_13
    if-ge v2, v1, :cond_6d

    .line 379
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 380
    instance-of v4, v3, Lkotlin/Pair;

    if-nez v4, :cond_1e

    .line 381
    goto :goto_6a

    .line 383
    :cond_1e
    check-cast v3, Lkotlin/Pair;

    .line 384
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 385
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 386
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "text"

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 387
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 388
    const-string v6, "model"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5b

    const-string v7, "assistant"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_59

    goto :goto_5b

    :cond_59
    const-string v6, "user"

    :cond_5b
    :goto_5b
    const-string v4, "role"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 389
    const-string v4, "parts"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 387
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 378
    :goto_6a
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 391
    :cond_6d
    return-object v0
.end method

.method private static geminiUserTurn(Lorg/json/JSONArray;Ljava/lang/String;[B)Lorg/json/JSONArray;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 396
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 397
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    if-nez p1, :cond_e

    const-string p1, ""

    :cond_e
    const-string v2, "text"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 398
    if-eqz p2, :cond_43

    array-length p1, p2

    if-lez p1, :cond_43

    .line 399
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 400
    const-string v1, "mime_type"

    const-string v2, "image/jpeg"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 401
    invoke-static {p2}, Lokio/ByteString;->of([B)Lokio/ByteString;

    move-result-object p2

    invoke-virtual {p2}, Lokio/ByteString;->base64()Ljava/lang/String;

    move-result-object p2

    const-string v1, "data"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 402
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "inline_data"

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 404
    :cond_43
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "role"

    const-string v1, "user"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "parts"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 405
    return-object p0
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

    .line 222
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    if-eqz v1, :cond_1c

    .line 223
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    invoke-static {v1}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object v1

    .line 224
    if-eqz v1, :cond_1c

    iget-boolean v2, v1, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-nez v2, :cond_1c

    .line 225
    invoke-static {v1, p0}, Lcom/mastermod/survey/GeminiChat;->customCommand(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 226
    invoke-interface {p1, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    invoke-interface {p2, v1, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    .line 228
    return-void

    .line 232
    :cond_1c
    goto :goto_1e

    .line 231
    :catchall_1d
    move-exception v1

    .line 233
    :goto_1e
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "auto"

    if-eqz v1, :cond_81

    .line 234
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "\u0627\u0644\u0646\u0645\u0627\u0630\u062c \u2014 \u0627\u0643\u062a\u0628 /\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u0623\u0648 /\u062a\u0644\u0642\u0627\u0626\u064a:\n"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 235
    const-string v1, "0) \u062a\u0644\u0642\u0627\u0626\u064a \u2014 fallback chain"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "  \u2190 \u0646\u0634\u0637 \u2b50"

    if-eqz v1, :cond_3f

    .line 237
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    :cond_3f
    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 240
    const/4 v3, 0x0

    :goto_45
    sget-object v4, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_7b

    .line 241
    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    sget-boolean v5, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    if-nez v5, :cond_6b

    sget v5, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    if-ne v3, v5, :cond_6b

    .line 243
    const-string v3, "  \u2190 \u0627\u0644\u0628\u062f\u0627\u064a\u0629 \u2b50"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_76

    .line 244
    :cond_6b
    sget-boolean v5, Lcom/mastermod/survey/GeminiChat;->fallbackOff:Z

    if-eqz v5, :cond_76

    sget v5, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    if-ne v3, v5, :cond_76

    .line 245
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    :cond_76
    :goto_76
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 240
    move v3, v4

    goto :goto_45

    .line 249
    :cond_7b
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 250
    goto/16 :goto_fc

    :cond_81
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isAutoCmd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 251
    invoke-static {v2}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 252
    const-string p0, "\u2705 \u0648\u0636\u0639 \u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u0633\u064a\u062a\u0645 \u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0623\u0633\u0631\u0639 \u062a\u0644\u0642\u0627\u0626\u064a\u064b\u0627 \u0645\u0639 fallback."

    goto/16 :goto_fc

    .line 253
    :cond_8e
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->isSwitchCmd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_fa

    .line 254
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 255
    const/16 v1, 0x20

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 256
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

    .line 257
    :goto_ad
    nop

    .line 259
    const/4 v1, -0x1

    :try_start_af
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 260
    if-lt v3, v2, :cond_bc

    sget-object v4, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v4, v4
    :try_end_b8
    .catch Ljava/lang/NumberFormatException; {:try_start_af .. :try_end_b8} :catch_bd

    if-gt v3, v4, :cond_bc

    .line 261
    sub-int/2addr v3, v2

    move v1, v3

    .line 264
    :cond_bc
    goto :goto_be

    .line 263
    :catch_bd
    move-exception v2

    .line 265
    :goto_be
    if-gez v1, :cond_c4

    .line 266
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 268
    :cond_c4
    if-ltz v1, :cond_f7

    .line 269
    sget-object p0, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object p0, p0, v1

    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->applyModel(Ljava/lang/String;)V

    .line 270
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

    .line 273
    :cond_f7
    const-string p0, "\u274c \u0631\u0642\u0645 \u063a\u064a\u0631 \u0635\u062d\u064a\u062d \u2014 \u0627\u0643\u062a\u0628 /\u0646\u0645\u0627\u0630\u062c \u0644\u0639\u0631\u0636 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 (\u0645\u062b\u0627\u0644: /\u0645\u0648\u062f\u064a\u0644 2 \u0623\u0648 /\u062a\u0644\u0642\u0627\u0626\u064a)"

    .line 275
    :goto_f9
    goto :goto_fc

    .line 276
    :cond_fa
    const-string p0, "\u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0645\u062a\u0627\u062d\u0629:\n/\u0646\u0645\u0627\u0630\u062c \u2014 \u0639\u0631\u0636 \u0627\u0644\u0646\u0645\u0627\u0630\u062c\n/\u0645\u0648\u062f\u064a\u0644 \u0631\u0642\u0645 \u2014 \u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0646\u0645\u0648\u0630\u062c\n/\u062a\u0644\u0642\u0627\u0626\u064a \u2014 \u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u062a\u0644\u0642\u0627\u0626\u064a"

    .line 278
    :goto_fc
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    invoke-interface {p2, p0, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    return-void
.end method

.method public static indexOf(Ljava/lang/String;)I
    .registers 3

    .line 135
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    .line 136
    sget-object v1, Lcom/mastermod/survey/GeminiChat;->MODELS:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 137
    return v0

    .line 135
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 140
    :cond_14
    const/4 p0, -0x1

    return p0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 3

    .line 86
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    .line 87
    invoke-static {p0}, Lcom/mastermod/survey/LoginManager;->init(Landroid/content/Context;)V

    .line 88
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 89
    const-string v0, "api_key"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->keyCache:Ljava/lang/String;

    .line 90
    const-string v0, "model"

    const-string v1, "auto"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->applyModelInternal(Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 92
    goto :goto_24

    .line 91
    :catchall_23
    move-exception p0

    .line 93
    :goto_24
    return-void
.end method

.method private static isAutoCmd(Ljava/lang/String;)Z
    .registers 2

    .line 214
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

.method public static isFailoverOn()Z
    .registers 3

    .line 146
    const/4 v0, 0x1

    :try_start_1
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "failover_on"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    return v0

    .line 147
    :catchall_c
    move-exception v1

    .line 148
    return v0
.end method

.method private static isListCmd(Ljava/lang/String;)Z
    .registers 2

    .line 203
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

    .line 204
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

    .line 205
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

    .line 203
    :goto_4c
    return p0
.end method

.method private static isSwitchCmd(Ljava/lang/String;)Z
    .registers 3

    .line 209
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

    .line 210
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

    .line 209
    :goto_28
    return p0
.end method

.method private static modelsOf(Lcom/mastermod/survey/ProviderStore$Provider;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mastermod/survey/ProviderStore$Provider;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 285
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 287
    :try_start_5
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    if-nez v2, :cond_e

    const-string p0, "[]"

    goto :goto_10

    :cond_e
    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->modelsJson:Ljava/lang/String;

    :goto_10
    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 288
    const/4 p0, 0x0

    :goto_14
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_24

    .line 289
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_25

    .line 288
    add-int/lit8 p0, p0, 0x1

    goto :goto_14

    .line 292
    :cond_24
    goto :goto_26

    .line 291
    :catchall_25
    move-exception p0

    .line 293
    :goto_26
    return-object v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 96
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    const-string v1, "magic_translation"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static runChain(Lcom/mastermod/survey/GeminiChat$Chain;)Lokhttp3/Call;
    .registers 10

    .line 511
    iget v0, p0, Lcom/mastermod/survey/GeminiChat$Chain;->idx:I

    .line 512
    iget-object v1, p0, Lcom/mastermod/survey/GeminiChat$Chain;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/mastermod/survey/ProviderStore$Provider;

    .line 513
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mastermod/survey/GeminiChat$Chain;->got:Z

    .line 514
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mastermod/survey/GeminiChat$Chain;->cur:Lokhttp3/Call;

    .line 516
    new-instance v7, Lcom/mastermod/survey/GeminiChat$1;

    invoke-direct {v7, p0}, Lcom/mastermod/survey/GeminiChat$1;-><init>(Lcom/mastermod/survey/GeminiChat$Chain;)V

    .line 523
    new-instance v8, Lcom/mastermod/survey/GeminiChat$2;

    invoke-direct {v8, p0, v0, v2}, Lcom/mastermod/survey/GeminiChat$2;-><init>(Lcom/mastermod/survey/GeminiChat$Chain;ILcom/mastermod/survey/ProviderStore$Provider;)V

    .line 544
    iget-boolean v1, v2, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v1, :cond_2c

    .line 545
    iget-object v3, p0, Lcom/mastermod/survey/GeminiChat$Chain;->history:Ljava/util/List;

    iget-object v4, p0, Lcom/mastermod/survey/GeminiChat$Chain;->prompt:Ljava/lang/String;

    iget-object v5, p0, Lcom/mastermod/survey/GeminiChat$Chain;->image:[B

    iget-object v6, p0, Lcom/mastermod/survey/GeminiChat$Chain;->system:Ljava/lang/String;

    invoke-static/range {v3 .. v8}, Lcom/mastermod/survey/GeminiChat;->startGemini(Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object v1

    goto :goto_38

    .line 546
    :cond_2c
    iget-object v3, p0, Lcom/mastermod/survey/GeminiChat$Chain;->history:Ljava/util/List;

    iget-object v4, p0, Lcom/mastermod/survey/GeminiChat$Chain;->prompt:Ljava/lang/String;

    iget-object v5, p0, Lcom/mastermod/survey/GeminiChat$Chain;->image:[B

    iget-object v6, p0, Lcom/mastermod/survey/GeminiChat$Chain;->system:Ljava/lang/String;

    invoke-static/range {v2 .. v8}, Lcom/mastermod/survey/GeminiChat;->startCustom(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object v1

    .line 547
    :goto_38
    iget v2, p0, Lcom/mastermod/survey/GeminiChat$Chain;->idx:I

    if-ne v2, v0, :cond_3e

    .line 548
    iput-object v1, p0, Lcom/mastermod/survey/GeminiChat$Chain;->cur:Lokhttp3/Call;

    .line 550
    :cond_3e
    if-eqz v1, :cond_41

    goto :goto_43

    :cond_41
    iget-object v1, p0, Lcom/mastermod/survey/GeminiChat$Chain;->cur:Lokhttp3/Call;

    :goto_43
    return-object v1
.end method

.method public static setFailover(Z)V
    .registers 3

    .line 154
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "failover_on"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 156
    goto :goto_13

    .line 155
    :catchall_12
    move-exception p0

    .line 157
    :goto_13
    return-void
.end method

.method public static start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    .registers 15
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

    .line 414
    const/4 p0, 0x0

    if-nez p2, :cond_6

    :try_start_3
    const-string v0, ""

    goto :goto_a

    :cond_6
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 415
    :goto_a
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_78

    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->isListCmd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto/16 :goto_78

    .line 421
    :cond_1a
    nop

    .line 422
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    if-eqz v0, :cond_2c

    if-eqz p3, :cond_2c

    array-length v0, p3

    if-lez v0, :cond_2c

    .line 423
    sget-object v0, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    invoke-static {p3, v0}, Lcom/mastermod/survey/GeminiChat;->cropJpeg([B[F)[B

    move-result-object p3

    move-object v4, p3

    goto :goto_2d

    .line 425
    :cond_2c
    move-object v4, p3

    :goto_2d
    sput-object p0, Lcom/mastermod/survey/GeminiChat;->cropRect:[F

    .line 426
    nop

    .line 427
    sget-object p3, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    if-eqz p3, :cond_38

    .line 428
    sget-object p2, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 429
    sput-object p0, Lcom/mastermod/survey/GeminiChat;->overridePrompt:Ljava/lang/String;

    .line 431
    :cond_38
    if-eqz p2, :cond_45

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_43

    if-eqz v4, :cond_43

    goto :goto_45

    .line 435
    :cond_43
    move-object v3, p2

    goto :goto_48

    .line 432
    :cond_45
    :goto_45
    const-string p2, "\u0627\u0642\u0631\u0623 \u0627\u0644\u0634\u0627\u0634\u0629 \u0648\u0623\u062c\u0628."

    move-object v3, p2

    .line 435
    :goto_48
    sget-object p2, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    if-nez p2, :cond_57

    .line 436
    move-object v0, p1

    move-object v1, v3

    move-object v2, v4

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    invoke-static/range {v0 .. v5}, Lcom/mastermod/survey/GeminiChat;->startGemini(Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object p0

    return-object p0

    .line 438
    :cond_57
    sget-object p2, Lcom/mastermod/survey/GeminiChat;->appCtx:Landroid/content/Context;

    invoke-static {p2}, Lcom/mastermod/survey/GeminiChat;->buildChain(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 439
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_69

    .line 440
    const-string p1, "nokey"

    invoke-static {p6, p1}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 441
    return-object p0

    .line 443
    :cond_69
    new-instance p2, Lcom/mastermod/survey/GeminiChat$Chain;

    move-object v0, p2

    move-object v2, p1

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/mastermod/survey/GeminiChat$Chain;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    invoke-static {p2}, Lcom/mastermod/survey/GeminiChat;->runChain(Lcom/mastermod/survey/GeminiChat$Chain;)Lokhttp3/Call;

    move-result-object p0

    return-object p0

    .line 416
    :cond_78
    :goto_78
    invoke-static {v0, p5, p6}, Lcom/mastermod/survey/GeminiChat;->handleCommand(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    :try_end_7b
    .catchall {:try_start_3 .. :try_end_7b} :catchall_7c

    .line 417
    return-object p0

    .line 444
    :catchall_7c
    move-exception p1

    .line 445
    const-string p1, "network"

    invoke-static {p6, p1}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 446
    return-object p0
.end method

.method private static startCustom(Lcom/mastermod/survey/ProviderStore$Provider;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    .registers 28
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

    .line 582
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p6

    const-string v6, "image_url"

    const-string v7, "type"

    :try_start_10
    iget-object v9, v0, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    invoke-static {v9}, Lcom/mastermod/survey/ProviderStore;->normalizeBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 583
    iget-object v10, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;
    :try_end_18
    .catchall {:try_start_10 .. :try_end_18} :catchall_265

    const-string v11, ""

    if-nez v10, :cond_1e

    move-object v10, v11

    goto :goto_24

    :cond_1e
    :try_start_1e
    iget-object v10, v0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 584
    :goto_24
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_25b

    iget-object v12, v0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    if-eqz v12, :cond_25b

    iget-object v12, v0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_39

    move-object v4, v5

    goto/16 :goto_25c

    .line 589
    :cond_39
    const-string v12, "gemini"

    iget-object v13, v0, Lcom/mastermod/survey/ProviderStore$Provider;->format:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 590
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V
    :try_end_46
    .catchall {:try_start_1e .. :try_end_46} :catchall_265

    .line 592
    nop

    .line 594
    const/16 v14, 0x1000

    const-string v8, "text"

    if-eqz v12, :cond_bf

    .line 595
    :try_start_4d
    invoke-static/range {p1 .. p1}, Lcom/mastermod/survey/GeminiChat;->geminiHistory(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1, v2, v3}, Lcom/mastermod/survey/GeminiChat;->geminiUserTurn(Lorg/json/JSONArray;Ljava/lang/String;[B)Lorg/json/JSONArray;

    move-result-object v1

    .line 596
    if-eqz v4, :cond_7f

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7f

    .line 597
    const-string v2, "systemInstruction"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "parts"

    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 598
    invoke-virtual {v11, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v7, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v4

    .line 597
    invoke-virtual {v3, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 600
    :cond_7f
    const-string v2, "contents"

    invoke-virtual {v13, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 601
    const-string v1, "generationConfig"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "maxOutputTokens"

    invoke-virtual {v2, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 602
    iget-object v1, v0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/v1beta/models/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":streamGenerateContent?alt=sse&key="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 604
    move-object v2, v0

    move-object v0, v1

    move/from16 v17, v12

    const/4 v1, 0x1

    const/4 v3, 0x0

    goto/16 :goto_205

    .line 606
    :cond_bf
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V
    :try_end_c4
    .catchall {:try_start_4d .. :try_end_c4} :catchall_265

    .line 607
    const-string v15, "role"

    move-object/from16 v16, v11

    const-string v11, "content"

    if-eqz v4, :cond_ec

    :try_start_cc
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v17

    if-lez v17, :cond_ec

    .line 608
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    move/from16 v17, v12

    const-string v12, "system"

    invoke-virtual {v5, v15, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v14, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_e6
    .catchall {:try_start_cc .. :try_end_e6} :catchall_e7

    goto :goto_ee

    .line 657
    :catchall_e7
    move-exception v0

    move-object/from16 v4, p6

    goto/16 :goto_267

    .line 607
    :cond_ec
    move/from16 v17, v12

    .line 610
    :goto_ee
    const-string v4, "model"

    const-string v5, "user"

    if-eqz v1, :cond_155

    .line 611
    :try_start_f4
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    .line 612
    add-int/lit8 v0, v12, -0x18

    move-object/from16 v18, v9

    const/4 v9, 0x0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_101
    if-ge v0, v12, :cond_152

    .line 613
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 614
    instance-of v1, v9, Lkotlin/Pair;

    if-nez v1, :cond_110

    .line 615
    move-object/from16 v20, v4

    move/from16 p4, v12

    goto :goto_148

    .line 617
    :cond_110
    check-cast v9, Lkotlin/Pair;

    .line 618
    invoke-virtual {v9}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 619
    move/from16 p4, v12

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 620
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19
    :try_end_125
    .catchall {:try_start_f4 .. :try_end_125} :catchall_e7

    move-object/from16 v20, v4

    const-string v4, "assistant"

    if-nez v19, :cond_134

    :try_start_12b
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_132

    goto :goto_134

    .line 621
    :cond_132
    move-object v4, v5

    goto :goto_135

    :cond_134
    :goto_134
    nop

    .line 620
    :goto_135
    invoke-virtual {v12, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 622
    invoke-virtual {v9}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 619
    invoke-virtual {v14, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 612
    :goto_148
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p1

    move/from16 v12, p4

    move-object/from16 v4, v20

    const/4 v9, 0x0

    goto :goto_101

    :cond_152
    move-object/from16 v20, v4

    goto :goto_159

    .line 610
    :cond_155
    move-object/from16 v20, v4

    move-object/from16 v18, v9

    .line 625
    :goto_159
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 626
    invoke-virtual {v0, v15, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 627
    if-eqz v3, :cond_1b8

    array-length v1, v3

    if-lez v1, :cond_1b8

    .line 628
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 629
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    .line 630
    if-nez v2, :cond_178

    move-object/from16 v2, v16

    :cond_178
    invoke-virtual {v4, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 629
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 631
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 632
    const-string v4, "url"

    invoke-static/range {p3 .. p3}, Lokio/ByteString;->of([B)Lokio/ByteString;

    move-result-object v3

    invoke-virtual {v3}, Lokio/ByteString;->base64()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "data:image/jpeg;base64,"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 633
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 634
    invoke-virtual {v0, v11, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 635
    goto :goto_1bf

    .line 636
    :cond_1b8
    if-nez v2, :cond_1bc

    move-object/from16 v2, v16

    :cond_1bc
    invoke-virtual {v0, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 638
    :goto_1bf
    invoke-virtual {v14, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 640
    move-object/from16 v0, v20

    invoke-virtual {v13, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 641
    const-string v0, "stream"

    const/4 v1, 0x1

    invoke-virtual {v13, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 642
    const-string v0, "max_tokens"

    const/16 v2, 0x1000

    invoke-virtual {v13, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 643
    const-string v0, "messages"

    invoke-virtual {v13, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 644
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v2, v18

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/chat/completions"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 645
    move-object/from16 v2, p0

    iget-object v3, v2, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bearer "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 648
    :goto_205
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 649
    invoke-virtual {v4, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v4, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 650
    invoke-virtual {v13}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/mastermod/survey/GeminiChat;->JSON_TYPE:Lokhttp3/MediaType;

    invoke-virtual {v4, v5, v6}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v4

    invoke-virtual {v0, v4}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 651
    if-eqz v3, :cond_226

    .line 652
    const-string v4, "Authorization"

    invoke-virtual {v0, v4, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 654
    :cond_226
    sget-object v3, Lcom/mastermod/survey/GeminiChat;->CLIENT:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v3, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 655
    new-instance v3, Lcom/mastermod/survey/CustomCb;

    if-nez v17, :cond_236

    move v15, v1

    goto :goto_237

    :cond_236
    const/4 v15, 0x0

    :goto_237
    iget-object v1, v2, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u2022 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_250
    .catchall {:try_start_12b .. :try_end_250} :catchall_e7

    move-object/from16 v2, p5

    move-object/from16 v4, p6

    :try_start_254
    invoke-direct {v3, v2, v4, v15, v1}, Lcom/mastermod/survey/CustomCb;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;ZLjava/lang/String;)V

    invoke-interface {v0, v3}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    .line 656
    return-object v0

    .line 584
    :cond_25b
    move-object v4, v5

    .line 585
    :goto_25c
    const-string v0, "nokey"

    invoke-static {v4, v0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V
    :try_end_261
    .catchall {:try_start_254 .. :try_end_261} :catchall_263

    .line 586
    const/4 v1, 0x0

    return-object v1

    .line 657
    :catchall_263
    move-exception v0

    goto :goto_267

    :catchall_265
    move-exception v0

    move-object v4, v5

    .line 658
    :goto_267
    const-string v0, "network"

    invoke-static {v4, v0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 659
    const/4 v1, 0x0

    return-object v1
.end method

.method private static startGemini(Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    .line 559
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->geminiHistory(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/mastermod/survey/GeminiChat;->geminiUserTurn(Lorg/json/JSONArray;Ljava/lang/String;[B)Lorg/json/JSONArray;

    move-result-object p0

    .line 561
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "parts"

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "text"

    .line 562
    if-nez p3, :cond_1f

    const-string p3, ""

    :cond_1f
    invoke-virtual {v1, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {v0, p3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p3

    .line 561
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 564
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 565
    const-string p3, "systemInstruction"

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 566
    const-string p1, "contents"

    invoke-virtual {p2, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 567
    const-string p0, "generationConfig"

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p3, "maxOutputTokens"

    const/16 v0, 0x1000

    invoke-virtual {p1, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 568
    sget p0, Lcom/mastermod/survey/GeminiChat;->activeModel:I

    invoke-static {p2, p0, p4, p5}, Lcom/mastermod/survey/GeminiChat;->dispatch(Lorg/json/JSONObject;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;

    move-result-object p0
    :try_end_52
    .catchall {:try_start_0 .. :try_end_52} :catchall_53

    return-object p0

    .line 569
    :catchall_53
    move-exception p0

    .line 570
    const-string p0, "network"

    invoke-static {p5, p0}, Lcom/mastermod/survey/GeminiChat;->fail(Lkotlin/jvm/functions/Function2;Ljava/lang/String;)V

    .line 571
    const/4 p0, 0x0

    return-object p0
.end method

.method private static usable(Lcom/mastermod/survey/ProviderStore$Provider;)Z
    .registers 4

    .line 453
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 454
    return v0

    .line 456
    :cond_4
    iget-boolean v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1f

    .line 457
    invoke-static {}, Lcom/mastermod/survey/GeminiChat;->currentKey()Ljava/lang/String;

    move-result-object p0

    .line 458
    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1e

    const-string v1, "__PUT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1e

    move v0, v2

    :cond_1e
    return v0

    .line 460
    :cond_1f
    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    if-eqz v1, :cond_4d

    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->apiKey:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4d

    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    if-eqz v1, :cond_4d

    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    .line 461
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4d

    iget-object v1, p0, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    if-eqz v1, :cond_4d

    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->baseUrl:Ljava/lang/String;

    .line 462
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_4d

    move v0, v2

    goto :goto_4e

    :cond_4d
    nop

    .line 460
    :goto_4e
    return v0
.end method
