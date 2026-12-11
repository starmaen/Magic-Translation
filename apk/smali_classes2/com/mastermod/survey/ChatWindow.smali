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
.field private static volatile H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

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

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    return-void
.end method

.method private static activeLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 377
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object p0

    .line 378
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

    .line 379
    :cond_15
    iget-boolean v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    .line 380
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

    .line 381
    :catchall_4a
    move-exception p0

    .line 382
    const-string p0, "Gemini"

    return-object p0
.end method

.method private static addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 20

    .line 389
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    sget-object v2, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v2, :cond_9

    .line 390
    return-void

    .line 392
    :cond_9
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 393
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 394
    const-string v4, "user"

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 395
    if-eqz v4, :cond_20

    const v7, 0x800005

    goto :goto_23

    :cond_20
    const v7, 0x800003

    :goto_23
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 396
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 398
    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v0, v8}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 399
    sget-object v8, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v8, v8, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 402
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 404
    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v0, v8}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v8}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v11}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v7, v10, v12, v8, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 405
    const/high16 v8, 0x41800000    # 16.0f

    if-eqz v4, :cond_75

    .line 406
    const v3, -0xf020c

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 407
    const v3, -0xebacd3

    invoke-static {v3, v8, v0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_95

    .line 409
    :cond_75
    const v10, -0x1d1710

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 410
    const v10, -0xeee3d2

    invoke-static {v10, v8, v0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 411
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 412
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 413
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 414
    invoke-static {v7, v3}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 416
    :goto_95
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 418
    if-eqz v4, :cond_a0

    const v8, 0x800005

    goto :goto_a3

    :cond_a0
    const v8, 0x800003

    :goto_a3
    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 419
    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {v0, v8}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 420
    invoke-virtual {v2, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 424
    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 425
    if-eqz v4, :cond_bf

    const v8, 0x800005

    goto :goto_c2

    :cond_bf
    const v8, 0x800003

    :goto_c2
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 427
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 428
    const-string v10, "\ud83d\udccb \u0646\u0633\u062e"

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 429
    const/high16 v10, 0x41280000    # 10.5f

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 430
    invoke-virtual {v8, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 431
    const v11, -0x6b5c48

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setTextColor(I)V

    .line 432
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 433
    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v0, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x40800000    # 4.0f

    invoke-static {v0, v14}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v14}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v8, v13, v15, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 434
    nop

    .line 435
    new-instance v5, Lcom/mastermod/survey/ChatWindow$8;

    invoke-direct {v5, v0, v1}, Lcom/mastermod/survey/ChatWindow$8;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 446
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    if-nez v4, :cond_14e

    .line 449
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 450
    const-string v5, "\ud83d\udd04 \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0648\u0644\u064a\u062f"

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 451
    invoke-virtual {v1, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 452
    invoke-virtual {v1, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 453
    invoke-virtual {v1, v11}, Landroid/widget/Button;->setTextColor(I)V

    .line 454
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 455
    invoke-static {v0, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v14}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v14}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v1, v5, v6, v7, v8}, Landroid/widget/Button;->setPadding(IIII)V

    .line 456
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 458
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v0, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 459
    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    new-instance v5, Lcom/mastermod/survey/ChatWindow$9;

    invoke-direct {v5, v0}, Lcom/mastermod/survey/ChatWindow$9;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 468
    :cond_14e
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 470
    if-eqz v4, :cond_159

    const v5, 0x800005

    goto :goto_15c

    :cond_159
    const v5, 0x800003

    :goto_15c
    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 471
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 473
    if-eqz p3, :cond_173

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_173

    .line 474
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mastermod/survey/ChatWindow$10;

    invoke-direct {v1}, Lcom/mastermod/survey/ChatWindow$10;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 484
    :cond_173
    return-void
.end method

.method private static ask(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 489
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    if-eqz v0, :cond_f

    .line 490
    const-string p1, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 491
    return-void

    .line 493
    :cond_f
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 494
    sget-object v1, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    const-string v2, "user"

    filled-new-array {v2, p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 495
    invoke-static {p0, v2, p1, v0}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 496
    invoke-static {p0, p1, v0}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 497
    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 68
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 69
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 70
    invoke-static {p2, p1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 71
    return-object v0
.end method

.method private static chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 75
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 76
    const v1, 0x2294a3b8

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 77
    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 78
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    const v1, 0x6694a3b8

    invoke-virtual {v0, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 79
    return-object v0
.end method

.method private static copyConversation(Landroid/content/Context;)V
    .registers 9

    .line 659
    const-string v0, "\u0645\u062d\u0627\u062f\u062b\u0629 Magic Translation\n\n"

    :try_start_2
    sget-object v1, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_15

    .line 660
    const-string v0, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0641\u0627\u0631\u063a\u0629"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 661
    return-void

    .line 663
    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 664
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_20
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_98

    const-string v5, "user"

    const/4 v6, 0x1

    const-string v7, "\u0623\u0646\u062a: "

    if-eqz v4, :cond_46

    :try_start_2b
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 665
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v6, v4, v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 666
    aget-object v4, v4, v2

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 669
    goto :goto_20

    .line 671
    :cond_46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 672
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_51
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_79

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 673
    aget-object v4, v3, v2

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_67

    move-object v4, v7

    goto :goto_69

    :cond_67
    const-string v4, "\u0627\u0644\u0645\u0633\u0627\u0639\u062f: "

    :goto_69
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v3, v3, v6

    .line 674
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 675
    goto :goto_51

    .line 676
    :cond_79
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 677
    const-string v3, "chat"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 678
    const-string v0, "\u2705 \u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0643\u0627\u0645\u0644\u0629"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_97
    .catchall {:try_start_2b .. :try_end_97} :catchall_98

    .line 680
    goto :goto_99

    .line 679
    :catchall_98
    move-exception p0

    .line 681
    :goto_99
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 63
    nop

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 63
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static errText(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 638
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 639
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 640
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 642
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 643
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0646\u0635\u0629 \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 645
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 646
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0646\u0635\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629"

    return-object p0

    .line 648
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 649
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u0633\u0645\u0648\u062d \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 651
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 652
    const-string p0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0646\u0635\u0629 \u0645\u0641\u0639\u0651\u0644\u0629 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646\u0635\u0629 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 654
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0631\u062f"

    return-object p0
.end method

.method public static hide()V
    .registers 2

    .line 367
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1b

    .line 368
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v1, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 371
    :cond_1b
    goto :goto_1d

    .line 370
    :catchall_1c
    move-exception v0

    .line 372
    :goto_1d
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 373
    return-void
.end method

.method private static newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 10

    .line 602
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v0, :cond_a

    .line 603
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 605
    :cond_a
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 606
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 607
    const v2, 0x800003

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 608
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 610
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 611
    sget-object v4, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v4, v4, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 614
    const-string v4, "\u2026"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 615
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 616
    const v4, -0x1d1710

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 617
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {p0, v7}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v7}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v3, v6, v8, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 618
    const v4, -0xeee3d2

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v4, v6, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 619
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 620
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 622
    iput v2, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 623
    invoke-virtual {v0, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 625
    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object p0, p0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/mastermod/survey/ChatWindow$13;

    invoke-direct {v0}, Lcom/mastermod/survey/ChatWindow$13;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 634
    return-object v3
.end method

.method private static post(Ljava/lang/Runnable;)V
    .registers 3

    .line 684
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 685
    return-void
.end method

.method private static regenerate(Landroid/content/Context;)V
    .registers 6

    .line 500
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 501
    const-string v0, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 502
    return-void

    .line 504
    :cond_f
    nop

    .line 505
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    :goto_18
    if-ltz v0, :cond_3a

    .line 506
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v1

    const-string v4, "user"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 507
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    .line 508
    goto :goto_3b

    .line 505
    :cond_37
    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    :cond_3a
    const/4 v0, 0x0

    .line 511
    :goto_3b
    if-nez v0, :cond_3e

    .line 512
    return-void

    .line 514
    :cond_3e
    sput-boolean v2, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 515
    invoke-static {p0, v0, v1}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 516
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .registers 23

    .line 86
    move-object/from16 v7, p0

    const/4 v8, 0x1

    :try_start_3
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_10

    .line 87
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->hide()V

    .line 89
    :cond_10
    const-string v0, "window"

    .line 90
    invoke-virtual {v7, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/view/WindowManager;

    .line 91
    if-nez v5, :cond_1c

    .line 92
    return-void

    .line 95
    :cond_1c
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 96
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 98
    const v1, -0x8f4ede0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 99
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v7, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 100
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v7, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    const v3, -0xdd2c12

    invoke-virtual {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 101
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 102
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v7, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v7, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v2, v1, v6, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 105
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    const/16 v6, 0x10

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 109
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 111
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 112
    const-string v12, "\ud83d\udcac  \u0645\u062d\u0627\u062f\u062b\u0629 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 115
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->activeLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    const v11, -0xe95cb6

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    const/high16 v12, 0x41280000    # 10.5f

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 121
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v12, v9, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 124
    invoke-virtual {v1, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 127
    const-string v12, "\ud83d\udccb"

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 128
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 129
    invoke-virtual {v10, v9}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 130
    const v12, -0x342a1f

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setTextColor(I)V

    .line 131
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 132
    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v10, v12, v11, v6, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 133
    new-instance v4, Lcom/mastermod/survey/ChatWindow$1;

    invoke-direct {v4, v7}, Lcom/mastermod/survey/ChatWindow$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 142
    const-string v6, "\ud83d\uddd1"

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 143
    invoke-virtual {v4, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 144
    invoke-virtual {v4, v9}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 145
    const v6, -0xa61f5

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 146
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 147
    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v6, v10, v11, v12}, Landroid/widget/Button;->setPadding(IIII)V

    .line 148
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 150
    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 151
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v6, Lcom/mastermod/survey/ChatWindow$2;

    invoke-direct {v6, v7}, Lcom/mastermod/survey/ChatWindow$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 164
    const-string v6, "\u2715"

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 165
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 166
    invoke-virtual {v4, v9}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 167
    const v6, -0x78e8f

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 168
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 169
    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v7, v10}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v7, v10}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v4, v6, v11, v12, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 170
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 172
    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 173
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v6, Lcom/mastermod/survey/ChatWindow$3;

    invoke-direct {v6}, Lcom/mastermod/survey/ChatWindow$3;-><init>()V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v4, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 188
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    new-instance v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v11, v6, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v10, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 194
    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v7, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 195
    invoke-static {v7, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 196
    invoke-virtual {v2, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 200
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 201
    const/16 v11, 0x10

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 202
    const v11, -0xeee3d2

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v11, v12, v7}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 203
    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v7, v0}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v8, v11, v6, v15, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 205
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 206
    const-string v6, "\u0627\u0633\u0623\u0644 \u0623\u064a \u0634\u064a\u0621\u2026 \u062a\u0631\u062c\u0645\u0629\u060c \u0633\u0624\u0627\u0644 \u0639\u0627\u0645\u060c \u0623\u0648 \u0645\u0627 \u062a\u0631\u064a\u062f \u2728"

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 207
    const v6, -0xb8aa97

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 208
    const v6, -0x1d1710

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setTextColor(I)V

    .line 209
    invoke-virtual {v0, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 210
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 211
    const/4 v11, 0x4

    invoke-virtual {v0, v11}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 212
    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v7, v11}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v11}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v7, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v0, v12, v6, v9, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 213
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    invoke-direct {v6, v9, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 217
    const-string v6, "\u0625\u0631\u0633\u0627\u0644 \u27a4"

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 218
    const/high16 v6, 0x41480000    # 12.5f

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 219
    const/4 v6, 0x0

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 220
    const/4 v6, -0x1

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 221
    const v6, -0xe95cb6

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v6, v11, v7}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v7, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v7, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v7, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v9, v11, v13, v6, v12}, Landroid/widget/Button;->setPadding(IIII)V

    .line 223
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v6, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v11, v6

    const-wide v13, 0x3fee147ae147ae14L    # 0.94

    mul-double/2addr v11, v13

    double-to-int v6, v11

    .line 230
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v11, v8

    const-wide v13, 0x3fe851eb851eb852L    # 0.76

    mul-double/2addr v11, v13

    double-to-int v8, v11

    .line 231
    new-instance v11, Landroid/view/WindowManager$LayoutParams;

    const/16 v20, 0x20

    const/16 v21, -0x3

    const/16 v19, 0x7f6

    move-object/from16 v16, v11

    move/from16 v17, v6

    move/from16 v18, v8

    invoke-direct/range {v16 .. v21}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 236
    const/16 v6, 0x11

    iput v6, v11, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 237
    const/16 v6, 0x10

    iput v6, v11, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 240
    new-instance v6, Lcom/mastermod/survey/ChatWindow$4;

    invoke-direct {v6, v11, v5, v2}, Lcom/mastermod/survey/ChatWindow$4;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 267
    new-instance v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    const/4 v6, 0x0

    invoke-direct {v1, v6}, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;-><init>(Lcom/mastermod/survey/ChatWindow$WindowManagerHolder-IA;)V

    .line 268
    iput-object v5, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    .line 269
    iput-object v2, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    .line 270
    iput-object v10, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    .line 271
    iput-object v4, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    .line 272
    iput-object v0, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->input:Landroid/widget/EditText;

    .line 273
    iput-object v9, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->send:Landroid/widget/Button;

    .line 274
    iput-object v3, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->subtitle:Landroid/widget/TextView;

    .line 276
    invoke-interface {v5, v2, v11}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    sput-object v1, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 280
    nop

    .line 281
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v10

    new-instance v12, Lcom/mastermod/survey/ChatWindow$5;

    move-object v1, v12

    move-object/from16 v3, p0

    move-object v4, v11

    move v6, v8

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/ChatWindow$5;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;I)V

    invoke-virtual {v10, v12}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 328
    new-instance v1, Lcom/mastermod/survey/ChatWindow$6;

    invoke-direct {v1, v0, v7}, Lcom/mastermod/survey/ChatWindow$6;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V

    .line 339
    invoke-virtual {v9, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 340
    new-instance v1, Lcom/mastermod/survey/ChatWindow$7;

    invoke-direct {v1, v9}, Lcom/mastermod/survey/ChatWindow$7;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 352
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_319

    .line 353
    const-string v0, "ai"

    .line 354
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->activeLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0623\u0647\u0644\u0627\u064b \u0628\u0643! \ud83d\udc4b\n\u0623\u0646\u0627 \u0645\u0633\u0627\u0639\u062f Magic Translation \u2014 \u0623\u062d\u0627\u062f\u062b\u0643 \u0639\u0628\u0631 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".\n\u0627\u0633\u0623\u0644\u0646\u064a \u0623\u064a \u0634\u064a\u0621: \u062a\u0631\u062c\u0645\u0629 \u0645\u0633\u062a\u0642\u0644\u0629\u060c \u0634\u0631\u062d\u060c \u0643\u062a\u0627\u0628\u0629\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 353
    const/4 v2, 0x0

    invoke-static {v7, v0, v1, v2}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_335

    .line 356
    :cond_319
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_335

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 357
    const/4 v2, 0x0

    aget-object v3, v1, v2

    const/4 v4, 0x1

    aget-object v1, v1, v4

    invoke-static {v7, v3, v1, v2}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_334
    .catchall {:try_start_3 .. :try_end_334} :catchall_336

    .line 358
    goto :goto_31f

    .line 362
    :cond_335
    :goto_335
    goto :goto_352

    .line 360
    :catchall_336
    move-exception v0

    .line 361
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

    invoke-static {v7, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 363
    :goto_352
    return-void
.end method

.method private static stream(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 14

    .line 519
    sget v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    .line 520
    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    .line 521
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 524
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 525
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, p2

    .line 526
    const/4 v10, 0x0

    move v5, v10

    :goto_1d
    if-ge v5, v3, :cond_41

    .line 527
    sget-object v6, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 528
    aget-object v7, v6, v10

    const-string v8, "user"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_32

    goto :goto_34

    :cond_32
    const-string v8, "model"

    .line 529
    :goto_34
    new-instance v7, Lkotlin/Pair;

    aget-object v6, v6, v1

    invoke-direct {v7, v8, v6}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 526
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 533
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

    .line 598
    goto :goto_6e

    .line 595
    :catchall_55
    move-exception p1

    .line 596
    sput-boolean v10, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 597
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

    .line 599
    :goto_6e
    return-void
.end method
