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

    .line 57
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

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 69
    const-string v0, "text"

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    .line 77
    const-string v0, "Arabic"

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->curTgt:Ljava/lang/String;

    .line 78
    const-string v0, "ar"

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->curCode:Ljava/lang/String;

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .registers 3

    .line 343
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    new-instance p1, Lcom/mastermod/survey/TranslateActivity$9;

    invoke-direct {p1, p0}, Lcom/mastermod/survey/TranslateActivity$9;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 350
    return-void
.end method

.method private bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 87
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 88
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 89
    invoke-direct {p0, p2}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 90
    return-object v0
.end method

.method private btn(Ljava/lang/String;I)Landroid/widget/Button;
    .registers 7

    .line 94
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 96
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 97
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 98
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 99
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, p2, v1}, Lcom/mastermod/survey/TranslateActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 100
    const/high16 p2, 0x40c00000    # 6.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p2}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p2, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 101
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 102
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 103
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 104
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 105
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 106
    return-object v0
.end method

.method private callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V
    .registers 11

    .line 384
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

    .line 400
    goto :goto_1a

    .line 398
    :catchall_15
    move-exception p1

    .line 399
    const/4 p2, 0x0

    invoke-interface {p3, p2, p1}, Lcom/mastermod/survey/TranslateActivity$Done;->run(Ljava/lang/String;Ljava/lang/Object;)V

    .line 401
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

    .line 452
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 453
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 454
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    if-ge v4, v2, :cond_64

    aget-object v5, p0, v4

    .line 455
    :goto_17
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xdac

    if-le v6, v7, :cond_3b

    .line 456
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_2f

    .line 457
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 458
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 460
    :cond_2f
    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 461
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_17

    .line 463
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

    .line 464
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 467
    :cond_58
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 454
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 469
    :cond_64
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_79

    .line 470
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 472
    :cond_79
    return-object v0
.end method

.method private clearOut()V
    .registers 3

    .line 353
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 354
    new-instance v0, Lcom/mastermod/survey/TranslateActivity$10;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/TranslateActivity$10;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 360
    return-void
.end method

