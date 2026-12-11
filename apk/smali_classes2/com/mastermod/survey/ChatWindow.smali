.class public final Lcom/mastermod/survey/ChatWindow;
.super Ljava/lang/Object;
.source "ChatWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;
    }
.end annotation


# static fields
.field private static final BG:I = -0xf0e8d6

.field private static final DIM:I = -0x9b8b75

.field private static final GRAY:I = -0x6b5c48

.field private static volatile H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder; = null

.field private static final HISTORY:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SURFACE:I = -0xe5dcce

.field private static final SURFACE2:I = -0xebe3d5

.field private static final TEXT:I = -0x1d1710

.field private static volatile busy:Z

.field private static volatile generation:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetHISTORY()Ljava/util/List;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetgeneration()I
    .registers 1

    sget v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputbusy(Z)V
    .registers 1

    sput-boolean p0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputgeneration(I)V
    .registers 1

    sput p0, Lcom/mastermod/survey/ChatWindow;->generation:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smask(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/ChatWindow;->ask(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcopyConversation(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->copyConversation(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdp(Landroid/content/Context;F)I
    .registers 2

    invoke-static {p0, p1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smerrText(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->errText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smpost(Ljava/lang/Runnable;)V
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smregenerate(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->regenerate(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    return-void
.end method

.method private static activeLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 337
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object p0

    .line 338
    iget-object v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_4a

    const-string v1, ""

    if-eqz v0, :cond_15

    :try_start_a
    iget-object v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15

    iget-object v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->model:Ljava/lang/String;

    goto :goto_1d

    .line 339
    :cond_15
    iget-boolean v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    .line 340
    :goto_1d
    iget-object p0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_38

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u2022 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_49
    .catchall {:try_start_a .. :try_end_49} :catchall_4a

    return-object p0

    .line 341
    :catchall_4a
    move-exception p0

    .line 342
    const-string p0, "Gemini"

    return-object p0
.end method

.method private static addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 14

    .line 349
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v0, :cond_5

    .line 350
    return-void

    .line 352
    :cond_5
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 353
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 354
    const-string v2, "user"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 355
    const v2, 0x800005

    const v3, 0x800003

    if-eqz p1, :cond_1e

    move v4, v2

    goto :goto_1f

    :cond_1e
    move v4, v3

    :goto_1f
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 356
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 358
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 359
    sget-object v7, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v7, v7, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 362
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 364
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {p0, v7}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v7}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v8, v9, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 365
    const v5, -0x1d1710

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 366
    const/high16 v5, 0x41800000    # 16.0f

    if-eqz p1, :cond_6f

    .line 367
    const v1, -0xe5dcce

    invoke-static {v1, v5, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_89

    .line 369
    :cond_6f
    const v7, -0xebe3d5    # -1.96872E38f

    invoke-static {v7, v5, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 370
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 371
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 372
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 373
    invoke-static {v4, v1}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 375
    :goto_89
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 377
    if-eqz p1, :cond_92

    move v5, v2

    goto :goto_93

    :cond_92
    move v5, v3

    :goto_93
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 378
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 379
    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 383
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 384
    if-eqz p1, :cond_ad

    move v4, v2

    goto :goto_ae

    :cond_ad
    move v4, v3

    :goto_ae
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 386
    nop

    .line 387
    new-instance v4, Lcom/mastermod/survey/ChatWindow$8;

    invoke-direct {v4, p0, p2}, Lcom/mastermod/survey/ChatWindow$8;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string p2, "\ud83d\udccb \u0646\u0633\u062e"

    invoke-static {p0, p2, v4}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 399
    if-nez p1, :cond_dd

    .line 400
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 402
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 403
    new-instance v4, Lcom/mastermod/survey/ChatWindow$9;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ChatWindow$9;-><init>(Landroid/content/Context;)V

    const-string v5, "\ud83d\udd04 \u0625\u0639\u0627\u062f\u0629"

    invoke-static {p0, v5, v4}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v1, p0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    :cond_dd
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 413
    if-eqz p1, :cond_e5

    goto :goto_e6

    :cond_e5
    move v2, v3

    :goto_e6
    iput v2, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 414
    invoke-virtual {v0, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 416
    if-eqz p3, :cond_fd

    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz p0, :cond_fd

    .line 417
    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object p0, p0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance p1, Lcom/mastermod/survey/ChatWindow$10;

    invoke-direct {p1}, Lcom/mastermod/survey/ChatWindow$10;-><init>()V

    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 427
    :cond_fd
    return-void
.end method

.method private static ask(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 432
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    if-eqz v0, :cond_f

    .line 433
    const-string p1, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 434
    return-void

    .line 436
    :cond_f
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 437
    sget-object v1, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    const-string v2, "user"

    filled-new-array {v2, p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 438
    invoke-static {p0, v2, p1, v0}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 439
    invoke-static {p0, p1, v0}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 440
    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 71
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 72
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 73
    invoke-static {p2, p1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 74
    return-object v0
.end method

.method private static copyConversation(Landroid/content/Context;)V
    .registers 7

    .line 600
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 601
    const-string v0, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0641\u0627\u0631\u063a\u0629"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 602
    return-void

    .line 604
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0645\u062d\u0627\u062f\u062b\u0629 Magic Translation\n\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 605
    sget-object v2, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 606
    const-string v4, "user"

    aget-object v5, v3, v1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    const-string v4, "\u0623\u0646\u062a: "

    goto :goto_3b

    :cond_39
    const-string v4, "\u0627\u0644\u0645\u0633\u0627\u0639\u062f: "

    :goto_3b
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v3, v3, v5

    .line 607
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 608
    goto :goto_20

    .line 609
    :cond_4c
    const-string v2, "clipboard"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 610
    const-string v3, "chat"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 611
    const-string v0, "\u2705 \u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0643\u0627\u0645\u0644\u0629"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_6a
    .catchall {:try_start_0 .. :try_end_6a} :catchall_6b

    .line 613
    goto :goto_6c

    .line 612
    :catchall_6b
    move-exception p0

    .line 614
    :goto_6c
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 66
    nop

    .line 67
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 66
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static errText(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 579
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 580
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 581
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 583
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 584
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0646\u0635\u0629 \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 586
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 587
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0646\u0635\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629"

    return-object p0

    .line 589
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 590
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u0633\u0645\u0648\u062d \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 592
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 593
    const-string p0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0646\u0635\u0629 \u0645\u0641\u0639\u0651\u0644\u0629 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646\u0635\u0629 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 595
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0631\u062f"

    return-object p0
.end method

.method public static hide()V
    .registers 2

    .line 327
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1b

    .line 328
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v1, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 331
    :cond_1b
    goto :goto_1d

    .line 330
    :catchall_1c
    move-exception v0

    .line 332
    :goto_1d
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 333
    return-void
.end method

.method private static iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 7

    .line 79
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 80
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 82
    const p1, -0x6b5c48

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 83
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 84
    const/high16 p1, 0x41300000    # 11.0f

    invoke-static {p0, p1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {p0, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 85
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 86
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 87
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 88
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    const v1, 0x2294a3b8

    invoke-virtual {p1, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 89
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 90
    new-instance p0, Lcom/mastermod/survey/ChatWindow$1;

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatWindow$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    return-object v0
.end method

.method private static newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 10

    .line 543
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v0, :cond_a

    .line 544
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 546
    :cond_a
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 547
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 548
    const v2, 0x800003

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 549
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 551
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 552
    sget-object v6, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v6, v6, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 554
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 555
    const-string v6, "\u2026"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 556
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 557
    const v6, -0x1d1710

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {p0, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v7, v8, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 559
    const v4, -0xebe3d5    # -1.96872E38f

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v4, v6, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 560
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 561
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 563
    iput v2, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 564
    invoke-virtual {v0, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 566
    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object p0, p0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/mastermod/survey/ChatWindow$13;

    invoke-direct {v0}, Lcom/mastermod/survey/ChatWindow$13;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 575
    return-object v3
.end method

.method private static post(Ljava/lang/Runnable;)V
    .registers 3

    .line 617
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 618
    return-void
.end method

.method private static regenerate(Landroid/content/Context;)V
    .registers 6

    .line 443
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 444
    const-string v0, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 445
    return-void

    .line 447
    :cond_f
    nop

    .line 448
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    :goto_18
    if-ltz v0, :cond_3a

    .line 449
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v1

    const-string v4, "user"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 450
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    .line 451
    goto :goto_3b

    .line 448
    :cond_37
    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    :cond_3a
    const/4 v0, 0x0

    .line 454
    :goto_3b
    if-nez v0, :cond_3e

    .line 455
    return-void

    .line 457
    :cond_3e
    sput-boolean v2, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 458
    invoke-static {p0, v0, v1}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 459
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .registers 18

    .line 105
    move-object/from16 v10, p0

    const/4 v11, 0x1

    :try_start_3
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_10

    .line 106
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->hide()V

    .line 108
    :cond_10
    const-string v0, "window"

    .line 109
    invoke-virtual {v10, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/view/WindowManager;

    .line 110
    if-nez v7, :cond_1c

    .line 111
    return-void

    .line 114
    :cond_1c
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 115
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 116
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v10, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 117
    invoke-static {v10, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 119
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    const v4, -0xf0e8d6

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 122
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 123
    invoke-virtual {v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 124
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v10, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 125
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v10, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v10, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v10, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v14

    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v10, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v9, v6, v13, v14, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 129
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    const/4 v13, 0x0

    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 131
    const/16 v14, 0x10

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 132
    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v10, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v4, v1, v5, v6, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 135
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 136
    invoke-virtual {v5, v11}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 137
    const v6, -0xe95cb6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 138
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 139
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v5, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 140
    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 141
    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 144
    const-string v5, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    const v5, -0x1d1710

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 146
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 147
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 148
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v6, v13, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 150
    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    const-string v1, "\ud83d\udccb"

    new-instance v6, Lcom/mastermod/survey/ChatWindow$2;

    invoke-direct {v6, v10}, Lcom/mastermod/survey/ChatWindow$2;-><init>(Landroid/content/Context;)V

    invoke-static {v10, v1, v6}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 158
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 160
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 161
    const-string v5, "\ud83d\uddd1"

    new-instance v15, Lcom/mastermod/survey/ChatWindow$3;

    invoke-direct {v15, v10}, Lcom/mastermod/survey/ChatWindow$3;-><init>(Landroid/content/Context;)V

    invoke-static {v10, v5, v15}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    invoke-static {v10, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 174
    const-string v5, "\u2715"

    new-instance v6, Lcom/mastermod/survey/ChatWindow$4;

    invoke-direct {v6}, Lcom/mastermod/survey/ChatWindow$4;-><init>()V

    invoke-static {v10, v5, v6}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v1, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v15, Landroid/widget/ScrollView;

    invoke-direct {v15, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v15, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 188
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v5, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v6, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 194
    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v10, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 195
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v10, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 196
    invoke-virtual {v9, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 200
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 201
    const/16 v4, 0x10

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 202
    const v4, -0xe5dcce

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v4, v11, v10}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 203
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v10, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v10, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v10, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v10, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v11, v12, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 205
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 206
    const-string v4, "\u0627\u0633\u0623\u0644 \u0623\u064a \u0634\u064a\u0621\u2026"

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 207
    const v4, -0x9b8b75

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 208
    const v4, -0x1d1710

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 209
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setTextSize(F)V

    .line 210
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 211
    const/4 v4, 0x4

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 212
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v10, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v10, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v10, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v10, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v11, v5, v13, v4, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 213
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    invoke-direct {v4, v12, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    const-string v4, "\u0625\u0631\u0633\u0627\u0644 \u27a4"

    const/4 v5, 0x0

    invoke-static {v10, v4, v5}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v12

    .line 217
    const v4, -0x1d1710

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    const/high16 v4, 0x41480000    # 12.5f

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 219
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 221
    invoke-virtual {v1, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v13, Landroid/view/WindowManager$LayoutParams;

    sub-int v1, v0, v8

    sub-int v3, v1, v3

    const/16 v5, 0x20

    const/4 v14, -0x3

    const/16 v4, 0x7f6

    move-object v1, v13

    move-object/from16 v16, v12

    move-object v12, v6

    move v6, v14

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 233
    const v1, 0x800033

    iput v1, v13, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 234
    const/4 v1, 0x0

    iput v1, v13, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 235
    iput v8, v13, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 236
    const/16 v1, 0x10

    iput v1, v13, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 238
    new-instance v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;-><init>(Lcom/mastermod/survey/ChatWindow$WindowManagerHolder-IA;)V

    .line 239
    iput-object v7, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    .line 240
    iput-object v9, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    .line 241
    iput-object v12, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    .line 242
    iput-object v15, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    .line 243
    iput-object v11, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->input:Landroid/widget/EditText;

    .line 245
    invoke-interface {v7, v9, v13}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    sput-object v1, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 249
    iget v12, v13, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 250
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v14

    new-instance v6, Lcom/mastermod/survey/ChatWindow$5;

    move-object v1, v6

    move-object v2, v9

    move v3, v0

    move-object v4, v13

    move-object/from16 v5, p0

    move-object v0, v6

    move v6, v8

    move-object v8, v15

    move v9, v12

    invoke-direct/range {v1 .. v9}, Lcom/mastermod/survey/ChatWindow$5;-><init>(Landroid/widget/LinearLayout;ILandroid/view/WindowManager$LayoutParams;Landroid/content/Context;ILandroid/view/WindowManager;Landroid/widget/ScrollView;I)V

    invoke-virtual {v14, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 289
    new-instance v0, Lcom/mastermod/survey/ChatWindow$6;

    invoke-direct {v0, v11, v10}, Lcom/mastermod/survey/ChatWindow$6;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V

    .line 300
    move-object/from16 v1, v16

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    new-instance v0, Lcom/mastermod/survey/ChatWindow$7;

    invoke-direct {v0, v1}, Lcom/mastermod/survey/ChatWindow$7;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 313
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_270

    .line 314
    const-string v0, "ai"

    const-string v1, "\u0623\u0647\u0644\u0627\u064b \u0628\u0643! \ud83d\udc4b\n\u0627\u0633\u0623\u0644\u0646\u064a \u0623\u064a \u0634\u064a\u0621: \u062a\u0631\u062c\u0645\u0629 \u0645\u0633\u062a\u0642\u0644\u0629\u060c \u0633\u0624\u0627\u0644 \u0639\u0627\u0645\u060c \u0643\u062a\u0627\u0628\u0629\u2026"

    const/4 v2, 0x0

    invoke-static {v10, v0, v1, v2}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_28c

    .line 316
    :cond_270
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_276
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 317
    const/4 v2, 0x0

    aget-object v3, v1, v2

    const/4 v4, 0x1

    aget-object v1, v1, v4

    invoke-static {v10, v3, v1, v2}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_28b
    .catchall {:try_start_3 .. :try_end_28b} :catchall_28d

    .line 318
    goto :goto_276

    .line 322
    :cond_28c
    :goto_28c
    goto :goto_2a9

    .line 320
    :catchall_28d
    move-exception v0

    .line 321
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062e\u0637\u0623 \u0641\u064a \u0641\u062a\u062d \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v10, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 323
    :goto_2a9
    return-void
.end method

.method private static stream(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 14

    .line 462
    sget v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    .line 463
    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    .line 464
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 466
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 467
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, p2

    .line 468
    const/4 v10, 0x0

    move v5, v10

    :goto_1d
    if-ge v5, v3, :cond_41

    .line 469
    sget-object v6, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 470
    aget-object v7, v6, v10

    const-string v8, "user"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_32

    goto :goto_34

    :cond_32
    const-string v8, "model"

    .line 471
    :goto_34
    new-instance v7, Lkotlin/Pair;

    aget-object v6, v6, v1

    invoke-direct {v7, v8, v6}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 468
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 475
    :cond_41
    :try_start_41
    const-string v3, "fast"

    const-string v7, ""

    new-instance v8, Lcom/mastermod/survey/ChatWindow$11;

    invoke-direct {v8, v0, v2, p0}, Lcom/mastermod/survey/ChatWindow$11;-><init>(ILjava/lang/StringBuilder;Landroid/widget/TextView;)V

    new-instance v9, Lcom/mastermod/survey/ChatWindow$12;

    invoke-direct {v9, v0, p0, v2, p2}, Lcom/mastermod/survey/ChatWindow$12;-><init>(ILandroid/widget/TextView;Ljava/lang/StringBuilder;Z)V

    const/4 v6, 0x0

    move-object v5, p1

    invoke-static/range {v3 .. v9}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_54
    .catchall {:try_start_41 .. :try_end_54} :catchall_55

    .line 539
    goto :goto_6e

    .line 536
    :catchall_55
    move-exception p1

    .line 537
    sput-boolean v10, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 538
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u274c \u062e\u0637\u0623: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 540
    :goto_6e
    return-void
.end method
