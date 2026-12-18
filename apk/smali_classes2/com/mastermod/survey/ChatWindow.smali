.class public final Lcom/mastermod/survey/ChatWindow;
.super Ljava/lang/Object;
.source "ChatWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/ChatWindow$InsetSink;,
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

    .line 441
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object p0

    .line 442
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

    .line 443
    :cond_15
    iget-boolean v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    .line 444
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

    .line 445
    :catchall_4a
    move-exception p0

    .line 446
    const-string p0, "Gemini"

    return-object p0
.end method

.method private static addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 14

    .line 453
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v0, :cond_5

    .line 454
    return-void

    .line 456
    :cond_5
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 457
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 458
    const-string v2, "user"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 459
    const v2, 0x800005

    const v3, 0x800003

    if-eqz p1, :cond_1e

    move v4, v2

    goto :goto_1f

    :cond_1e
    move v4, v3

    :goto_1f
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 460
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 462
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 463
    sget-object v7, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v7, v7, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 466
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 467
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 468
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

    .line 469
    const v5, -0x1d1710

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 470
    const/high16 v5, 0x41800000    # 16.0f

    if-eqz p1, :cond_6f

    .line 471
    const v1, -0xe5dcce

    invoke-static {v1, v5, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_89

    .line 473
    :cond_6f
    const v7, -0xebe3d5    # -1.96872E38f

    invoke-static {v7, v5, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 474
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 475
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 476
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 477
    invoke-static {v4, v1}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 479
    :goto_89
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 481
    if-eqz p1, :cond_92

    move v5, v2

    goto :goto_93

    :cond_92
    move v5, v3

    :goto_93
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 482
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 483
    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 486
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 487
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 488
    if-eqz p1, :cond_ad

    move v4, v2

    goto :goto_ae

    :cond_ad
    move v4, v3

    :goto_ae
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 490
    nop

    .line 491
    new-instance v4, Lcom/mastermod/survey/ChatWindow$11;

    invoke-direct {v4, p0, p2}, Lcom/mastermod/survey/ChatWindow$11;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string p2, "\ud83d\udccb \u0646\u0633\u062e"

    invoke-static {p0, p2, v4}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 503
    if-nez p1, :cond_dd

    .line 504
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 506
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 507
    new-instance v4, Lcom/mastermod/survey/ChatWindow$12;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ChatWindow$12;-><init>(Landroid/content/Context;)V

    const-string v5, "\ud83d\udd04 \u0625\u0639\u0627\u062f\u0629"

    invoke-static {p0, v5, v4}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v1, p0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    :cond_dd
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 517
    if-eqz p1, :cond_e5

    goto :goto_e6

    :cond_e5
    move v2, v3

    :goto_e6
    iput v2, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 518
    invoke-virtual {v0, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    if-eqz p3, :cond_fd

    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz p0, :cond_fd

    .line 521
    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object p0, p0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance p1, Lcom/mastermod/survey/ChatWindow$13;

    invoke-direct {p1}, Lcom/mastermod/survey/ChatWindow$13;-><init>()V

    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 531
    :cond_fd
    return-void
.end method

.method private static ask(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 536
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    if-eqz v0, :cond_f

    .line 537
    const-string p1, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 538
    return-void

    .line 540
    :cond_f
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 541
    sget-object v1, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    const-string v2, "user"

    filled-new-array {v2, p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 542
    invoke-static {p0, v2, p1, v0}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 543
    invoke-static {p0, p1, v0}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 544
    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 133
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 134
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 135
    invoke-static {p2, p1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 136
    return-object v0
.end method

.method private static copyConversation(Landroid/content/Context;)V
    .registers 7

    .line 704
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 705
    const-string v0, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0641\u0627\u0631\u063a\u0629"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 706
    return-void

    .line 708
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0645\u062d\u0627\u062f\u062b\u0629 Magic Translation\n\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 709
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

    .line 710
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

    .line 711
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    goto :goto_20

    .line 713
    :cond_4c
    const-string v2, "clipboard"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 714
    const-string v3, "chat"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 715
    const-string v0, "\u2705 \u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0643\u0627\u0645\u0644\u0629"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_6a
    .catchall {:try_start_0 .. :try_end_6a} :catchall_6b

    .line 717
    goto :goto_6c

    .line 716
    :catchall_6b
    move-exception p0

    .line 718
    :goto_6c
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 128
    nop

    .line 129
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 128
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static errText(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 683
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 684
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 685
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 687
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 688
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0646\u0635\u0629 \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 690
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 691
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0646\u0635\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629"

    return-object p0

    .line 693
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 694
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u0633\u0645\u0648\u062d \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 696
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 697
    const-string p0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0646\u0635\u0629 \u0645\u0641\u0639\u0651\u0644\u0629 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646\u0635\u0629 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 699
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0631\u062f"

    return-object p0
.end method

.method public static hide()V
    .registers 2

    .line 431
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1b

    .line 432
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v1, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 435
    :cond_1b
    goto :goto_1d

    .line 434
    :catchall_1c
    move-exception v0

    .line 436
    :goto_1d
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 437
    return-void
.end method

.method private static iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 7

    .line 141
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 142
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 144
    const p1, -0x6b5c48

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 146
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

    .line 147
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 148
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 149
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 150
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    const v1, 0x2294a3b8

    invoke-virtual {p1, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 151
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 152
    new-instance p0, Lcom/mastermod/survey/ChatWindow$2;

    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatWindow$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    return-object v0
.end method

.method private static newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 10

    .line 647
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v0, :cond_a

    .line 648
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 650
    :cond_a
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 651
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 652
    const v2, 0x800003

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 653
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 655
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 656
    sget-object v6, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v6, v6, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 659
    const-string v6, "\u2026"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 660
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 661
    const v6, -0x1d1710

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 662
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

    .line 663
    const v4, -0xebe3d5    # -1.96872E38f

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v4, v6, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 664
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 665
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 667
    iput v2, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 668
    invoke-virtual {v0, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 670
    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object p0, p0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/mastermod/survey/ChatWindow$16;

    invoke-direct {v0}, Lcom/mastermod/survey/ChatWindow$16;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 679
    return-object v3
.end method

.method private static post(Ljava/lang/Runnable;)V
    .registers 3

    .line 721
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 722
    return-void
.end method

.method private static realSize(Landroid/view/WindowManager;)[I
    .registers 7

    .line 71
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 73
    :try_start_5
    const-class v1, Landroid/view/Display;

    const-string v2, "getRealSize"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/graphics/Point;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 74
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 75
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_21

    .line 84
    goto :goto_38

    .line 76
    :catchall_21
    move-exception v1

    .line 78
    :try_start_22
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 79
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 80
    iget p0, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p0, v0, Landroid/graphics/Point;->x:I

    .line 81
    iget p0, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p0, v0, Landroid/graphics/Point;->y:I
    :try_end_36
    .catchall {:try_start_22 .. :try_end_36} :catchall_37

    .line 83
    goto :goto_38

    .line 82
    :catchall_37
    move-exception p0

    .line 85
    :goto_38
    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0
.end method

.method private static regenerate(Landroid/content/Context;)V
    .registers 6

    .line 547
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 548
    const-string v0, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 549
    return-void

    .line 551
    :cond_f
    nop

    .line 552
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    :goto_18
    if-ltz v0, :cond_3a

    .line 553
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v1

    const-string v4, "user"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 554
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    .line 555
    goto :goto_3b

    .line 552
    :cond_37
    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    :cond_3a
    const/4 v0, 0x0

    .line 558
    :goto_3b
    if-nez v0, :cond_3e

    .line 559
    return-void

    .line 561
    :cond_3e
    sput-boolean v2, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 562
    invoke-static {p0, v0, v1}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 563
    return-void
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 6

    .line 118
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 119
    if-lez p1, :cond_17

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_18

    return p0

    .line 123
    :cond_17
    goto :goto_19

    .line 122
    :catchall_18
    move-exception p0

    .line 124
    :goto_19
    return p2
.end method

.method public static show(Landroid/content/Context;)V
    .registers 26

    .line 167
    move-object/from16 v11, p0

    const/4 v12, 0x1

    :try_start_3
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_10

    .line 168
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->hide()V

    .line 170
    :cond_10
    const-string v0, "window"

    .line 171
    invoke-virtual {v11, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/view/WindowManager;

    .line 172
    if-nez v10, :cond_1c

    .line 173
    return-void

    .line 177
    :cond_1c
    invoke-static {v10}, Lcom/mastermod/survey/ChatWindow;->realSize(Landroid/view/WindowManager;)[I

    move-result-object v0

    .line 178
    const/4 v13, 0x0

    aget v7, v0, v13

    .line 179
    aget v0, v0, v12

    .line 180
    const-string v1, "status_bar_height"

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v11, v1, v2}, Lcom/mastermod/survey/ChatWindow;->resId(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 181
    const-string v2, "navigation_bar_height"

    invoke-static {v11, v2, v13}, Lcom/mastermod/survey/ChatWindow;->resId(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 182
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int v3, v0, v3

    .line 181
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 183
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    add-int v8, v1, v3

    .line 184
    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 185
    add-int v15, v14, v9

    .line 187
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    const v1, -0xf0e8d6

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 190
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 191
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 192
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v11, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 193
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 194
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v11, v3}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v11, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v11, v3}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v11, v3}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v4, v1, v2, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 197
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 198
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 199
    const/16 v12, 0x10

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 200
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v11, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v4, v12, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 202
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 203
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 204
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 205
    const v5, -0xe95cb6

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 206
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 207
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v11, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v11, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v4, v12, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 208
    invoke-static {v11, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 209
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 212
    const-string v3, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    const v3, -0x1d1710

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 214
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 215
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 216
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v4, v13, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 218
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    const-string v2, "\ud83d\udccb"

    new-instance v4, Lcom/mastermod/survey/ChatWindow$3;

    invoke-direct {v4, v11}, Lcom/mastermod/survey/ChatWindow$3;-><init>(Landroid/content/Context;)V

    invoke-static {v11, v2, v4}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v11, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 229
    const-string v3, "\ud83d\uddd1"

    new-instance v5, Lcom/mastermod/survey/ChatWindow$4;

    invoke-direct {v5, v11}, Lcom/mastermod/survey/ChatWindow$4;-><init>(Landroid/content/Context;)V

    invoke-static {v11, v3, v5}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 241
    invoke-static {v11, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 242
    const-string v3, "\u2715"

    new-instance v4, Lcom/mastermod/survey/ChatWindow$5;

    invoke-direct {v4}, Lcom/mastermod/survey/ChatWindow$5;-><init>()V

    invoke-static {v11, v3, v4}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v11}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 255
    invoke-virtual {v5, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 256
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 257
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 258
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v3, v12}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 262
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 263
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 264
    invoke-virtual {v6, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 268
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 269
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 270
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 271
    const v3, -0xe5dcce

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 272
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v11, v3}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 273
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v11, v3}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    const v3, 0x4494a3b8

    invoke-virtual {v2, v12, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 274
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 275
    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 276
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v11, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v3, v13, v12, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 278
    new-instance v12, Landroid/widget/EditText;

    invoke-direct {v12, v11}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 279
    const-string v2, "\u0627\u0633\u0623\u0644 \u0623\u064a \u0634\u064a\u0621\u2026"

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 280
    const v2, -0x9b8b75

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 281
    const v2, -0x1d1710

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 282
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 283
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 284
    const/4 v2, 0x4

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 285
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v11, v2}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v11, v13}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v11, v13}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v13

    move-object/from16 v19, v4

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v11, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v12, v3, v2, v13, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 286
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v13, 0x0

    invoke-direct {v2, v13, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    const-string v2, "\u0625\u0631\u0633\u0627\u0644 \u27a4"

    const/4 v3, 0x0

    invoke-static {v11, v2, v3}, Lcom/mastermod/survey/ChatWindow;->iconChip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v13

    .line 290
    const v2, -0x1d1710

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 291
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 292
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 294
    invoke-virtual {v1, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    sub-int v1, v0, v8

    sub-int v3, v1, v15

    const/16 v17, 0x20

    const/16 v20, -0x3

    const/16 v21, 0x7f6

    move-object v1, v4

    move v2, v7

    move-object/from16 v23, v4

    move-object/from16 v22, v19

    move/from16 v4, v21

    move-object/from16 v24, v5

    move/from16 v5, v17

    move-object/from16 v17, v13

    move-object v13, v6

    move/from16 v6, v20

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 306
    const v1, 0x800033

    move-object/from16 v4, v23

    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 307
    const/4 v1, 0x0

    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 308
    iput v8, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 309
    const/16 v1, 0x10

    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 311
    new-instance v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;-><init>(Lcom/mastermod/survey/ChatWindow$WindowManagerHolder-IA;)V

    .line 312
    iput-object v10, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    .line 313
    iput-object v13, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    .line 314
    move-object/from16 v2, v22

    iput-object v2, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    .line 315
    move-object/from16 v6, v24

    iput-object v6, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    .line 316
    iput-object v12, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->input:Landroid/widget/EditText;

    .line 318
    invoke-interface {v10, v13, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 319
    sput-object v1, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 322
    nop

    .line 326
    const/4 v1, 0x1

    new-array v5, v1, [Ljava/lang/Runnable;

    .line 327
    filled-new-array {v15}, [I

    move-result-object v15

    .line 328
    new-instance v16, Lcom/mastermod/survey/ChatWindow$6;
    :try_end_29b
    .catchall {:try_start_3 .. :try_end_29b} :catchall_315

    move-object/from16 v1, v16

    move-object v2, v13

    move-object v3, v15

    move-object v11, v5

    move v5, v8

    move-object v8, v6

    move v6, v7

    move-object/from16 v7, p0

    move-object/from16 v18, v12

    move-object v12, v8

    move v8, v0

    :try_start_2a9
    invoke-direct/range {v1 .. v10}, Lcom/mastermod/survey/ChatWindow$6;-><init>(Landroid/widget/LinearLayout;[ILandroid/view/WindowManager$LayoutParams;IILandroid/content/Context;IILandroid/view/WindowManager;)V

    const/4 v1, 0x0

    aput-object v16, v11, v1

    .line 348
    new-instance v1, Lcom/mastermod/survey/ChatWindow$7;

    invoke-direct {v1, v15, v14, v11, v12}, Lcom/mastermod/survey/ChatWindow$7;-><init>([II[Ljava/lang/Runnable;Landroid/widget/ScrollView;)V

    invoke-static {v13, v1}, Lcom/mastermod/survey/ChatWindow;->watchInsets(Landroid/view/View;Lcom/mastermod/survey/ChatWindow$InsetSink;)V

    .line 366
    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v8

    new-instance v9, Lcom/mastermod/survey/ChatWindow$8;

    move-object v1, v9

    move-object v2, v13

    move-object/from16 v3, p0

    move v4, v0

    move v5, v14

    move-object v6, v15

    move-object v7, v11

    invoke-direct/range {v1 .. v7}, Lcom/mastermod/survey/ChatWindow$8;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;II[I[Ljava/lang/Runnable;)V

    invoke-virtual {v8, v9}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 393
    new-instance v0, Lcom/mastermod/survey/ChatWindow$9;
    :try_end_2cd
    .catchall {:try_start_2a9 .. :try_end_2cd} :catchall_311

    move-object/from16 v1, p0

    move-object/from16 v2, v18

    :try_start_2d1
    invoke-direct {v0, v2, v1}, Lcom/mastermod/survey/ChatWindow$9;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V

    .line 404
    move-object/from16 v3, v17

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 405
    new-instance v0, Lcom/mastermod/survey/ChatWindow$10;

    invoke-direct {v0, v3}, Lcom/mastermod/survey/ChatWindow$10;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 417
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f2

    .line 418
    const-string v0, "ai"

    const-string v2, "\u0623\u0647\u0644\u0627\u064b \u0628\u0643! \ud83d\udc4b\n\u0627\u0633\u0623\u0644\u0646\u064a \u0623\u064a \u0634\u064a\u0621: \u062a\u0631\u062c\u0645\u0629 \u0645\u0633\u062a\u0642\u0644\u0629\u060c \u0633\u0624\u0627\u0644 \u0639\u0627\u0645\u060c \u0643\u062a\u0627\u0628\u0629\u2026"

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_30e

    .line 420
    :cond_2f2
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2f8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 421
    const/4 v3, 0x0

    aget-object v4, v2, v3

    const/4 v5, 0x1

    aget-object v2, v2, v5

    invoke-static {v1, v4, v2, v3}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_30d
    .catchall {:try_start_2d1 .. :try_end_30d} :catchall_30f

    .line 422
    goto :goto_2f8

    .line 426
    :cond_30e
    :goto_30e
    goto :goto_336

    .line 424
    :catchall_30f
    move-exception v0

    goto :goto_317

    :catchall_311
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_317

    :catchall_315
    move-exception v0

    move-object v1, v11

    .line 425
    :goto_317
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062e\u0637\u0623 \u0641\u064a \u0641\u062a\u062d \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 427
    :goto_336
    return-void
.end method

.method private static stream(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 14

    .line 566
    sget v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    .line 567
    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    .line 568
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 570
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 571
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, p2

    .line 572
    const/4 v10, 0x0

    move v5, v10

    :goto_1d
    if-ge v5, v3, :cond_41

    .line 573
    sget-object v6, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 574
    aget-object v7, v6, v10

    const-string v8, "user"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_32

    goto :goto_34

    :cond_32
    const-string v8, "model"

    .line 575
    :goto_34
    new-instance v7, Lkotlin/Pair;

    aget-object v6, v6, v1

    invoke-direct {v7, v8, v6}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 572
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 579
    :cond_41
    :try_start_41
    const-string v3, "fast"

    const-string v7, ""

    new-instance v8, Lcom/mastermod/survey/ChatWindow$14;

    invoke-direct {v8, v0, v2, p0}, Lcom/mastermod/survey/ChatWindow$14;-><init>(ILjava/lang/StringBuilder;Landroid/widget/TextView;)V

    new-instance v9, Lcom/mastermod/survey/ChatWindow$15;

    invoke-direct {v9, v0, p0, v2, p2}, Lcom/mastermod/survey/ChatWindow$15;-><init>(ILandroid/widget/TextView;Ljava/lang/StringBuilder;Z)V

    const/4 v6, 0x0

    move-object v5, p1

    invoke-static/range {v3 .. v9}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_54
    .catchall {:try_start_41 .. :try_end_54} :catchall_55

    .line 643
    goto :goto_72

    .line 640
    :catchall_55
    move-exception p1

    .line 641
    sput-boolean v10, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 642
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u274c \u062e\u0637\u0623: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 644
    :goto_72
    return-void
.end method

.method private static watchInsets(Landroid/view/View;Lcom/mastermod/survey/ChatWindow$InsetSink;)V
    .registers 8

    .line 91
    :try_start_0
    const-string v0, "android.view.View$OnApplyWindowInsetsListener"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 92
    nop

    .line 93
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    new-instance v5, Lcom/mastermod/survey/ChatWindow$1;

    invoke-direct {v5, p1}, Lcom/mastermod/survey/ChatWindow$1;-><init>(Lcom/mastermod/survey/ChatWindow$InsetSink;)V

    .line 92
    invoke-static {v1, v3, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 111
    const-class v1, Landroid/view/View;

    const-string v3, "setOnApplyWindowInsetsListener"

    new-array v2, v2, [Ljava/lang/Class;

    aput-object v0, v2, v4

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    .line 113
    goto :goto_2f

    .line 112
    :catchall_2e
    move-exception p0

    .line 114
    :goto_2f
    return-void
.end method