.method private closePdf(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V
    .registers 3

    .line 687
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer;->close()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 689
    goto :goto_5

    .line 688
    :catchall_4
    move-exception p1

    .line 691
    :goto_5
    :try_start_5
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 693
    goto :goto_a

    .line 692
    :catchall_9
    move-exception p1

    .line 694
    :goto_a
    return-void
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 8

    .line 550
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

    .line 551
    if-eqz p1, :cond_2e

    .line 553
    :try_start_f
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 554
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 555
    if-ltz v0, :cond_25

    .line 556
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_29

    .line 560
    :try_start_21
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 556
    return-object v0

    .line 560
    :cond_25
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 561
    goto :goto_2e

    .line 560
    :catchall_29
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 561
    throw v0
    :try_end_2e
    .catchall {:try_start_21 .. :try_end_2e} :catchall_2f

    .line 564
    :cond_2e
    :goto_2e
    goto :goto_30

    .line 563
    :catchall_2f
    move-exception p1

    .line 565
    :goto_30
    const-string p1, ""

    return-object p1
.end method

.method private dp(F)I
    .registers 4

    .line 82
    nop

    .line 83
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 82
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private static errMsg(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 363
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 364
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 365
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 367
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 368
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0632\u0648\u062f \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 370
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 371
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0632\u0648\u062f"

    return-object p0

    .line 373
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 374
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 376
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 377
    const-string p0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u0632\u0648\u062f \u0645\u0641\u0639\u0651\u0644 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    return-object p0

    .line 379
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    return-object p0
.end method

.method private finishWork(Ljava/lang/String;)V
    .registers 3

    .line 415
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 416
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 417
    return-void
.end method

.method private imagePrompt()Ljava/lang/String;
    .registers 4

    .line 404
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

    .line 589
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 590
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 591
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 592
    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 593
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 594
    move v2, v1

    .line 595
    :goto_18
    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    div-int/2addr v4, v2

    mul-int/lit8 v5, p2, 0x2

    if-le v4, v5, :cond_28

    .line 596
    mul-int/lit8 v2, v2, 0x2

    goto :goto_18

    .line 598
    :cond_28
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 599
    iput v2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 600
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 601
    invoke-static {p1, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 602
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 603
    if-eqz v0, :cond_81

    .line 606
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 607
    if-le p1, p2, :cond_6d

    .line 608
    int-to-float p2, p2

    int-to-float p1, p1

    div-float/2addr p2, p1

    .line 609
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 610
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 609
    invoke-static {v0, p1, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 611
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 612
    move-object v0, p1

    .line 614
    :cond_6d
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 615
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x58

    invoke-virtual {v0, p2, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 616
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 617
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    .line 604
    :cond_81
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "decode"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private lockLanguage()V
    .registers 5

    .line 320
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 321
    const/4 v1, 0x0

    if-gez v0, :cond_a

    .line 322
    move v0, v1

    .line 324
    :cond_a
    sget-object v2, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    aget-object v2, v2, v0

    const/4 v3, 0x1

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/mastermod/survey/TranslateActivity;->curTgt:Ljava/lang/String;

    .line 325
    sget-object v2, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    aget-object v2, v2, v0

    const/4 v3, 0x2

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/mastermod/survey/TranslateActivity;->curCode:Ljava/lang/String;

    .line 326
    const-string v2, "magic_translation"

    invoke-virtual {p0, v2, v1}, Lcom/mastermod/survey/TranslateActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "target_lang"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 327
    return-void
.end method

.method private pdfPage(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V
    .registers 14

    .line 697
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_a4

    if-lt p3, p4, :cond_a

    goto/16 :goto_a4

    .line 702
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

    .line 705
    :try_start_32
    invoke-virtual {p1, p3}, Landroid/graphics/pdf/PdfRenderer;->openPage(I)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v1

    .line 706
    nop

    .line 707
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

    .line 708
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 709
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 710
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v3, v5}, Landroid/graphics/pdf/PdfRenderer$Page;->render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;I)V

    .line 711
    invoke-virtual {v1}, Landroid/graphics/pdf/PdfRenderer$Page;->close()V

    .line 712
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 713
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x55

    invoke-virtual {v2, v3, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 714
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 715
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_70
    .catchall {:try_start_32 .. :try_end_70} :catchall_84

    .line 721
    nop

    .line 722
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

    .line 735
    return-void

    .line 716
    :catchall_84
    move-exception p3

    .line 717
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

    .line 718
    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity;->closePdf(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V

    .line 719
    const-string p1, "\u0641\u0634\u0644"

    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->finishWork(Ljava/lang/String;)V

    .line 720
    return-void

    .line 698
    :cond_a4
    :goto_a4
    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity;->closePdf(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V

    .line 699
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

    .line 700
    return-void
.end method

.method private pick()V
    .registers 7

    .line 504
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 505
    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 506
    const-string v2, "image"

    iget-object v3, p0, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 507
    const-string v2, "image/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_38

    .line 509
    :cond_1d
    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 510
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

    .line 514
    :goto_38
    const/16 v2, 0x1131

    invoke-virtual {p0, v1, v2}, Lcom/mastermod/survey/TranslateActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_3e

    .line 517
    goto :goto_48

    .line 515
    :catchall_3e
    move-exception v1

    .line 516
    const-string v1, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0645\u0646\u062a\u0642\u064a \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 518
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

    .line 654
    const-string v0, "\n"

    new-instance v1, Ljava/util/zip/ZipInputStream;

    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 657
    :cond_f
    :try_start_f
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_8d

    const-string v2, ""

    if-eqz p1, :cond_88

    .line 658
    :try_start_17
    const-string v3, "word/document.xml"

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 659
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 660
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 662
    :goto_2c
    invoke-virtual {v1, v3}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_37

    .line 663
    const/4 v5, 0x0

    invoke-virtual {p1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2c

    .line 665
    :cond_37
    new-instance v3, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 666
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

    .line 667
    const-string v0, "<[^>]+>"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 668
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

    .line 669
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&apos;"

    const-string v2, "\'"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1
    :try_end_84
    .catchall {:try_start_17 .. :try_end_84} :catchall_8d

    .line 673
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 668
    return-object p1

    .line 673
    :cond_88
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 674
    nop

    .line 675
    return-object v2

    .line 673
    :catchall_8d
    move-exception p1

    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 674
    throw p1
.end method

.method private setStatus(Ljava/lang/String;)V
    .registers 3

    .line 334
    new-instance v0, Lcom/mastermod/survey/TranslateActivity$8;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/TranslateActivity$8;-><init>(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 340
    return-void
.end method

.method private speak()V
    .registers 6

    .line 421
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->out:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 422
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_32

    iget-boolean v1, p0, Lcom/mastermod/survey/TranslateActivity;->ttsReady:Z

    if-nez v1, :cond_12

    goto :goto_32

    .line 426
    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xf3c

    if-le v1, v3, :cond_1e

    .line 427
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 429
    :cond_1e
    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    iget-object v3, p0, Lcom/mastermod/survey/TranslateActivity;->curCode:Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 430
    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const-string v3, "magic"

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    .line 432
    goto :goto_3d

    .line 423
    :cond_32
    :goto_32
    const-string v0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0646\u0635 \u0623\u0648 \u0645\u062d\u0631\u0643 \u0627\u0644\u0646\u0637\u0642 \u063a\u064a\u0631 \u062c\u0627\u0647\u0632"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3c

    .line 424
    return-void

    .line 431
    :catchall_3c
    move-exception v0

    .line 433
    :goto_3d
    return-void
.end method

.method private startText()V
    .registers 3

    .line 438
    iget-boolean v0, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    if-eqz v0, :cond_5

    .line 439
    return-void

    .line 441
    :cond_5
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 442
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1a

    .line 443
    return-void

    .line 445
    :cond_1a
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->lockLanguage()V

    .line 446
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->clearOut()V

    .line 447
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 448
    invoke-static {v0}, Lcom/mastermod/survey/TranslateActivity;->chunk(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V

    .line 449
    return-void
.end method

.method private textPrompt(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 410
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

    .line 476
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 477
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 478
    return-void

    .line 480
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_47

    .line 481
    sget-object p1, Lcom/mastermod/survey/GeminiChat;->lastProviderName:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2e

    .line 482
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

    .line 481
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->finishWork(Ljava/lang/String;)V

    .line 483
    return-void

    .line 485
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

    .line 486
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->textPrompt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/mastermod/survey/TranslateActivity$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity$13;-><init>(Lcom/mastermod/survey/TranslateActivity;Ljava/util/List;I)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/mastermod/survey/TranslateActivity;->callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V

    .line 498
    return-void
.end method

.method private translateDoc(Landroid/net/Uri;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 623
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 624
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 625
    const-string v2, ".pdf"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9a

    const-string v2, "pdf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_28

    goto/16 :goto_9a

    .line 627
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

    .line 640
    :cond_3a
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 641
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 642
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 644
    :goto_4b
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_5e

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const v5, 0x30d40

    if-ge v4, v5, :cond_5e

    .line 645
    invoke-virtual {v0, v1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_4b

    .line 647
    :cond_5e
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 648
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 649
    invoke-static {p1}, Lcom/mastermod/survey/TranslateActivity;->chunk(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V

    goto :goto_9d

    .line 628
    :cond_74
    :goto_74
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->readDocx(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 629
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_92

    .line 632
    new-instance v0, Lcom/mastermod/survey/TranslateActivity$16;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/TranslateActivity$16;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->ui(Ljava/lang/Runnable;)V

    .line 638
    invoke-static {p1}, Lcom/mastermod/survey/TranslateActivity;->chunk(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/mastermod/survey/TranslateActivity;->translateChunks(Ljava/util/List;I)V

    .line 639
    goto :goto_9d

    .line 630
    :cond_92
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 626
    :cond_9a
    :goto_9a
    invoke-direct {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->translatePdf(Landroid/net/Uri;)V

    .line 651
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

    .line 571
    const/16 v0, 0x7d0

    invoke-direct {p0, p1, v0}, Lcom/mastermod/survey/TranslateActivity;->loadScaledJpeg(Landroid/net/Uri;I)[B

    move-result-object p1

    .line 572
    const-string v0, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026"

    invoke-direct {p0, v0}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 573
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->imagePrompt()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/mastermod/survey/TranslateActivity$15;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/TranslateActivity$15;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {p0, v0, p1, v1}, Lcom/mastermod/survey/TranslateActivity;->callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V

    .line 586
    return-void
.end method

.method private translatePdf(Landroid/net/Uri;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 679
    invoke-virtual {p0}, Lcom/mastermod/survey/TranslateActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "r"

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    .line 680
    new-instance v0, Landroid/graphics/pdf/PdfRenderer;

    invoke-direct {v0, p1}, Landroid/graphics/pdf/PdfRenderer;-><init>(Landroid/os/ParcelFileDescriptor;)V

    .line 681
    invoke-virtual {v0}, Landroid/graphics/pdf/PdfRenderer;->getPageCount()I

    move-result v1

    const/16 v2, 0x14

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 682
    const/4 v2, 0x0

    invoke-direct {p0, v0, p1, v2, v1}, Lcom/mastermod/survey/TranslateActivity;->pdfPage(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V

    .line 683
    return-void
.end method

.method private ui(Ljava/lang/Runnable;)V
    .registers 2

    .line 330
    invoke-virtual {p0, p1}, Lcom/mastermod/survey/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 331
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 522
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 523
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

    .line 526
    :cond_17
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 527
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->lockLanguage()V

    .line 528
    invoke-direct {p0}, Lcom/mastermod/survey/TranslateActivity;->clearOut()V

    .line 529
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/mastermod/survey/TranslateActivity;->busy:Z

    .line 530
    const-string p2, "\u23f3 \u062c\u0627\u0631\u064d \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u0644\u0641\u2026"

    invoke-direct {p0, p2}, Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V

    .line 531
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/mastermod/survey/TranslateActivity$14;

    invoke-direct {p3, p0, p1}, Lcom/mastermod/survey/TranslateActivity$14;-><init>(Lcom/mastermod/survey/TranslateActivity;Landroid/net/Uri;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 545
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 546
    return-void

    .line 524
    :cond_37
    :goto_37
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 18

    .line 111
    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 113
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Lcom/mastermod/survey/TranslateActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mastermod/survey/GeminiChat;->init(Landroid/content/Context;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_d

    .line 115
    goto :goto_e

    .line 114
    :catchall_d
    move-exception v0

    .line 116
    :goto_e
    invoke-virtual/range {p0 .. p0}, Lcom/mastermod/survey/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "mode"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    const-string v2, "text"

    if-nez v0, :cond_1d

    move-object v0, v2

    :cond_1d
    iput-object v0, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    .line 119
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    new-instance v3, Lcom/mastermod/survey/TranslateActivity$1;

    invoke-direct {v3, v1}, Lcom/mastermod/survey/TranslateActivity$1;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-direct {v0, v1, v3}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, v1, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    .line 127
    const/16 v3, 0x10

    :try_start_2d
    invoke-virtual/range {p0 .. p0}, Lcom/mastermod/survey/TranslateActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setSoftInputMode(I)V
    :try_end_34
    .catchall {:try_start_2d .. :try_end_34} :catchall_35

    .line 129
    goto :goto_36

    .line 128
    :catchall_35
    move-exception v0

    .line 131
    :goto_36
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 132
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 133
    const v5, -0xf4ede0

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 134
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v1, v5}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v1, v7}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v8

    invoke-direct {v1, v5}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v1, v10}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v11

    invoke-virtual {v0, v6, v8, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 135
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 136
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 138
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 139
    iget-object v8, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    const-string v9, "image"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_76

    const-string v8, "\ud83d\uddbc\ufe0f \u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u0631\u0629"

    goto :goto_85

    .line 140
    :cond_76
    const-string v8, "doc"

    iget-object v11, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_83

    const-string v8, "\ud83d\udcc4 \u062a\u0631\u062c\u0645\u0629 \u0648\u062b\u064a\u0642\u0629"

    goto :goto_85

    :cond_83
    const-string v8, "\u270d\ufe0f \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0646\u0635\u064a\u0629"

    .line 139
    :goto_85
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    const v8, -0xdd3aa2

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 144
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 147
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 148
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 149
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 150
    const-string v11, "\u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0625\u0644\u0649:  "

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    const v11, -0x1d1710

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 152
    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 153
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    new-instance v3, Landroid/widget/Spinner;

    invoke-direct {v3, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    .line 155
    sget-object v3, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    array-length v3, v3

    new-array v3, v3, [Ljava/lang/String;

    .line 156
    move v12, v8

    :goto_cc
    sget-object v13, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    array-length v13, v13

    if-ge v12, v13, :cond_dc

    .line 157
    sget-object v13, Lcom/mastermod/survey/TranslateActivity;->LANGS:[[Ljava/lang/String;

    aget-object v13, v13, v12

    aget-object v13, v13, v8

    aput-object v13, v3, v12

    .line 156
    add-int/lit8 v12, v12, 0x1

    goto :goto_cc

    .line 159
    :cond_dc
    iget-object v12, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    new-instance v13, Landroid/widget/ArrayAdapter;

    const v14, 0x1090009

    invoke-direct {v13, v1, v14, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v12, v13}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 161
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    const-string v12, "magic_translation"

    invoke-virtual {v1, v12, v8}, Lcom/mastermod/survey/TranslateActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v12

    const-string v13, "target_lang"

    invoke-interface {v12, v13, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v12

    invoke-virtual {v3, v12}, Landroid/widget/Spinner;->setSelection(I)V

    .line 162
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->lang:Landroid/widget/Spinner;

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v13, -0x2

    invoke-direct {v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 165
    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v1, v14}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v15

    iput v15, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 166
    invoke-virtual {v0, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const v15, -0xeee5d2

    const/4 v4, 0x2

    const v14, -0xccbeab

    const/high16 v6, 0x41000000    # 8.0f

    if-eqz v3, :cond_1d5

    .line 169
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    .line 170
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const-string v9, "\u0627\u0643\u062a\u0628 \u0623\u0648 \u0627\u0644\u0635\u0642 \u0627\u0644\u0646\u0635 \u0647\u0646\u0627\u2026"

    invoke-virtual {v3, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 171
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const v9, -0x9b8b75

    invoke-virtual {v3, v9}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 172
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v3, v11}, Landroid/widget/EditText;->setTextColor(I)V

    .line 173
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 174
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setMinLines(I)V

    .line 175
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const/4 v7, 0x4

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 176
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    const v7, 0x800033

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setGravity(I)V

    .line 177
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-direct {v1, v15, v5}, Lcom/mastermod/survey/TranslateActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 178
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-direct {v1, v10}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v9

    invoke-direct {v1, v10}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v11

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v10

    invoke-virtual {v3, v7, v9, v11, v10}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 179
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 181
    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 182
    iget-object v7, v1, Lcom/mastermod/survey/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    const-string v7, "\ud83d\udccb \u0644\u0635\u0642"

    invoke-direct {v1, v7, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v7

    .line 187
    new-instance v9, Lcom/mastermod/survey/TranslateActivity$2;

    invoke-direct {v9, v1}, Lcom/mastermod/survey/TranslateActivity$2;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    const-string v9, "\ud83c\udf10 \u062a\u0631\u062c\u0645\u0629"

    const v10, -0xe95cb6

    invoke-direct {v1, v9, v10}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v9

    .line 201
    new-instance v10, Lcom/mastermod/survey/TranslateActivity$3;

    invoke-direct {v10, v1}, Lcom/mastermod/survey/TranslateActivity$3;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v7, v8, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 210
    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 211
    invoke-virtual {v3, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 214
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v1, v9}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 215
    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    goto :goto_1ff

    .line 217
    :cond_1d5
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e0

    const-string v3, "\ud83d\udcc2 \u0627\u062e\u062a\u064a\u0627\u0631 \u0635\u0648\u0631\u0629"

    goto :goto_1e2

    :cond_1e0
    const-string v3, "\ud83d\udcc2 \u0627\u062e\u062a\u064a\u0627\u0631 \u0648\u062b\u064a\u0642\u0629 (PDF / DOCX / TXT)"

    :goto_1e2
    const v7, -0xe95cb6

    invoke-direct {v1, v3, v7}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v3

    .line 219
    new-instance v7, Lcom/mastermod/survey/TranslateActivity$4;

    invoke-direct {v7, v1}, Lcom/mastermod/survey/TranslateActivity$4;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 225
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 227
    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 228
    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    :goto_1ff
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    .line 232
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    const v7, -0x791054

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 233
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    const/high16 v7, 0x41380000    # 11.5f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 234
    iget-object v3, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 235
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 237
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v1, v7}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v9

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 238
    iget-object v7, v1, Lcom/mastermod/survey/TranslateActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 241
    invoke-direct {v1, v15, v5}, Lcom/mastermod/survey/TranslateActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 242
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    .line 243
    iget-object v5, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const v7, -0x1d1710

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 244
    iget-object v5, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const/high16 v7, 0x41680000    # 14.5f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 245
    iget-object v5, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 246
    iget-object v5, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 247
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const v5, 0x800003

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 248
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v1, v5}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v9

    invoke-direct {v1, v5}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v5

    invoke-direct {v1, v6}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v6

    invoke-virtual {v4, v7, v9, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 249
    iget-object v4, v1, Lcom/mastermod/survey/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 250
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v12, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 252
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {v1, v5}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 253
    invoke-direct {v1, v5}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 254
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 257
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 258
    const-string v4, "\ud83d\udccb \u0646\u0633\u062e"

    invoke-direct {v1, v4, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v4

    .line 259
    new-instance v5, Lcom/mastermod/survey/TranslateActivity$5;

    invoke-direct {v5, v1}, Lcom/mastermod/survey/TranslateActivity$5;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    const-string v5, "\ud83d\udd0a \u0646\u0637\u0642"

    invoke-direct {v1, v5, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    .line 271
    new-instance v6, Lcom/mastermod/survey/TranslateActivity$6;

    invoke-direct {v6, v1}, Lcom/mastermod/survey/TranslateActivity$6;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    const-string v6, "\ud83d\udce4 \u0645\u0634\u0627\u0631\u0643\u0629"

    invoke-direct {v1, v6, v14}, Lcom/mastermod/survey/TranslateActivity;->btn(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v6

    .line 278
    new-instance v7, Lcom/mastermod/survey/TranslateActivity$7;

    invoke-direct {v7, v1}, Lcom/mastermod/survey/TranslateActivity$7;-><init>(Lcom/mastermod/survey/TranslateActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 287
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 288
    const/high16 v10, 0x40400000    # 3.0f

    invoke-direct {v1, v10}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 289
    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 291
    invoke-direct {v1, v10}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 292
    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 294
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 296
    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v1, v5}, Lcom/mastermod/survey/TranslateActivity;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 297
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    invoke-virtual {v1, v0}, Lcom/mastermod/survey/TranslateActivity;->setContentView(Landroid/view/View;)V

    .line 301
    if-nez p1, :cond_30f

    iget-object v0, v1, Lcom/mastermod/survey/TranslateActivity;->mode:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30f

    .line 302
    invoke-direct/range {p0 .. p0}, Lcom/mastermod/survey/TranslateActivity;->pick()V

    .line 304
    :cond_30f
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 309
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_9

    .line 310
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 313
    :cond_9
    goto :goto_b

    .line 312
    :catchall_a
    move-exception v0

    .line 314
    :goto_b
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 315
    return-void
.end method
