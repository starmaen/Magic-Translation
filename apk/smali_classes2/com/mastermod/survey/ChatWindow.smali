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

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    return-void
.end method

.method private static activeLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 327
    :try_start_0
    invoke-static {p0}, Lcom/mastermod/survey/ProviderStore;->getActive(Landroid/content/Context;)Lcom/mastermod/survey/ProviderStore$Provider;

    move-result-object p0

    .line 328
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

    .line 329
    :cond_15
    iget-boolean v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/mastermod/survey/GeminiChat;->prefModel:Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    .line 330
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

    .line 331
    :catchall_4a
    move-exception p0

    .line 332
    const-string p0, "Gemini"

    return-object p0
.end method

.method private static addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 20

    .line 339
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    sget-object v2, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v2, :cond_9

    .line 340
    return-void

    .line 342
    :cond_9
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 343
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 344
    const-string v4, "user"

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 345
    if-eqz v4, :cond_20

    const v7, 0x800005

    goto :goto_23

    :cond_20
    const v7, 0x800003

    :goto_23
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 346
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 348
    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v0, v8}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 349
    sget-object v8, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v8, v8, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 352
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 354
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

    .line 355
    const/high16 v8, 0x41800000    # 16.0f

    if-eqz v4, :cond_75

    .line 356
    const v3, -0xf020c

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 357
    const v3, -0xebacd3

    invoke-static {v3, v8, v0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_95

    .line 359
    :cond_75
    const v10, -0x1d1710

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 360
    const v10, -0xeee3d2

    invoke-static {v10, v8, v0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 361
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 362
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 363
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 364
    invoke-static {v7, v3}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 366
    :goto_95
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 368
    if-eqz v4, :cond_a0

    const v8, 0x800005

    goto :goto_a3

    :cond_a0
    const v8, 0x800003

    :goto_a3
    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 369
    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {v0, v8}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 370
    invoke-virtual {v2, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 374
    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 375
    if-eqz v4, :cond_bf

    const v8, 0x800005

    goto :goto_c2

    :cond_bf
    const v8, 0x800003

    :goto_c2
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 377
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 378
    const-string v10, "\ud83d\udccb \u0646\u0633\u062e"

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 379
    const/high16 v10, 0x41280000    # 10.5f

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 380
    invoke-virtual {v8, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 381
    const v11, -0x6b5c48

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setTextColor(I)V

    .line 382
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 383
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

    .line 384
    nop

    .line 385
    new-instance v5, Lcom/mastermod/survey/ChatWindow$7;

    invoke-direct {v5, v0, v1}, Lcom/mastermod/survey/ChatWindow$7;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 396
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    if-nez v4, :cond_14e

    .line 399
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 400
    const-string v5, "\ud83d\udd04 \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0648\u0644\u064a\u062f"

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 401
    invoke-virtual {v1, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 402
    invoke-virtual {v1, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 403
    invoke-virtual {v1, v11}, Landroid/widget/Button;->setTextColor(I)V

    .line 404
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 405
    invoke-static {v0, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v14}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v14}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v1, v5, v6, v7, v8}, Landroid/widget/Button;->setPadding(IIII)V

    .line 406
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 408
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v0, v6}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 409
    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    new-instance v5, Lcom/mastermod/survey/ChatWindow$8;

    invoke-direct {v5, v0}, Lcom/mastermod/survey/ChatWindow$8;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 418
    :cond_14e
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 420
    if-eqz v4, :cond_159

    const v5, 0x800005

    goto :goto_15c

    :cond_159
    const v5, 0x800003

    :goto_15c
    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 421
    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    if-eqz p3, :cond_173

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_173

    .line 424
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mastermod/survey/ChatWindow$9;

    invoke-direct {v1}, Lcom/mastermod/survey/ChatWindow$9;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 434
    :cond_173
    return-void
.end method

.method private static ask(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 439
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    if-eqz v0, :cond_f

    .line 440
    const-string p1, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 441
    return-void

    .line 443
    :cond_f
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 444
    sget-object v1, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    const-string v2, "user"

    filled-new-array {v2, p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 445
    invoke-static {p0, v2, p1, v0}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 446
    invoke-static {p0, p1, v0}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 447
    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 67
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 68
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 69
    invoke-static {p2, p1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 70
    return-object v0
.end method

.method private static chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 74
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 75
    const v1, 0x2294a3b8

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 76
    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 77
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result p0

    const v1, 0x6694a3b8

    invoke-virtual {v0, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 78
    return-object v0
.end method

.method private static copyConversation(Landroid/content/Context;)V
    .registers 9

    .line 609
    const-string v0, "\u0645\u062d\u0627\u062f\u062b\u0629 Magic Translation\n\n"

    :try_start_2
    sget-object v1, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_15

    .line 610
    const-string v0, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0641\u0627\u0631\u063a\u0629"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 611
    return-void

    .line 613
    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 614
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

    .line 615
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v6, v4, v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 616
    aget-object v4, v4, v2

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 619
    goto :goto_20

    .line 621
    :cond_46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 622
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

    .line 623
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

    .line 624
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 625
    goto :goto_51

    .line 626
    :cond_79
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 627
    const-string v3, "chat"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 628
    const-string v0, "\u2705 \u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0643\u0627\u0645\u0644\u0629"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_97
    .catchall {:try_start_2b .. :try_end_97} :catchall_98

    .line 630
    goto :goto_99

    .line 629
    :catchall_98
    move-exception p0

    .line 631
    :goto_99
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 62
    nop

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 62
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static errText(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 588
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 589
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 590
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 592
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 593
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0646\u0635\u0629 \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 595
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 596
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0646\u0635\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629"

    return-object p0

    .line 598
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 599
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u0633\u0645\u0648\u062d \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 601
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 602
    const-string p0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0646\u0635\u0629 \u0645\u0641\u0639\u0651\u0644\u0629 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646\u0635\u0629 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 604
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0631\u062f"

    return-object p0
.end method

.method public static hide()V
    .registers 2

    .line 317
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1b

    .line 318
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v1, v1, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 321
    :cond_1b
    goto :goto_1d

    .line 320
    :catchall_1c
    move-exception v0

    .line 322
    :goto_1d
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 323
    return-void
.end method

.method private static newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 10

    .line 552
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-nez v0, :cond_a

    .line 553
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 555
    :cond_a
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 556
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 557
    const v2, 0x800003

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 558
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 560
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 561
    sget-object v4, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v4, v4, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 563
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 564
    const-string v4, "\u2026"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 565
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 566
    const v4, -0x1d1710

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 567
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

    .line 568
    const v4, -0xeee3d2

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v4, v6, p0}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 569
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 570
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 572
    iput v2, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 573
    invoke-virtual {v0, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    sget-object p0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object p0, p0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/mastermod/survey/ChatWindow$12;

    invoke-direct {v0}, Lcom/mastermod/survey/ChatWindow$12;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 584
    return-object v3
.end method

.method private static post(Ljava/lang/Runnable;)V
    .registers 3

    .line 634
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 635
    return-void
.end method

.method private static regenerate(Landroid/content/Context;)V
    .registers 6

    .line 450
    sget-boolean v0, Lcom/mastermod/survey/ChatWindow;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 451
    const-string v0, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 452
    return-void

    .line 454
    :cond_f
    nop

    .line 455
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    :goto_18
    if-ltz v0, :cond_3a

    .line 456
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v1

    const-string v4, "user"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 457
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    .line 458
    goto :goto_3b

    .line 455
    :cond_37
    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    :cond_3a
    const/4 v0, 0x0

    .line 461
    :goto_3b
    if-nez v0, :cond_3e

    .line 462
    return-void

    .line 464
    :cond_3e
    sput-boolean v2, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 465
    invoke-static {p0, v0, v1}, Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 466
    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .registers 20

    .line 85
    move-object/from16 v1, p0

    const/4 v2, 0x1

    :try_start_3
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_10

    .line 86
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->hide()V

    .line 88
    :cond_10
    const-string v0, "window"

    .line 89
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 90
    if-nez v0, :cond_1b

    .line 91
    return-void

    .line 94
    :cond_1b
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 97
    const v5, -0x8f4ede0

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 98
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v1, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 99
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v1, v5}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    const v6, -0xdd2c12

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 100
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 101
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v1, v7}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v7}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v3, v5, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 106
    const/16 v9, 0x10

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 108
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 111
    const-string v12, "\ud83d\udcac  \u0645\u062d\u0627\u062f\u062b\u0629 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 114
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 115
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 117
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->activeLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    const v11, -0xe95cb6

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    const/high16 v12, 0x41280000    # 10.5f

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 120
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v12, v8, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 123
    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 126
    const-string v12, "\ud83d\udccb"

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 127
    invoke-virtual {v10, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 128
    invoke-virtual {v10, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 129
    const v12, -0x342a1f

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setTextColor(I)V

    .line 130
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v10, v12, v11, v9, v7}, Landroid/widget/Button;->setPadding(IIII)V

    .line 132
    new-instance v7, Lcom/mastermod/survey/ChatWindow$1;

    invoke-direct {v7, v1}, Lcom/mastermod/survey/ChatWindow$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 141
    const-string v9, "\ud83d\uddd1"

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 142
    invoke-virtual {v7, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 143
    invoke-virtual {v7, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 144
    const v9, -0xa61f5

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 145
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 146
    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v7, v9, v10, v11, v12}, Landroid/widget/Button;->setPadding(IIII)V

    .line 147
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 149
    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 150
    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v9, Lcom/mastermod/survey/ChatWindow$2;

    invoke-direct {v9, v1}, Lcom/mastermod/survey/ChatWindow$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 163
    const-string v9, "\u2715"

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 164
    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setTextSize(F)V

    .line 165
    invoke-virtual {v7, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 166
    const v9, -0x78e8f

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 167
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->chipBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 168
    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v1, v10}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v1, v10}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v7, v9, v11, v12, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 169
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 171
    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 172
    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    new-instance v9, Lcom/mastermod/survey/ChatWindow$3;

    invoke-direct {v9}, Lcom/mastermod/survey/ChatWindow$3;-><init>()V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v7, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 186
    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 187
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    new-instance v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v11, v9, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 193
    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v1, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 194
    invoke-static {v1, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 195
    invoke-virtual {v3, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 199
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 200
    const/16 v11, 0x10

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 201
    const v11, -0xeee3d2

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v11, v12, v1}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 202
    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v1, v4}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v11, v9, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 204
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 205
    const-string v9, "\u0627\u0633\u0623\u0644 \u0623\u064a \u0634\u064a\u0621\u2026 \u062a\u0631\u062c\u0645\u0629\u060c \u0633\u0624\u0627\u0644 \u0639\u0627\u0645\u060c \u0623\u0648 \u0645\u0627 \u062a\u0631\u064a\u062f \u2728"

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 206
    const v9, -0xb8aa97

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 207
    const v9, -0x1d1710

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setTextColor(I)V

    .line 208
    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 209
    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 210
    const/4 v11, 0x4

    invoke-virtual {v4, v11}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 211
    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v1, v11}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v11}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v1, v15}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v4, v12, v9, v8, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 212
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    invoke-direct {v8, v9, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 216
    const-string v9, "\u0625\u0631\u0633\u0627\u0644 \u27a4"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 217
    const/high16 v9, 0x41480000    # 12.5f

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextSize(F)V

    .line 218
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 219
    const/4 v9, -0x1

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 220
    const v9, -0xe95cb6

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v9, v11, v1}, Lcom/mastermod/survey/ChatWindow;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v1, v9}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v1, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v1, v9}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v12}, Lcom/mastermod/survey/ChatWindow;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v8, v11, v13, v9, v12}, Landroid/widget/Button;->setPadding(IIII)V

    .line 222
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v9, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v11, v2

    const-wide v13, 0x3fee147ae147ae14L    # 0.94

    mul-double/2addr v11, v13

    double-to-int v14, v11

    .line 229
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v11, v2

    const-wide v15, 0x3fe851eb851eb852L    # 0.76

    mul-double/2addr v11, v15

    double-to-int v15, v11

    .line 230
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    const/16 v17, 0x20

    const/16 v18, -0x3

    const/16 v16, 0x7f6

    move-object v13, v2

    invoke-direct/range {v13 .. v18}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 235
    const/16 v9, 0x11

    iput v9, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 238
    new-instance v9, Lcom/mastermod/survey/ChatWindow$4;

    invoke-direct {v9, v2, v0, v3}, Lcom/mastermod/survey/ChatWindow$4;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 265
    new-instance v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    const/4 v9, 0x0

    invoke-direct {v5, v9}, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;-><init>(Lcom/mastermod/survey/ChatWindow$WindowManagerHolder-IA;)V

    .line 266
    iput-object v0, v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->wm:Landroid/view/WindowManager;

    .line 267
    iput-object v3, v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->root:Landroid/widget/LinearLayout;

    .line 268
    iput-object v10, v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->messages:Landroid/widget/LinearLayout;

    .line 269
    iput-object v7, v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    .line 270
    iput-object v4, v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->input:Landroid/widget/EditText;

    .line 271
    iput-object v8, v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->send:Landroid/widget/Button;

    .line 272
    iput-object v6, v5, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->subtitle:Landroid/widget/TextView;

    .line 274
    invoke-interface {v0, v3, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    sput-object v5, Lcom/mastermod/survey/ChatWindow;->H:Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    .line 278
    new-instance v0, Lcom/mastermod/survey/ChatWindow$5;

    invoke-direct {v0, v4, v1}, Lcom/mastermod/survey/ChatWindow$5;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V

    .line 289
    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 290
    new-instance v0, Lcom/mastermod/survey/ChatWindow$6;

    invoke-direct {v0, v8}, Lcom/mastermod/survey/ChatWindow$6;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 302
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2fd

    .line 303
    const-string v0, "ai"

    .line 304
    invoke-static/range {p0 .. p0}, Lcom/mastermod/survey/ChatWindow;->activeLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0623\u0647\u0644\u0627\u064b \u0628\u0643! \ud83d\udc4b\n\u0623\u0646\u0627 \u0645\u0633\u0627\u0639\u062f Magic Translation \u2014 \u0623\u062d\u0627\u062f\u062b\u0643 \u0639\u0628\u0631 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".\n\u0627\u0633\u0623\u0644\u0646\u064a \u0623\u064a \u0634\u064a\u0621: \u062a\u0631\u062c\u0645\u0629 \u0645\u0633\u062a\u0642\u0644\u0629\u060c \u0634\u0631\u062d\u060c \u0643\u062a\u0627\u0628\u0629\u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 303
    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_319

    .line 306
    :cond_2fd
    sget-object v0, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_303
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_319

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 307
    const/4 v3, 0x0

    aget-object v4, v2, v3

    const/4 v5, 0x1

    aget-object v2, v2, v5

    invoke-static {v1, v4, v2, v3}, Lcom/mastermod/survey/ChatWindow;->addBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_318
    .catchall {:try_start_3 .. :try_end_318} :catchall_31a

    .line 308
    goto :goto_303

    .line 312
    :cond_319
    :goto_319
    goto :goto_336

    .line 310
    :catchall_31a
    move-exception v0

    .line 311
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062e\u0637\u0623 \u0641\u064a \u0641\u062a\u062d \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 313
    :goto_336
    return-void
.end method

.method private static stream(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 14

    .line 469
    sget v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/mastermod/survey/ChatWindow;->generation:I

    .line 470
    invoke-static {p0}, Lcom/mastermod/survey/ChatWindow;->newStreamingBubble(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    .line 471
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 474
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 475
    sget-object v3, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, p2

    .line 476
    const/4 v10, 0x0

    move v5, v10

    :goto_1d
    if-ge v5, v3, :cond_41

    .line 477
    sget-object v6, Lcom/mastermod/survey/ChatWindow;->HISTORY:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 478
    aget-object v7, v6, v10

    const-string v8, "user"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_32

    goto :goto_34

    :cond_32
    const-string v8, "model"

    .line 479
    :goto_34
    new-instance v7, Lkotlin/Pair;

    aget-object v6, v6, v1

    invoke-direct {v7, v8, v6}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 476
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 483
    :cond_41
    :try_start_41
    const-string v3, "fast"

    const-string v7, ""

    new-instance v8, Lcom/mastermod/survey/ChatWindow$10;

    invoke-direct {v8, v0, v2, p0}, Lcom/mastermod/survey/ChatWindow$10;-><init>(ILjava/lang/StringBuilder;Landroid/widget/TextView;)V

    new-instance v9, Lcom/mastermod/survey/ChatWindow$11;

    invoke-direct {v9, v0, p0, v2, p2}, Lcom/mastermod/survey/ChatWindow$11;-><init>(ILandroid/widget/TextView;Ljava/lang/StringBuilder;Z)V

    const/4 v6, 0x0

    move-object v5, p1

    invoke-static/range {v3 .. v9}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_54
    .catchall {:try_start_41 .. :try_end_54} :catchall_55

    .line 548
    goto :goto_6e

    .line 545
    :catchall_55
    move-exception p1

    .line 546
    sput-boolean v10, Lcom/mastermod/survey/ChatWindow;->busy:Z

    .line 547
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

    .line 549
    :goto_6e
    return-void
.end method
