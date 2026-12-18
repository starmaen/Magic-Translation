.class public final Lcom/mastermod/survey/VoiceActivity;
.super Landroid/app/Activity;
.source "VoiceActivity.java"


# static fields
.field private static final LANGS:[[Ljava/lang/String;

.field private static final REQ_AUDIO:I = 0x157e

.field private static final REQ_SPEECH:I = 0x157d


# instance fields
.field private volatile busy:Z

.field private inputA:Landroid/widget/EditText;

.field private inputB:Landroid/widget/EditText;

.field private langA:Landroid/widget/Spinner;

.field private langB:Landroid/widget/Spinner;

.field private msgsA:Landroid/widget/LinearLayout;

.field private msgsB:Landroid/widget/LinearLayout;

.field private pendingSpeechSide:I

.field private scrollA:Landroid/widget/ScrollView;

.field private scrollB:Landroid/widget/ScrollView;

.field private tts:Landroid/speech/tts/TextToSpeech;

.field private ttsReady:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmsgsA(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/VoiceActivity;->msgsA:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmsgsB(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/VoiceActivity;->msgsB:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollA(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/ScrollView;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/VoiceActivity;->scrollA:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollB(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/ScrollView;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/VoiceActivity;->scrollB:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcom/mastermod/survey/VoiceActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mastermod/survey/VoiceActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputttsReady(Lcom/mastermod/survey/VoiceActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mastermod/survey/VoiceActivity;->ttsReady:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcode(Lcom/mastermod/survey/VoiceActivity;I)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/VoiceActivity;->code(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mscrollDown(Lcom/mastermod/survey/VoiceActivity;Landroid/widget/ScrollView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/VoiceActivity;->scrollDown(Landroid/widget/ScrollView;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendText(Lcom/mastermod/survey/VoiceActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/VoiceActivity;->sendText(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mspeak(Lcom/mastermod/survey/VoiceActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mastermod/survey/VoiceActivity;->speak(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartSpeech(Lcom/mastermod/survey/VoiceActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mastermod/survey/VoiceActivity;->startSpeech(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smerrMsg(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/VoiceActivity;->errMsg(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 12

    .line 45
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

    sput-object v10, Lcom/mastermod/survey/VoiceActivity;->LANGS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 60
    const/4 v0, -0x1

    iput v0, p0, Lcom/mastermod/survey/VoiceActivity;->pendingSpeechSide:I

    return-void
.end method

.method private addLine(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .registers 7

    .line 466
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 467
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 468
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 469
    const/high16 p2, 0x41680000    # 14.5f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 470
    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p2}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result p2

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, p3, v1, p2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 471
    const/4 p2, 0x2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 472
    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 473
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    return-void
.end method

.method private bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 68
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 69
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 70
    invoke-direct {p0, p2}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 71
    return-object v0
.end method

.method private buildUi()V
    .registers 15

    .line 224
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 225
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 226
    const v2, -0xf4ede0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 227
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 228
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 229
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 231
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 233
    const/16 v5, 0x10

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 234
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v5

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v8

    invoke-virtual {v2, v6, v3, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 236
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 237
    const-string v6, "\ud83c\udf99\ufe0f \u062a\u0631\u062c\u0645\u0629 \u0635\u0648\u062a\u064a\u0629 \u0628\u064a\u0646 \u0637\u0631\u0641\u064a\u0646"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    const v6, -0xdd2c12

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 239
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 240
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 241
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 245
    const-string v6, "\ud83d\uddd1"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 247
    const v6, -0x6b5c48

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 248
    invoke-direct {p0, v4}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {p0, v11}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v12

    invoke-direct {p0, v4}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v11}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v13

    invoke-virtual {v5, v10, v12, v4, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 249
    new-instance v4, Lcom/mastermod/survey/VoiceActivity$4;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/VoiceActivity$4;-><init>(Lcom/mastermod/survey/VoiceActivity;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    invoke-direct {p0, v1}, Lcom/mastermod/survey/VoiceActivity;->pane(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 261
    invoke-direct {p0, v3}, Lcom/mastermod/survey/VoiceActivity;->pane(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 263
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 265
    invoke-direct {p0, v7}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v10

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 266
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 269
    const v4, -0xdbcbb2

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 270
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 271
    invoke-direct {p0, v9}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v10

    invoke-direct {v4, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 270
    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 275
    invoke-direct {p0, v7}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 276
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 279
    const-string v2, "\u0643\u0644 \u0637\u0631\u0641 \u064a\u062a\u062d\u062f\u062b \u0623\u0648 \u064a\u0643\u062a\u0628 \u0628\u0644\u063a\u062a\u0647 \u2014 \u0648\u0627\u0644\u0637\u0631\u0641 \u0627\u0644\u0622\u062e\u0631 \u064a\u0642\u0631\u0623 \u0648\u064a\u0633\u0645\u0639 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0628\u0644\u063a\u062a\u0647"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    const v2, -0x9b8b75

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 281
    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 282
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 283
    invoke-direct {p0, v11}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 284
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/VoiceActivity;->setContentView(Landroid/view/View;)V

    .line 288
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity;->msgsA:Landroid/widget/LinearLayout;

    const-string v1, "\u062c\u0627\u0647\u0632 \u2014 \u062a\u062d\u062f\u062b \u0623\u0648 \u0627\u0643\u062a\u0628 \u0628\u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0644\u064a\u064f\u062a\u0631\u062c\u0645 \u0644\u0644\u0637\u0631\u0641 \u0627\u0644\u062b\u0627\u0646\u064a"

    invoke-direct {p0, v0, v1, v6}, Lcom/mastermod/survey/VoiceActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 289
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity;->msgsB:Landroid/widget/LinearLayout;

    const-string v1, "Ready \u2014 speak or type in English to translate for the first person"

    invoke-direct {p0, v0, v1, v6}, Lcom/mastermod/survey/VoiceActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 290
    return-void
.end method

.method private code(I)Ljava/lang/String;
    .registers 3

    .line 304
    sget-object v0, Lcom/mastermod/survey/VoiceActivity;->LANGS:[[Ljava/lang/String;

    aget-object p1, v0, p1

    const/4 v0, 0x2

    aget-object p1, p1, v0

    return-object p1
.end method

.method private dp(F)I
    .registers 4

    .line 63
    nop

    .line 64
    invoke-virtual {p0}, Lcom/mastermod/survey/VoiceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 63
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private static errMsg(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 508
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 509
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 510
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 512
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 513
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0632\u0648\u062f \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 515
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 516
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0632\u0648\u062f"

    return-object p0

    .line 518
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 519
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 521
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 522
    const-string p0, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u0632\u0648\u062f \u0645\u0641\u0639\u0651\u0644 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0645\u0632\u0648\u062f\u0648\u0646"

    return-object p0

    .line 524
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    return-object p0
.end method

.method private launchRecognizer(I)V
    .registers 6

    .line 324
    if-nez p1, :cond_5

    :try_start_2
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity;->langA:Landroid/widget/Spinner;

    goto :goto_7

    :cond_5
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity;->langB:Landroid/widget/Spinner;

    :goto_7
    invoke-direct {p0, v0}, Lcom/mastermod/survey/VoiceActivity;->pos(Landroid/widget/Spinner;)I

    move-result v0

    .line 325
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 326
    const-string v2, "android.speech.extra.LANGUAGE_MODEL"

    const-string v3, "free_form"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    const-string v2, "android.speech.extra.LANGUAGE"

    invoke-direct {p0, v0}, Lcom/mastermod/survey/VoiceActivity;->code(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 328
    const-string v2, "android.speech.extra.LANGUAGE_PREFERENCE"

    invoke-direct {p0, v0}, Lcom/mastermod/survey/VoiceActivity;->code(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 329
    const-string v0, "android.speech.extra.PROMPT"

    const-string v2, "\ud83c\udfa4 \u062a\u062d\u062f\u062b \u0628\u0627\u0644\u0644\u063a\u0629 \u0627\u0644\u0645\u062e\u062a\u0627\u0631\u0629"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 330
    add-int/lit16 p1, p1, 0x157d

    invoke-virtual {p0, v1, p1}, Lcom/mastermod/survey/VoiceActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_37
    .catchall {:try_start_2 .. :try_end_37} :catchall_38

    .line 333
    goto :goto_43

    .line 331
    :catchall_38
    move-exception p1

    .line 332
    const-string p1, "\u0644\u0627 \u064a\u0648\u062c\u062f \u0645\u062d\u0631\u0643 \u062a\u0639\u0631\u0641 \u0635\u0648\u062a\u064a \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632"

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 334
    :goto_43
    return-void
.end method

.method private name(I)Ljava/lang/String;
    .registers 3

    .line 300
    sget-object v0, Lcom/mastermod/survey/VoiceActivity;->LANGS:[[Ljava/lang/String;

    aget-object p1, v0, p1

    const/4 v0, 0x1

    aget-object p1, p1, v0

    return-object p1
.end method

.method private pane(Z)Landroid/widget/LinearLayout;
    .registers 18

    .line 110
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    const v3, -0xeee3d2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v3, v4}, Lcom/mastermod/survey/VoiceActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v9

    invoke-virtual {v1, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 115
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    const/16 v8, 0x10

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 119
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 120
    if-eqz p1, :cond_46

    const-string v10, "\ud83d\udc64 \u0627\u0644\u0637\u0631\u0641 \u0627\u0644\u0623\u0648\u0644"

    goto :goto_48

    :cond_46
    const-string v10, "\ud83d\udc65 \u0627\u0644\u0637\u0631\u0641 \u0627\u0644\u062b\u0627\u0646\u064a"

    :goto_48
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    if-eqz p1, :cond_51

    const v10, -0xdd2c12

    goto :goto_54

    :cond_51
    const v10, -0xa61f5

    :goto_54
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 122
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 123
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 124
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v9, Landroid/widget/Spinner;

    invoke-direct {v9, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 128
    sget-object v10, Lcom/mastermod/survey/VoiceActivity;->LANGS:[[Ljava/lang/String;

    array-length v10, v10

    new-array v10, v10, [Ljava/lang/String;

    .line 129
    move v13, v7

    :goto_77
    sget-object v14, Lcom/mastermod/survey/VoiceActivity;->LANGS:[[Ljava/lang/String;

    array-length v14, v14

    if-ge v13, v14, :cond_87

    .line 130
    sget-object v14, Lcom/mastermod/survey/VoiceActivity;->LANGS:[[Ljava/lang/String;

    aget-object v14, v14, v13

    aget-object v14, v14, v7

    aput-object v14, v10, v13

    .line 129
    add-int/lit8 v13, v13, 0x1

    goto :goto_77

    .line 132
    :cond_87
    new-instance v13, Landroid/widget/ArrayAdapter;

    const v14, 0x1090009

    invoke-direct {v13, v0, v14, v10}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v9, v13}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 134
    xor-int/lit8 v10, p1, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/Spinner;->setSelection(I)V

    .line 135
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v10, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 141
    const v10, -0xf4ede0

    invoke-direct {v0, v10, v3}, Lcom/mastermod/survey/VoiceActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 142
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 144
    invoke-direct {v0, v6}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v2

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v6}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v14}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v6

    invoke-virtual {v10, v2, v15, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 145
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v13, v11}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 149
    invoke-direct {v0, v14}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 150
    invoke-direct {v0, v14}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 151
    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 155
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 157
    nop

    .line 159
    xor-int/lit8 v4, p1, 0x1

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 160
    const-string v8, "\ud83c\udfa4"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 162
    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 163
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    const v15, -0x23d9da

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v15, v13}, Lcom/mastermod/survey/VoiceActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 165
    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v15

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v7

    invoke-virtual {v6, v15, v8, v14, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 166
    new-instance v7, Lcom/mastermod/survey/VoiceActivity$2;

    invoke-direct {v7, v0, v4}, Lcom/mastermod/survey/VoiceActivity$2;-><init>(Lcom/mastermod/survey/VoiceActivity;I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 176
    if-nez v4, :cond_150

    const-string v7, "\u0627\u0643\u062a\u0628 \u0628\u0644\u063a\u062a\u0643\u2026"

    goto :goto_152

    :cond_150
    const-string v7, "Type in your language\u2026"

    :goto_152
    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 177
    const v7, -0x9b8b75

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 178
    const v7, -0x1d1710

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 179
    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 180
    const/4 v7, 0x3

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 181
    const v7, 0x20001

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 182
    const v7, -0xe5dcce

    invoke-direct {v0, v7, v3}, Lcom/mastermod/survey/VoiceActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {v0, v8}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v8}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v15

    invoke-virtual {v6, v7, v13, v14, v15}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 184
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 186
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 187
    invoke-direct {v0, v8}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 188
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 191
    const-string v8, "\u0625\u0631\u0633\u0627\u0644 \u27a4"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 192
    const/high16 v8, 0x41480000    # 12.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 193
    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 194
    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 195
    const v8, -0xe95cb6

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v8, v12}, Lcom/mastermod/survey/VoiceActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 196
    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v8

    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v12

    invoke-virtual {v7, v8, v13, v3, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 197
    new-instance v3, Lcom/mastermod/survey/VoiceActivity$3;

    invoke-direct {v3, v0, v4}, Lcom/mastermod/survey/VoiceActivity$3;-><init>(Lcom/mastermod/survey/VoiceActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    if-eqz p1, :cond_203

    .line 210
    iput-object v9, v0, Lcom/mastermod/survey/VoiceActivity;->langA:Landroid/widget/Spinner;

    .line 211
    iput-object v6, v0, Lcom/mastermod/survey/VoiceActivity;->inputA:Landroid/widget/EditText;

    .line 212
    iput-object v10, v0, Lcom/mastermod/survey/VoiceActivity;->msgsA:Landroid/widget/LinearLayout;

    .line 213
    iput-object v5, v0, Lcom/mastermod/survey/VoiceActivity;->scrollA:Landroid/widget/ScrollView;

    goto :goto_20b

    .line 215
    :cond_203
    iput-object v9, v0, Lcom/mastermod/survey/VoiceActivity;->langB:Landroid/widget/Spinner;

    .line 216
    iput-object v6, v0, Lcom/mastermod/survey/VoiceActivity;->inputB:Landroid/widget/EditText;

    .line 217
    iput-object v10, v0, Lcom/mastermod/survey/VoiceActivity;->msgsB:Landroid/widget/LinearLayout;

    .line 218
    iput-object v5, v0, Lcom/mastermod/survey/VoiceActivity;->scrollB:Landroid/widget/ScrollView;

    .line 220
    :goto_20b
    return-object v1
.end method

.method private pos(Landroid/widget/Spinner;)I
    .registers 2

    .line 295
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 296
    if-gez p1, :cond_7

    const/4 p1, 0x0

    :cond_7
    return p1
.end method

.method private scrollDown(Landroid/widget/ScrollView;)V
    .registers 3

    .line 478
    if-nez p1, :cond_3

    .line 479
    return-void

    .line 481
    :cond_3
    new-instance v0, Lcom/mastermod/survey/VoiceActivity$7;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/VoiceActivity$7;-><init>(Lcom/mastermod/survey/VoiceActivity;Landroid/widget/ScrollView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 490
    return-void
.end method

.method private sendText(I)V
    .registers 19

    .line 376
    move-object/from16 v7, p0

    move/from16 v0, p1

    iget-boolean v1, v7, Lcom/mastermod/survey/VoiceActivity;->busy:Z

    const/4 v8, 0x0

    if-eqz v1, :cond_13

    .line 377
    const-string v0, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629"

    invoke-static {v7, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 378
    return-void

    .line 380
    :cond_13
    if-nez v0, :cond_18

    iget-object v1, v7, Lcom/mastermod/survey/VoiceActivity;->inputA:Landroid/widget/EditText;

    goto :goto_1a

    :cond_18
    iget-object v1, v7, Lcom/mastermod/survey/VoiceActivity;->inputB:Landroid/widget/EditText;

    .line 381
    :goto_1a
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 382
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2d

    .line 383
    return-void

    .line 385
    :cond_2d
    const-string v3, ""

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 387
    if-nez v0, :cond_37

    iget-object v1, v7, Lcom/mastermod/survey/VoiceActivity;->langA:Landroid/widget/Spinner;

    goto :goto_39

    :cond_37
    iget-object v1, v7, Lcom/mastermod/survey/VoiceActivity;->langB:Landroid/widget/Spinner;

    :goto_39
    invoke-direct {v7, v1}, Lcom/mastermod/survey/VoiceActivity;->pos(Landroid/widget/Spinner;)I

    move-result v1

    .line 388
    if-nez v0, :cond_42

    iget-object v3, v7, Lcom/mastermod/survey/VoiceActivity;->langB:Landroid/widget/Spinner;

    goto :goto_44

    :cond_42
    iget-object v3, v7, Lcom/mastermod/survey/VoiceActivity;->langA:Landroid/widget/Spinner;

    :goto_44
    invoke-direct {v7, v3}, Lcom/mastermod/survey/VoiceActivity;->pos(Landroid/widget/Spinner;)I

    move-result v6

    .line 389
    if-ne v1, v6, :cond_54

    .line 390
    const-string v0, "\u0627\u062e\u062a\u0631 \u0644\u063a\u062a\u064a\u0646 \u0645\u062e\u062a\u0644\u0641\u062a\u064a\u0646 \u0644\u0644\u0637\u0631\u0641\u064a\u0646"

    invoke-static {v7, v0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 391
    return-void

    .line 393
    :cond_54
    const/4 v3, 0x1

    iput-boolean v3, v7, Lcom/mastermod/survey/VoiceActivity;->busy:Z

    .line 395
    if-nez v0, :cond_5c

    iget-object v3, v7, Lcom/mastermod/survey/VoiceActivity;->msgsA:Landroid/widget/LinearLayout;

    goto :goto_5e

    :cond_5c
    iget-object v3, v7, Lcom/mastermod/survey/VoiceActivity;->msgsB:Landroid/widget/LinearLayout;

    .line 396
    :goto_5e
    if-nez v0, :cond_63

    iget-object v4, v7, Lcom/mastermod/survey/VoiceActivity;->msgsB:Landroid/widget/LinearLayout;

    goto :goto_65

    :cond_63
    iget-object v4, v7, Lcom/mastermod/survey/VoiceActivity;->msgsA:Landroid/widget/LinearLayout;

    .line 397
    :goto_65
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\ud83d\udde3 "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v9, -0x1d1710

    invoke-direct {v7, v3, v5, v9}, Lcom/mastermod/survey/VoiceActivity;->addLine(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 399
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 400
    const-string v3, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026"

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 401
    const v3, -0x791054

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 402
    const/high16 v3, 0x41680000    # 14.5f

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 403
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v7, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v5

    invoke-direct {v7, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v10

    invoke-direct {v7, v3}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v3

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v7, v11}, Lcom/mastermod/survey/VoiceActivity;->dp(F)I

    move-result v11

    invoke-virtual {v9, v5, v10, v3, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 404
    const/4 v3, 0x2

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 405
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v10, -0x2

    invoke-direct {v3, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    if-nez v0, :cond_bd

    iget-object v3, v7, Lcom/mastermod/survey/VoiceActivity;->scrollB:Landroid/widget/ScrollView;

    goto :goto_bf

    :cond_bd
    iget-object v3, v7, Lcom/mastermod/survey/VoiceActivity;->scrollA:Landroid/widget/ScrollView;

    :goto_bf
    invoke-direct {v7, v3}, Lcom/mastermod/survey/VoiceActivity;->scrollDown(Landroid/widget/ScrollView;)V

    .line 409
    invoke-direct {v7, v1}, Lcom/mastermod/survey/VoiceActivity;->name(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v6}, Lcom/mastermod/survey/VoiceActivity;->name(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0627\u0644\u062a\u0627\u0644\u064a \u0645\u0646 \u0644\u063a\u0629 ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ") \u0625\u0644\u0649 \u0644\u063a\u0629 ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "). \u0627\u0643\u062a\u0628 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0641\u0642\u0637 \u062f\u0648\u0646 \u0645\u0642\u062f\u0645\u0627\u062a \u0623\u0648 \u0634\u0631\u062d \u0623\u0648 \u0645\u0644\u0627\u062d\u0638\u0627\u062a\u060c \u0648\u062d\u0627\u0641\u0638 \u0639\u0644\u0649 \u0627\u0644\u0645\u0639\u0646\u0649 \u0627\u0644\u0637\u0628\u064a\u0639\u064a:\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 412
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 414
    :try_start_f6
    const-string v10, "fast"

    const-string v14, ""

    new-instance v15, Lcom/mastermod/survey/VoiceActivity$5;

    invoke-direct {v15, v7, v4, v9, v0}, Lcom/mastermod/survey/VoiceActivity$5;-><init>(Lcom/mastermod/survey/VoiceActivity;Ljava/lang/StringBuilder;Landroid/widget/TextView;I)V

    new-instance v16, Lcom/mastermod/survey/VoiceActivity$6;

    move-object/from16 v1, v16

    move-object/from16 v2, p0

    move-object v3, v9

    move/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/VoiceActivity$6;-><init>(Lcom/mastermod/survey/VoiceActivity;Landroid/widget/TextView;Ljava/lang/StringBuilder;II)V

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v16}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_110
    .catchall {:try_start_f6 .. :try_end_110} :catchall_111

    .line 462
    goto :goto_134

    .line 458
    :catchall_111
    move-exception v0

    .line 459
    iput-boolean v8, v7, Lcom/mastermod/survey/VoiceActivity;->busy:Z

    .line 460
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u274c \u062e\u0637\u0623: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    const v0, -0x35a5b

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 463
    :goto_134
    return-void
.end method

.method private speak(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 494
    :try_start_0
    iget-boolean v0, p0, Lcom/mastermod/survey/VoiceActivity;->ttsReady:Z

    if-eqz v0, :cond_34

    if-eqz p1, :cond_34

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_34

    .line 497
    :cond_11
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 498
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xf3c

    if-le v0, v2, :cond_22

    .line 499
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 501
    :cond_22
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-static {p2}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 502
    iget-object p2, p0, Lcom/mastermod/survey/VoiceActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const-string v0, "voice_translate"

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2, v0}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I
    :try_end_33
    .catchall {:try_start_0 .. :try_end_33} :catchall_35

    .line 504
    goto :goto_36

    .line 495
    :cond_34
    :goto_34
    return-void

    .line 503
    :catchall_35
    move-exception p1

    .line 505
    :goto_36
    return-void
.end method

.method private startSpeech(I)V
    .registers 4

    .line 310
    iget-boolean v0, p0, Lcom/mastermod/survey/VoiceActivity;->busy:Z

    if-eqz v0, :cond_f

    .line 311
    const-string p1, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 312
    return-void

    .line 314
    :cond_f
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/VoiceActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_23

    .line 315
    iput p1, p0, Lcom/mastermod/survey/VoiceActivity;->pendingSpeechSide:I

    .line 316
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x157e

    invoke-virtual {p0, p1, v0}, Lcom/mastermod/survey/VoiceActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 317
    return-void

    .line 319
    :cond_23
    invoke-direct {p0, p1}, Lcom/mastermod/survey/VoiceActivity;->launchRecognizer(I)V

    .line 320
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 352
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 353
    const/16 v0, 0x157d

    if-eq p1, v0, :cond_c

    const/16 v1, 0x157e

    if-eq p1, v1, :cond_c

    .line 354
    return-void

    .line 356
    :cond_c
    sub-int/2addr p1, v0

    .line 357
    const/4 v0, -0x1

    if-ne p2, v0, :cond_49

    if-nez p3, :cond_13

    goto :goto_49

    .line 360
    :cond_13
    const-string p2, "android.speech.extra.RESULTS"

    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p2

    .line 361
    if-eqz p2, :cond_48

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_48

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_29

    goto :goto_48

    .line 364
    :cond_29
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 365
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_3a

    .line 366
    return-void

    .line 368
    :cond_3a
    if-nez p1, :cond_3f

    iget-object p3, p0, Lcom/mastermod/survey/VoiceActivity;->inputA:Landroid/widget/EditText;

    goto :goto_41

    :cond_3f
    iget-object p3, p0, Lcom/mastermod/survey/VoiceActivity;->inputB:Landroid/widget/EditText;

    .line 369
    :goto_41
    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 370
    invoke-direct {p0, p1}, Lcom/mastermod/survey/VoiceActivity;->sendText(I)V

    .line 371
    return-void

    .line 362
    :cond_48
    :goto_48
    return-void

    .line 358
    :cond_49
    :goto_49
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 76
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 78
    :try_start_3
    invoke-virtual {p0}, Lcom/mastermod/survey/VoiceActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mastermod/survey/GeminiChat;->init(Landroid/content/Context;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    .line 80
    goto :goto_c

    .line 79
    :catchall_b
    move-exception p1

    .line 82
    :goto_c
    :try_start_c
    invoke-virtual {p0}, Lcom/mastermod/survey/VoiceActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_16

    .line 84
    goto :goto_17

    .line 83
    :catchall_16
    move-exception p1

    .line 85
    :goto_17
    new-instance p1, Landroid/speech/tts/TextToSpeech;

    new-instance v0, Lcom/mastermod/survey/VoiceActivity$1;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/VoiceActivity$1;-><init>(Lcom/mastermod/survey/VoiceActivity;)V

    invoke-direct {p1, p0, v0}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity;->tts:Landroid/speech/tts/TextToSpeech;

    .line 92
    :try_start_23
    invoke-direct {p0}, Lcom/mastermod/survey/VoiceActivity;->buildUi()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    .line 95
    goto :goto_47

    .line 93
    :catchall_27
    move-exception p1

    .line 94
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623 \u0641\u064a \u0641\u062a\u062d \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u0635\u0648\u062a\u064a\u0629: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 96
    :goto_47
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 101
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_9

    .line 102
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 105
    :cond_9
    goto :goto_b

    .line 104
    :catchall_a
    move-exception v0

    .line 106
    :goto_b
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 107
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 338
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 339
    const/16 p2, 0x157e

    if-ne p1, p2, :cond_27

    .line 340
    iget p1, p0, Lcom/mastermod/survey/VoiceActivity;->pendingSpeechSide:I

    .line 341
    const/4 p2, -0x1

    iput p2, p0, Lcom/mastermod/survey/VoiceActivity;->pendingSpeechSide:I

    .line 342
    if-eqz p3, :cond_1d

    array-length p2, p3

    if-lez p2, :cond_1d

    const/4 p2, 0x0

    aget p3, p3, p2

    if-nez p3, :cond_1d

    .line 343
    if-gez p1, :cond_19

    move p1, p2

    :cond_19
    invoke-direct {p0, p1}, Lcom/mastermod/survey/VoiceActivity;->launchRecognizer(I)V

    goto :goto_27

    .line 345
    :cond_1d
    const-string p1, "\u064a\u0644\u0632\u0645 \u0625\u0630\u0646 \u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u0635\u0648\u062a"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 348
    :cond_27
    :goto_27
    return-void
.end method
