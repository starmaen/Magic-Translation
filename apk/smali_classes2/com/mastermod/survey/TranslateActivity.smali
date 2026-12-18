.class public final Lcom/mastermod/survey/TranslateActivity;
.super Landroid/app/Activity;
.source "TranslateActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/TranslateActivity$Done;
    }
.end annotation


# static fields
.field static final EXTRA_MODE:Ljava/lang/String; = "mode"

.field private static final LANGS:[[Ljava/lang/String;

.field private static final MAX_PDF_PAGES:I = 0x14

.field private static final REQ_PICK:I = 0x1131


# instance fields
.field private volatile busy:Z

.field private volatile curCode:Ljava/lang/String;

.field private volatile curTgt:Ljava/lang/String;

.field private input:Landroid/widget/EditText;

.field private lang:Landroid/widget/Spinner;

.field private mode:Ljava/lang/String;

.field private final out:Ljava/lang/StringBuilder;

.field private result:Landroid/widget/TextView;

.field private status:Landroid/widget/TextView;

.field private tts:Landroid/speech/tts/TextToSpeech;

.field private ttsReady:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetinput(Lcom/mastermod/survey/TranslateActivity;)Landroid/widget/EditText;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmode(Lcom/mastermod/survey/TranslateActivity;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetout(Lcom/mastermod/survey/TranslateActivity;)Ljava/lang/StringBuilder;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetresult(Lcom/mastermod/survey/TranslateActivity;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstatus(Lcom/mastermod/survey/TranslateActivity;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputttsReady(Lcom/mastermod/survey/TranslateActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mastermod/survey/TranslateActivity;->ttsReady:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->append(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclosePdf(Lcom/mastermod/survey/TranslateActivity;Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity;->closePdf(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishWork(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->finishWork(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpdfPage(Lcom/mastermod/survey/TranslateActivity;Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mastermod/survey/TranslateActivity;->pdfPage(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpick(Lcom/mastermod/survey/TranslateActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->pick()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatus(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mspeak(Lcom/mastermod/survey/TranslateActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->speak()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartText(Lcom/mastermod/survey/TranslateActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->startText()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtranslateChunks(Lcom/mastermod/survey/TranslateActivity;Ljava/util/List;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtranslateDoc(Lcom/mastermod/survey/TranslateActivity;Landroid/net/Uri;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->translateDoc(Landroid/net/Uri;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtranslateImage(Lcom/mastermod/survey/TranslateActivity;Landroid/net/Uri;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->translateImage(Landroid/net/Uri;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smerrMsg(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/TranslateActivity;->errMsg(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 12

    .line 56
    const-string v0, "Arabic"

    const-string v1, "ar"

    const-string v2, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "English"

    const-string v2, "en"

    filled-new-array {v1, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "Spanish"

    const-string v3, "es"

    const-string v4, "Espa\u00f1ol"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "French"

    const-string v4, "fr"

    const-string v5, "Fran\u00e7ais"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "German"

    const-string v5, "de"

    const-string v6, "Deutsch"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "Turkish"

    const-string v6, "tr"

    const-string v7, "T\u00fcrk\u00e7e"

    filled-new-array {v7, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "Chinese"

    const-string v7, "zh"

    const-string v8, "\u4e2d\u6587"

    filled-new-array {v8, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "Japanese"

    const-string v8, "ja"

    const-string v9, "\u65e5\u672c\u8a9e"

    filled-new-array {v9, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "Russian"

    const-string v9, "ru"

    const-string v10, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    filled-new-array {v10, v8, v9}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "Persian"

    const-string v10, "fa"

    const-string v11, "\u0641\u0627\u0631\u0633\u06cc"

    filled-new-array {v11, v9, v10}, [Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0xa

    new-array v10, v10, [[Ljava/lang/String;

    const/4 v11, 0x0

    aput-object v0, v10, v11

    const/4 v0, 0x1

    aput-object v1, v10, v0

    const/4 v0, 0x2

    aput-object v2, v10, v0

    const/4 v0, 0x3

    aput-object v3, v10, v0

    const/4 v0, 0x4

    aput-object v4, v10, v0

    const/4 v0, 0x5

    aput-object v5, v10, v0

    const/4 v0, 0x6

    aput-object v6, v10, v0

    const/4 v0, 0x7

    aput-object v7, v10, v0

    const/16 v0, 0x8

    aput-object v8, v10, v0

    const/16 v0, 0x9

    aput-object v9, v10, v0

    sput-object v10, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 49
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 68
    const-string v0, "text"

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    .line 76
    const-string v0, "Arabic"

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->curTgt:Ljava/lang/String;

    .line 77
    const-string v0, "ar"

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->curCode:Ljava/lang/String;

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .registers 3

    .line 321
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    new-instance p1, Lcom/mastermod/survey/TranslateActivity$9;

    invoke-direct {p1, p0}, Lcom/mastermod/survey/TranslateActivity$9;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 328
    return-void
.end method

.method private bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 86
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 87
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 88
    invoke-direct {p0, p2}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 89
    return-object v0
.end method

.method private btn(Ljava/lang/String;I)Landroid/widget/Button;
    .registers 4

    .line 93
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 95
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 96
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 97
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 98
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p2, p1}, Lcom/mastermod/survey/TranslateActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 99
    return-object v0
.end method

.method private callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V
    .registers 11

    .line 362
    :try_start_0
    const-string v0, "fast"

    const-string v4, ""

    new-instance v5, Lcom/mastermod/survey/TranslateActivity$11;

    invoke-direct {v5, p0}, Lcom/mastermod/survey/TranslateActivity$11;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    new-instance v6, Lcom/mastermod/survey/TranslateActivity$12;

    invoke-direct {v6, p0, p3}, Lcom/mastermod/survey/TranslateActivity$12;-><init>(Lcom/mastermod/survey/TranslateActivity;Lcom/mastermod/survey/TranslateActivity$Done;)V

    const/4 v1, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v6}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    .line 378
    goto :goto_1a

    .line 376
    :catchall_15
    move-exception p1

    .line 377
    const/4 p2, 0x0

    invoke-interface {p3, p2, p1}, Lcom/mastermod/survey/TranslateActivity$Done;->run(Ljava/lang/String;Ljava/lang/Object;)V

    .line 379
    :goto_1a
    return-void
.end method

.method private static chunk(Ljava/lang/String;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 430
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 431
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 432
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    if-ge v4, v2, :cond_64

    aget-object v5, p0, v4

    .line 433
    :goto_17
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xdac

    if-le v6, v7, :cond_3b

    .line 434
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_2f

    .line 435
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 436
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 438
    :cond_2f
    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 439
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_17

    .line 441
    :cond_3b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v6, v8

    add-int/lit8 v6, v6, 0x1

    if-le v6, v7, :cond_58

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_58

    .line 442
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 443
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 445
    :cond_58
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 432
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 447
    :cond_64
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_79

    .line 448
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 450
    :cond_79
    return-object v0
.end method

.method private clearOut()V
    .registers 3

    .line 331
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 332
    new-instance v0, Lcom/mastermod/survey/TranslateActivity$10;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/TranslateActivity$10;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 338
    return-void
.end method

.method private closePdf(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V
    .registers 3

    .line 665
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer;->close()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 667
    goto :goto_5

    .line 666
    :catchall_4
    move-exception p1

    .line 669
    :goto_5
    :try_start_5
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 671
    goto :goto_a

    .line 670
    :catchall_9
    move-exception p1

    .line 672
    :goto_a
    return-void
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 8

    .line 528
    :try_start_0
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_2f

    .line 529
    if-eqz p1, :cond_2e

    .line 531
    :try_start_f
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 532
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 533
    if-ltz v0, :cond_25

    .line 534
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_29

    .line 538
    :try_start_21
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 534
    return-object v0

    .line 538
    :cond_25
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 539
    goto :goto_2e

    .line 538
    :catchall_29
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 539
    throw v0
    :try_end_2e
    .catchall {:try_start_21 .. :try_end_2e} :catchall_2f

    .line 542
    :cond_2e
    :goto_2e
    goto :goto_30

    .line 541
    :catchall_2f
    move-exception p1

    .line 543
    :goto_30
    const-string p1, ""

    return-object p1
.end method

.method private dp(F)I
    .registers 4

    .line 81
    nop

    .line 82
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 81
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private static errMsg(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 341
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 342
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 343
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 345
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 346
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0632\u0648\u062f \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 348
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 349
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0632\u0648\u062f"

    return-object p0

    .line 351
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 352
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 354
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 355
    const-string p0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u0632\u0648\u062f \u0645\u0641\u0639\u0651\u0644 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    return-object p0

    .line 357
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    return-object p0
.end method

.method private finishWork(Ljava/lang/String;)V
    .registers 3

    .line 393
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 394
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 395
    return-void
.end method

.method private imagePrompt()Ljava/lang/String;
    .registers 4

    .line 382
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->curTgt:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0647\u0630\u0647 \u0635\u0648\u0631\u0629 \u062a\u062d\u062a\u0648\u064a \u0639\u0644\u0649 \u0646\u0635. \u062a\u0631\u062c\u0645 \u0643\u0644 \u0627\u0644\u0646\u0635 \u0627\u0644\u0638\u0627\u0647\u0631 \u0641\u064a\u0647\u0627 \u0625\u0644\u0649 \u0644\u063a\u0629 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") \u0645\u0639 \u0627\u0644\u062d\u0641\u0627\u0638 \u0639\u0644\u0649 \u062a\u0631\u062a\u064a\u0628 \u0627\u0644\u0641\u0642\u0631\u0627\u062a\u060c \u0648\u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d. \u0625\u0630\u0627 \u0644\u0645 \u064a\u0648\u062c\u062f \u0646\u0635 \u0641\u0627\u0643\u062a\u0628: \u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private loadScaledJpeg(Landroid/net/Uri;I)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 567
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 568
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 569
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 570
    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 571
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 572
    move v2, v1

    .line 573
    :goto_18
    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    div-int/2addr v4, v2

    mul-int/lit8 v5, p2, 0x2

    if-le v4, v5, :cond_28

    .line 574
    mul-int/lit8 v2, v2, 0x2

    goto :goto_18

    .line 576
    :cond_28
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 577
    iput v2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 578
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 579
    invoke-static {p1, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 580
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 581
    if-eqz v0, :cond_81

    .line 584
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 585
    if-le p1, p2, :cond_6d

    .line 586
    int-to-float p2, p2

    int-to-float p1, p1

    div-float/2addr p2, p1

    .line 587
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 588
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 587
    invoke-static {v0, p1, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 589
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 590
    move-object v0, p1

    .line 592
    :cond_6d
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 593
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x58

    invoke-virtual {v0, p2, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 594
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 595
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    .line 582
    :cond_81
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "decode"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private lockLanguage()V
    .registers 5

    .line 298
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 299
    const/4 v1, 0x0

    if-gez v0, :cond_a

    .line 300
    move v0, v1

    .line 302
    :cond_a
    sget-object v2, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    aget-object v2, v2, v0

    const/4 v3, 0x1

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/mastermod/survey/TranslateActivity;->curTgt:Ljava/lang/String;

    .line 303
    sget-object v2, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    aget-object v2, v2, v0

    const/4 v3, 0x2

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/mastermod/survey/TranslateActivity;->curCode:Ljava/lang/String;

    .line 304
    const-string v2, "magic_translation"

    invoke-virtual {p0, v2, v1}, Lcom/mastermod/survey/TranslateActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "target_lang"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 305
    return-void
.end method

.method private pdfPage(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V
    .registers 14

    .line 675
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_a4

    if-lt p3, p4, :cond_a

    goto/16 :goto_a4

    .line 680
    :cond_a
    add-int/lit8 v0, p3, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u23f3 \u0635\u0641\u062d\u0629 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0645\u0646 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 683
    :try_start_32
    invoke-virtual {p1, p3}, Landroid/graphics/pdf/PdfRenderer;->openPage(I)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v1

    .line 684
    nop

    .line 685
    invoke-virtual {v1}, Landroid/graphics/pdf/PdfRenderer$Page;->getHeight()I

    move-result v2

    const/16 v3, 0x578

    mul-int/2addr v2, v3

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfRenderer$Page;->getWidth()I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    div-int/2addr v2, v4

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 686
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 687
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 688
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v3, v5}, Landroid/graphics/pdf/PdfRenderer$Page;->render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;I)V

    .line 689
    invoke-virtual {v1}, Landroid/graphics/pdf/PdfRenderer$Page;->close()V

    .line 690
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 691
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x55

    invoke-virtual {v2, v3, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 692
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 693
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_70
    .catchall {:try_start_32 .. :try_end_70} :catchall_84

    .line 699
    nop

    .line 700
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->imagePrompt()Ljava/lang/String;

    move-result-object v1

    new-instance v8, Lcom/mastermod/survey/TranslateActivity$17;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/mastermod/survey/TranslateActivity$17;-><init>(Lcom/mastermod/survey/TranslateActivity;Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V

    invoke-direct {p0, v1, v0, v8}, Lcom/mastermod/survey/TranslateActivity;->callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V

    .line 713
    return-void

    .line 694
    :catchall_84
    move-exception p3

    .line 695
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\n\u274c \u062a\u0639\u0630\u0651\u0631 \u0639\u0631\u0636 \u0627\u0644\u0635\u0641\u062d\u0629 "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/mastermod/survey/TranslateActivity;->append(Ljava/lang/String;)V

    .line 696
    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity;->closePdf(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V

    .line 697
    const-string p1, "\u0641\u0634\u0644"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->finishWork(Ljava/lang/String;)V

    .line 698
    return-void

    .line 676
    :cond_a4
    :goto_a4
    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity;->closePdf(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V

    .line 677
    if-lt p3, p4, :cond_c3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u2705 \u062a\u0645\u062a \u062a\u0631\u062c\u0645\u0629 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u0635\u0641\u062d\u0629"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_c5

    :cond_c3
    const-string p1, "\u062a\u0648\u0642\u0641\u062a"

    :goto_c5
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->finishWork(Ljava/lang/String;)V

    .line 678
    return-void
.end method

.method private pick()V
    .registers 7

    .line 482
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 483
    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 484
    const-string v2, "image"

    iget-object v3, p0, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 485
    const-string v2, "image/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_38

    .line 487
    :cond_1d
    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 488
    const-string v2, "android.intent.extra.MIME_TYPES"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "application/pdf"

    aput-object v4, v3, v0

    const-string v4, "text/plain"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const-string v4, "application/vnd.openxmlformats-officedocument.wordprocessingml.document"

    const/4 v5, 0x2

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 492
    :goto_38
    const/16 v2, 0x1131

    invoke-virtual {p0, v1, v2}, Lcom/mastermod/survey/TranslateActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_3e

    .line 495
    goto :goto_48

    .line 493
    :catchall_3e
    move-exception v1

    .line 494
    const-string v1, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0645\u0646\u062a\u0642\u064a \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 496
    :goto_48
    return-void
.end method

.method private readDocx(Landroid/net/Uri;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 632
    const-string v0, "\n"

    new-instance v1, Ljava/util/zip/ZipInputStream;

    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 635
    :cond_f
    :try_start_f
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_8d

    const-string v2, ""

    if-eqz p1, :cond_88

    .line 636
    :try_start_17
    const-string v3, "word/document.xml"

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 637
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 638
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 640
    :goto_2c
    invoke-virtual {v1, v3}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_37

    .line 641
    const/4 v5, 0x0

    invoke-virtual {p1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2c

    .line 643
    :cond_37
    new-instance v3, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 644
    const-string p1, "</w:p>"

    invoke-virtual {v3, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "<w:br/>"

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "<w:tab/>"

    const-string v3, "\t"

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 645
    const-string v0, "<[^>]+>"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 646
    const-string v0, "&amp;"

    const-string v2, "&"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&lt;"

    const-string v2, "<"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&gt;"

    const-string v2, ">"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&quot;"

    const-string v2, "\""

    .line 647
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&apos;"

    const-string v2, "\'"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1
    :try_end_84
    .catchall {:try_start_17 .. :try_end_84} :catchall_8d

    .line 651
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 646
    return-object p1

    .line 651
    :cond_88
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 652
    nop

    .line 653
    return-object v2

    .line 651
    :catchall_8d
    move-exception p1

    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 652
    throw p1
.end method

.method private setStatus(Ljava/lang/String;)V
    .registers 3

    .line 312
    new-instance v0, Lcom/mastermod/survey/TranslateActivity$8;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/TranslateActivity$8;-><init>(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 318
    return-void
.end method

.method private speak()V
    .registers 6

    .line 399
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 400
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_32

    iget-boolean v1, p0, Lcom/mastermod/survey/TranslateActivity;->ttsReady:Z

    if-nez v1, :cond_12

    goto :goto_32

    .line 404
    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xf3c

    if-le v1, v3, :cond_1e

    .line 405
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 407
    :cond_1e
    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    iget-object v3, p0, Lcom/mastermod/survey/TranslateActivity;->curCode:Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 408
    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const-string v3, "magic"

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    .line 410
    goto :goto_3d

    .line 401
    :cond_32
    :goto_32
    const-string v0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635 \u0623\u0648 \u0645\u062d\u0631\u0643 \u0627\u0644\u0646\u0637\u0642 \u063a\u064a\u0631 \u062c\u0627\u0647\u0632"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3c

    .line 402
    return-void

    .line 409
    :catchall_3c
    move-exception v0

    .line 411
    :goto_3d
    return-void
.end method

.method private startText()V
    .registers 3

    .line 416
    iget-boolean v0, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    if-eqz v0, :cond_5

    .line 417
    return-void

    .line 419
    :cond_5
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 420
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1a

    .line 421
    return-void

    .line 423
    :cond_1a
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->lockLanguage()V

    .line 424
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->clearOut()V

    .line 425
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 426
    invoke-static {v0}, Lcom/mastermod/survey/TranslateActivity;->chunk(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V

    .line 427
    return-void
.end method

.method private textPrompt(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 388
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->curTgt:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u062a\u0627\u0644\u064a \u0625\u0644\u0649 \u0644\u063a\u0629 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") \u0641\u0642\u0637\u060c \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d \u0623\u0648 \u0645\u0644\u0627\u062d\u0638\u0627\u062a\u060c \u0648\u062d\u0627\u0641\u0638 \u0639\u0644\u0649 \u0627\u0644\u062a\u0646\u0633\u064a\u0642 \u0648\u0627\u0644\u0641\u0642\u0631\u0627\u062a:\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private translateChunks(Ljava/util/List;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 454
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 455
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 456
    return-void

    .line 458
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_47

    .line 459
    sget-object p1, Lcom/mastermod/survey/GeminiChat;->lastProviderName:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2e

    .line 460
    sget-object p1, Lcom/mastermod/survey/GeminiChat;->lastProviderName:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " \u2014 \u0639\u0628\u0631 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_30

    :cond_2e
    const-string p1, ""

    :goto_30
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u2705 \u062a\u0645\u062a \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 459
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->finishWork(Ljava/lang/String;)V

    .line 461
    return-void

    .line 463
    :cond_47
    add-int/lit8 v0, p2, 0x1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 464
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->textPrompt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/mastermod/survey/TranslateActivity$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity$13;-><init>(Lcom/mastermod/survey/TranslateActivity;Ljava/util/List;I)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/mastermod/survey/TranslateActivity;->callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V

    .line 476
    return-void
.end method

.method private translateDoc(Landroid/net/Uri;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 601
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 602
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 603
    const-string v2, ".pdf"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9a

    const-string v2, "pdf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_28

    goto/16 :goto_9a

    .line 605
    :cond_28
    const-string v2, ".docx"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_74

    const-string v0, "wordprocessingml"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_74

    .line 618
    :cond_3a
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 619
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 620
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 622
    :goto_4b
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_5e

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const v5, 0x30d40

    if-ge v4, v5, :cond_5e

    .line 623
    invoke-virtual {v0, v1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_4b

    .line 625
    :cond_5e
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 626
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 627
    invoke-static {p1}, Lcom/mastermod/survey/TranslateActivity;->chunk(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V

    goto :goto_9d

    .line 606
    :cond_74
    :goto_74
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->readDocx(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 607
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_92

    .line 610
    new-instance v0, Lcom/mastermod/survey/TranslateActivity$16;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/TranslateActivity$16;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 616
    invoke-static {p1}, Lcom/mastermod/survey/TranslateActivity;->chunk(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V

    .line 617
    goto :goto_9d

    .line 608
    :cond_92
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 604
    :cond_9a
    :goto_9a
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->translatePdf(Landroid/net/Uri;)V

    .line 629
    :goto_9d
    return-void
.end method

.method private translateImage(Landroid/net/Uri;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 549
    const/16 v0, 0x7d0

    invoke-direct {p0, p1, v0}, Lcom/mastermod/survey/TranslateActivity;->loadScaledJpeg(Landroid/net/Uri;I)[B

    move-result-object p1

    .line 550
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026"

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 551
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->imagePrompt()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/mastermod/survey/TranslateActivity$15;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/TranslateActivity$15;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, v0, p1, v1}, Lcom/mastermod/survey/TranslateActivity;->callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V

    .line 564
    return-void
.end method

.method private translatePdf(Landroid/net/Uri;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 657
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "r"

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    .line 658
    new-instance v0, Landroid/graphics/pdf/PdfRenderer;

    invoke-direct {v0, p1}, Landroid/graphics/pdf/PdfRenderer;-><init>(Landroid/os/ParcelFileDescriptor;)V

    .line 659
    invoke-virtual {v0}, Landroid/graphics/pdf/PdfRenderer;->getPageCount()I

    move-result v1

    const/16 v2, 0x14

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 660
    const/4 v2, 0x0

    invoke-direct {p0, v0, p1, v2, v1}, Lcom/mastermod/survey/TranslateActivity;->pdfPage(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V

    .line 661
    return-void
.end method

.method private ui(Ljava/lang/Runnable;)V
    .registers 2

    .line 308
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 309
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 500
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 501
    const/16 v0, 0x1131

    if-ne p1, v0, :cond_37

    const/4 p1, -0x1

    if-ne p2, p1, :cond_37

    if-eqz p3, :cond_37

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_37

    iget-boolean p1, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    if-eqz p1, :cond_17

    goto :goto_37

    .line 504
    :cond_17
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 505
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->lockLanguage()V

    .line 506
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->clearOut()V

    .line 507
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 508
    const-string p2, "\u23f3 \u062c\u0627\u0631\u064d \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u0644\u0641\u2026"

    invoke-direct {p0, p2}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 509
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/mastermod/survey/TranslateActivity$14;

    invoke-direct {p3, p0, p1}, Lcom/mastermod/survey/TranslateActivity$14;-><init>(Lcom/mastermod/survey/TranslateActivity;Landroid/net/Uri;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 523
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 524
    return-void

    .line 502
    :cond_37
    :goto_37
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 18

    .line 104
    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 106
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Lcom/mastermod/survey/TranslateActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->init(Landroid/content/Context;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_d

    .line 108
    goto :goto_e

    .line 107
    :catchall_d
    move-exception v0

    .line 109
    :goto_e
    invoke-virtual/range {p0 .. p0}, Lcom/mastermod/survey/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 110
    const-string v2, "text"

    if-nez v0, :cond_1d

    move-object v0, v2

    :cond_1d
    iput-object v0, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    .line 112
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    new-instance v3, Lcom/mastermod/survey/TranslateActivity$1;

    invoke-direct {v3, v1}, Lcom/mastermod/survey/TranslateActivity$1;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {v0, v1, v3}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, v1, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    .line 119
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    const v4, -0xf4ede0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 122
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v1, v4}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v4}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v8

    invoke-direct {v1, v4}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v5, v7, v8, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 123
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 125
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    iget-object v5, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    const-string v7, "image"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_66

    const-string v5, "\ud83d\uddbc\ufe0f \u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u0631\u0629"

    goto :goto_75

    .line 127
    :cond_66
    const-string v5, "doc"

    iget-object v8, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_73

    const-string v5, "\ud83d\udcc4 \u062a\u0631\u062c\u0645\u0629 \u0648\u062b\u064a\u0642\u0629"

    goto :goto_75

    :cond_73
    const-string v5, "\u270d\ufe0f \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0646\u0635\u064a\u0629"

    .line 126
    :goto_75
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    const v5, -0xdd3aa2

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 129
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 130
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 131
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 134
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 136
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 137
    const-string v8, "\u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0625\u0644\u0649:  "

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    const v8, -0x1d1710

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v6, Landroid/widget/Spinner;

    invoke-direct {v6, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v6, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    .line 141
    sget-object v6, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    array-length v6, v6

    new-array v6, v6, [Ljava/lang/String;

    .line 142
    move v9, v5

    :goto_b7
    sget-object v10, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    array-length v10, v10

    if-ge v9, v10, :cond_c7

    .line 143
    sget-object v10, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    aget-object v10, v10, v9

    aget-object v10, v10, v5

    aput-object v10, v6, v9

    .line 142
    add-int/lit8 v9, v9, 0x1

    goto :goto_b7

    .line 145
    :cond_c7
    iget-object v9, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    new-instance v10, Landroid/widget/ArrayAdapter;

    const v11, 0x1090009

    invoke-direct {v10, v1, v11, v6}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v9, v10}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 147
    iget-object v6, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    const-string v9, "magic_translation"

    invoke-virtual {v1, v9, v5}, Lcom/mastermod/survey/TranslateActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v10, "target_lang"

    invoke-interface {v9, v10, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/Spinner;->setSelection(I)V

    .line 148
    iget-object v6, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v1, v11}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v12

    iput v12, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v0, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const v6, -0xe95cb6

    const v12, -0xeee5d2

    const/high16 v13, 0x41000000    # 8.0f

    const v14, -0xccbeab

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v4, :cond_1b5

    .line 155
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    .line 156
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const-string v7, "\u0627\u0643\u062a\u0628 \u0623\u0648 \u0627\u0644\u0635\u0642 \u0627\u0644\u0646\u0635 \u0647\u0646\u0627\u2026"

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const v7, -0x9b8b75

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 158
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setTextColor(I)V

    .line 159
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const/4 v7, 0x5

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setMinLines(I)V

    .line 160
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const v7, 0x800033

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setGravity(I)V

    .line 161
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-direct {v1, v12, v3}, Lcom/mastermod/survey/TranslateActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 162
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-direct {v1, v3}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v11}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v8

    invoke-direct {v1, v3}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v12

    invoke-direct {v1, v11}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v3

    invoke-virtual {v4, v7, v8, v12, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 165
    invoke-direct {v1, v11}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 166
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 170
    const-string v4, "\ud83d\udccb \u0644\u0635\u0642"

    invoke-direct {v1, v4, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v4

    .line 171
    new-instance v7, Lcom/mastermod/survey/TranslateActivity$2;

    invoke-direct {v7, v1}, Lcom/mastermod/survey/TranslateActivity$2;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    const-string v7, "\ud83c\udf10 \u062a\u0631\u062c\u0645\u0629"

    invoke-direct {v1, v7, v6}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v6

    .line 185
    new-instance v7, Lcom/mastermod/survey/TranslateActivity$3;

    invoke-direct {v7, v1}, Lcom/mastermod/survey/TranslateActivity$3;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v4, v5, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 194
    invoke-direct {v1, v13}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 195
    invoke-virtual {v3, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 198
    invoke-direct {v1, v13}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 199
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    goto :goto_1dc

    .line 201
    :cond_1b5
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c0

    const-string v3, "\ud83d\udcc2 \u0627\u062e\u062a\u064a\u0627\u0631 \u0635\u0648\u0631\u0629"

    goto :goto_1c2

    :cond_1c0
    const-string v3, "\ud83d\udcc2 \u0627\u062e\u062a\u064a\u0627\u0631 \u0648\u062b\u064a\u0642\u0629 (PDF / DOCX / TXT)"

    :goto_1c2
    invoke-direct {v1, v3, v6}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v3

    .line 203
    new-instance v4, Lcom/mastermod/survey/TranslateActivity$4;

    invoke-direct {v4, v1}, Lcom/mastermod/survey/TranslateActivity$4;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 211
    invoke-direct {v1, v11}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 212
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    :goto_1dc
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    .line 216
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    const v4, -0x791054

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 217
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 218
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 220
    invoke-direct {v1, v13}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 221
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 224
    const v4, -0xeee5d2

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v1, v4, v6}, Lcom/mastermod/survey/TranslateActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 225
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    .line 226
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const v6, -0x1d1710

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 227
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 228
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 229
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 230
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const v6, 0x800003

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 231
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v11}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v8

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v6

    invoke-direct {v1, v11}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v11

    invoke-virtual {v4, v7, v8, v6, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 232
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 233
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 235
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 236
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 239
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 240
    const-string v4, "\ud83d\udccb \u0646\u0633\u062e"

    invoke-direct {v1, v4, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v4

    .line 241
    new-instance v6, Lcom/mastermod/survey/TranslateActivity$5;

    invoke-direct {v6, v1}, Lcom/mastermod/survey/TranslateActivity$5;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    const-string v6, "\ud83d\udd0a \u0646\u0637\u0642"

    invoke-direct {v1, v6, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v6

    .line 253
    new-instance v7, Lcom/mastermod/survey/TranslateActivity$6;

    invoke-direct {v7, v1}, Lcom/mastermod/survey/TranslateActivity$6;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    const-string v7, "\ud83d\udce4 \u0645\u0634\u0627\u0631\u0643\u0629"

    invoke-direct {v1, v7, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v7

    .line 260
    new-instance v8, Lcom/mastermod/survey/TranslateActivity$7;

    invoke-direct {v8, v1}, Lcom/mastermod/survey/TranslateActivity$7;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 274
    invoke-direct {v1, v13}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 275
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    invoke-virtual {v1, v0}, Lcom/mastermod/survey/TranslateActivity;->setContentView(Landroid/view/View;)V

    .line 279
    if-nez p1, :cond_2d1

    iget-object v0, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d1

    .line 280
    invoke-direct/range {p0 .. p0}, Lcom/mastermod/survey/TranslateActivity;->pick()V

    .line 282
    :cond_2d1
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 287
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_9

    .line 288
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 291
    :cond_9
    goto :goto_b

    .line 290
    :catchall_a
    move-exception v0

    .line 292
    :goto_b
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 293
    return-void
.end method
