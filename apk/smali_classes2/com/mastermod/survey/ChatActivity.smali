.class public final Lcom/mastermod/survey/ChatActivity;
.super Landroid/app/Activity;
.source "ChatActivity.java"


# static fields
.field private static final BG:I = -0xf0e8d6

.field private static final DIM:I = -0x9b8b75

.field private static final GRAY:I = -0x6b5c48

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


# instance fields
.field private busy:Z

.field private generation:I

.field private input:Landroid/widget/EditText;

.field private messages:Landroid/widget/LinearLayout;

.field private scroll:Landroid/widget/ScrollView;


# direct methods
.method static bridge synthetic -$$Nest$fgetgeneration(Lcom/mastermod/survey/ChatActivity;)I
    .registers 1

    iget p0, p0, Lcom/mastermod/survey/ChatActivity;->generation:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmessages(Lcom/mastermod/survey/ChatActivity;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/ChatActivity;->messages:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscroll(Lcom/mastermod/survey/ChatActivity;)Landroid/widget/ScrollView;
    .registers 1

    iget-object p0, p0, Lcom/mastermod/survey/ChatActivity;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcom/mastermod/survey/ChatActivity;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mastermod/survey/ChatActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$maddWelcome(Lcom/mastermod/survey/ChatActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->addWelcome()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcopyConversation(Lcom/mastermod/survey/ChatActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->copyConversation()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mregenerate(Lcom/mastermod/survey/ChatActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->regenerate()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscrollDown(Lcom/mastermod/survey/ChatActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->scrollDown()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendMessage(Lcom/mastermod/survey/ChatActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->sendMessage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetHISTORY()Ljava/util/List;
    .registers 1

    sget-object v0, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smerrText(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/ChatActivity;->errText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addBubble(Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 251
    const-string v0, "user"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 252
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 253
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 254
    const v2, 0x800005

    const v3, 0x800003

    if-eqz p1, :cond_19

    move v4, v2

    goto :goto_1a

    :cond_19
    move v4, v3

    :goto_1a
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 255
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 257
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 258
    iget-object v7, p0, Lcom/mastermod/survey/ChatActivity;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 261
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 263
    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v5

    invoke-virtual {v4, v8, v9, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 264
    const v5, -0x1d1710

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 265
    const/high16 v5, 0x41800000    # 16.0f

    if-eqz p1, :cond_68

    .line 266
    const v1, -0xe5dcce

    invoke-direct {p0, v1, v5}, Lcom/mastermod/survey/ChatActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_82

    .line 268
    :cond_68
    const v7, -0xebe3d5    # -1.96872E38f

    invoke-direct {p0, v7, v5}, Lcom/mastermod/survey/ChatActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 269
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 270
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 271
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 272
    invoke-static {v4, v1}, Landroid/text/util/Linkify;->addLinks(Landroid/widget/TextView;I)Z

    .line 274
    :goto_82
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 276
    if-eqz p1, :cond_8b

    move v5, v2

    goto :goto_8c

    :cond_8b
    move v5, v3

    :goto_8c
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 277
    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 278
    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 281
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 282
    if-eqz p1, :cond_a6

    move v4, v2

    goto :goto_a7

    :cond_a6
    move v4, v3

    :goto_a7
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 283
    nop

    .line 284
    new-instance v4, Lcom/mastermod/survey/ChatActivity$5;

    invoke-direct {v4, p0, p2}, Lcom/mastermod/survey/ChatActivity$5;-><init>(Lcom/mastermod/survey/ChatActivity;Ljava/lang/String;)V

    const-string p2, "\ud83d\udccb \u0646\u0633\u062e"

    invoke-direct {p0, p2, v4}, Lcom/mastermod/survey/ChatActivity;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    .line 295
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    if-nez p1, :cond_d6

    .line 297
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v4

    iput v4, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 300
    new-instance v4, Lcom/mastermod/survey/ChatActivity$6;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ChatActivity$6;-><init>(Lcom/mastermod/survey/ChatActivity;)V

    const-string v5, "\ud83d\udd04 \u0625\u0639\u0627\u062f\u0629"

    invoke-direct {p0, v5, v4}, Lcom/mastermod/survey/ChatActivity;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    :cond_d6
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 309
    if-eqz p1, :cond_de

    goto :goto_df

    :cond_de
    move v2, v3

    :goto_df
    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 310
    invoke-virtual {v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    return-void
.end method

.method private addWelcome()V
    .registers 3

    .line 230
    const-string v0, "assistant"

    const-string v1, "\u0623\u0647\u0644\u0627\u064b \u0628\u0643! \ud83d\udc4b\n\u0627\u0633\u0623\u0644\u0646\u064a \u0623\u064a \u0634\u064a\u0621: \u062a\u0631\u062c\u0645\u0629 \u0645\u0633\u062a\u0642\u0644\u0629\u060c \u0633\u0624\u0627\u0644 \u0639\u0627\u0645\u060c \u0643\u062a\u0627\u0628\u0629\u2026"

    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/ChatActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    return-void
.end method

.method private bg(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 60
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 61
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 62
    invoke-direct {p0, p2}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 63
    return-object v0
.end method

.method private buildUi()V
    .registers 15

    .line 104
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 106
    const v2, -0xf0e8d6

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 107
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 108
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 109
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 114
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 115
    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {p0, v10}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v10

    invoke-virtual {v3, v8, v9, v7, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 117
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 118
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 119
    invoke-virtual {v8, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 120
    const v9, -0xe95cb6

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 121
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 123
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 124
    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 125
    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 128
    const-string v8, "\ud83e\udd16 \u0645\u062d\u0627\u062f\u062b\u0629 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    const v8, -0x1d1710

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 130
    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 131
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 132
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v7, Lcom/mastermod/survey/ChatActivity$1;

    invoke-direct {v7, p0}, Lcom/mastermod/survey/ChatActivity$1;-><init>(Lcom/mastermod/survey/ChatActivity;)V

    const-string v10, "\ud83d\udccb"

    invoke-direct {p0, v10, v7}, Lcom/mastermod/survey/ChatActivity;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    const/high16 v10, 0x40a00000    # 5.0f

    invoke-direct {p0, v10}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 144
    new-instance v10, Lcom/mastermod/survey/ChatActivity$2;

    invoke-direct {v10, p0}, Lcom/mastermod/survey/ChatActivity$2;-><init>(Lcom/mastermod/survey/ChatActivity;)V

    const-string v13, "\ud83d\uddd1"

    invoke-direct {p0, v13, v10}, Lcom/mastermod/survey/ChatActivity;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v3, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v7, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/mastermod/survey/ChatActivity;->scroll:Landroid/widget/ScrollView;

    .line 159
    iget-object v3, p0, Lcom/mastermod/survey/ChatActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 160
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/mastermod/survey/ChatActivity;->messages:Landroid/widget/LinearLayout;

    .line 161
    iget-object v3, p0, Lcom/mastermod/survey/ChatActivity;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
    iget-object v3, p0, Lcom/mastermod/survey/ChatActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v7, p0, Lcom/mastermod/survey/ChatActivity;->messages:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v13, v10, v11}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 166
    invoke-direct {p0, v9}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 167
    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 168
    iget-object v7, p0, Lcom/mastermod/survey/ChatActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 172
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 173
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 174
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 175
    const v7, -0xe5dcce

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 176
    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v6, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 177
    invoke-direct {p0, v12}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v2

    const v7, 0x4494a3b8

    invoke-virtual {v6, v2, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 178
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 179
    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v9}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v9

    invoke-virtual {v3, v2, v6, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 181
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    .line 182
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    const-string v6, "\u0627\u0633\u0623\u0644 \u0623\u064a \u0634\u064a\u0621\u2026"

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 183
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    const v6, -0x9b8b75

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 184
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setTextColor(I)V

    .line 185
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 186
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 187
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    const/4 v7, 0x4

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 188
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v13

    invoke-direct {p0, v7}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v4

    invoke-virtual {v2, v9, v13, v7, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 189
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    const-string v2, "\u0625\u0631\u0633\u0627\u0644 \u27a4"

    invoke-direct {p0, v2, v6}, Lcom/mastermod/survey/ChatActivity;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    .line 193
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 194
    new-instance v4, Lcom/mastermod/survey/ChatActivity$3;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ChatActivity$3;-><init>(Lcom/mastermod/survey/ChatActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    iget-object v2, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    new-instance v4, Lcom/mastermod/survey/ChatActivity$4;

    invoke-direct {v4, p0}, Lcom/mastermod/survey/ChatActivity$4;-><init>(Lcom/mastermod/survey/ChatActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/ChatActivity;->setContentView(Landroid/view/View;)V

    .line 219
    sget-object v0, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1dd

    .line 220
    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->addWelcome()V

    goto :goto_1fa

    .line 222
    :cond_1dd
    sget-object v0, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 223
    aget-object v3, v2, v5

    aget-object v2, v2, v1

    invoke-direct {p0, v3, v2}, Lcom/mastermod/survey/ChatActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    goto :goto_1e3

    .line 225
    :cond_1f7
    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->scrollDown()V

    .line 227
    :goto_1fa
    return-void
.end method

.method private chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 8

    .line 67
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    const p1, -0x6b5c48

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 71
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 73
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 74
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 75
    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 76
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result p1

    const v2, 0x2294a3b8

    invoke-virtual {v1, p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 77
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 78
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 79
    if-eqz p2, :cond_58

    .line 80
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    :cond_58
    return-object v0
.end method

.method private copyConversation()V
    .registers 7

    .line 462
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 463
    const-string v0, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0641\u0627\u0631\u063a\u0629"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 464
    return-void

    .line 466
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0645\u062d\u0627\u062f\u062b\u0629 Magic Translation\n\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 467
    sget-object v2, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 468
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

    .line 469
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 470
    goto :goto_20

    .line 471
    :cond_4c
    const-string v2, "clipboard"

    invoke-virtual {p0, v2}, Lcom/mastermod/survey/ChatActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 472
    const-string v3, "chat"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 473
    const-string v0, "\u2705 \u062a\u0645 \u0646\u0633\u062e \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0643\u0627\u0645\u0644\u0629"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_6a
    .catchall {:try_start_0 .. :try_end_6a} :catchall_6b

    .line 475
    goto :goto_6c

    .line 474
    :catchall_6b
    move-exception v0

    .line 476
    :goto_6c
    return-void
.end method

.method private dp(F)I
    .registers 4

    .line 55
    nop

    .line 56
    invoke-virtual {p0}, Lcom/mastermod/survey/ChatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 55
    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private static errText(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 441
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 442
    const-string v0, "network"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 443
    const-string p0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    return-object p0

    .line 445
    :cond_f
    const-string v0, "auth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 446
    const-string p0, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u2014 \u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0645\u0646\u0635\u0629 \u0641\u064a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 448
    :cond_1a
    const-string v0, "payment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 449
    const-string p0, "\u0627\u0644\u0631\u0635\u064a\u062f \u063a\u064a\u0631 \u0643\u0627\u0641\u064d \u0641\u064a \u0627\u0644\u0645\u0646\u0635\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629"

    return-object p0

    .line 451
    :cond_25
    const-string v0, "limit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 452
    const-string p0, "\u062a\u0645 \u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u062d\u062f \u0627\u0644\u0645\u0633\u0645\u0648\u062d \u2014 \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u064b\u0627"

    return-object p0

    .line 454
    :cond_30
    const-string v0, "nokey"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 455
    const-string p0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0646\u0635\u0629 \u0645\u0641\u0639\u0651\u0644\u0629 \u2014 \u0627\u062e\u062a\u0631 \u0645\u0646\u0635\u0629 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    return-object p0

    .line 457
    :cond_3b
    const-string p0, "\u062d\u062f\u062b \u062e\u0637\u0623 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0631\u062f"

    return-object p0
.end method

.method private newStreamingBubble()Landroid/widget/TextView;
    .registers 10

    .line 405
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 406
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 407
    const v2, 0x800003

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 408
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 410
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 411
    iget-object v6, p0, Lcom/mastermod/survey/ChatActivity;->messages:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 414
    const-string v6, "\u2026"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 415
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 416
    const v6, -0x1d1710

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 417
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v6}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mastermod/survey/ChatActivity;->dp(F)I

    move-result v4

    invoke-virtual {v3, v7, v8, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 418
    const v4, -0xebe3d5    # -1.96872E38f

    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {p0, v4, v6}, Lcom/mastermod/survey/ChatActivity;->bg(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 419
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 420
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 422
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 423
    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 424
    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->scrollDown()V

    .line 425
    return-object v3
.end method

.method private regenerate()V
    .registers 6

    .line 314
    iget-boolean v0, p0, Lcom/mastermod/survey/ChatActivity;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 315
    const-string v0, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 316
    return-void

    .line 318
    :cond_f
    nop

    .line 319
    sget-object v0, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    :goto_18
    if-ltz v0, :cond_3a

    .line 320
    sget-object v3, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v3, v3, v1

    const-string v4, "user"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 321
    sget-object v3, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    .line 322
    goto :goto_3b

    .line 319
    :cond_37
    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    :cond_3a
    const/4 v0, 0x0

    .line 325
    :goto_3b
    if-nez v0, :cond_3e

    .line 326
    return-void

    .line 328
    :cond_3e
    iput-boolean v2, p0, Lcom/mastermod/survey/ChatActivity;->busy:Z

    .line 329
    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/ChatActivity;->stream(Ljava/lang/String;Z)V

    .line 330
    return-void
.end method

.method private scrollDown()V
    .registers 3

    .line 429
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mastermod/survey/ChatActivity$9;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatActivity$9;-><init>(Lcom/mastermod/survey/ChatActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 438
    return-void
.end method

.method private sendMessage()V
    .registers 6

    .line 234
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 235
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_15

    .line 236
    return-void

    .line 238
    :cond_15
    iget-boolean v1, p0, Lcom/mastermod/survey/ChatActivity;->busy:Z

    if-eqz v1, :cond_24

    .line 239
    const-string v0, "\u23f3 \u0627\u0646\u062a\u0638\u0631 \u0627\u0646\u062a\u0647\u0627\u0621 \u0627\u0644\u0631\u062f \u0627\u0644\u062d\u0627\u0644\u064a"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 240
    return-void

    .line 242
    :cond_24
    iget-object v1, p0, Lcom/mastermod/survey/ChatActivity;->input:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 243
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mastermod/survey/ChatActivity;->busy:Z

    .line 244
    sget-object v2, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    const-string v3, "user"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 245
    invoke-direct {p0, v3, v0}, Lcom/mastermod/survey/ChatActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    invoke-direct {p0, v0, v1}, Lcom/mastermod/survey/ChatActivity;->stream(Ljava/lang/String;Z)V

    .line 247
    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->scrollDown()V

    .line 248
    return-void
.end method

.method private stream(Ljava/lang/String;Z)V
    .registers 19

    .line 333
    move-object/from16 v7, p0

    iget v0, v7, Lcom/mastermod/survey/ChatActivity;->generation:I

    const/4 v1, 0x1

    add-int/lit8 v3, v0, 0x1

    iput v3, v7, Lcom/mastermod/survey/ChatActivity;->generation:I

    .line 334
    invoke-direct/range {p0 .. p0}, Lcom/mastermod/survey/ChatActivity;->newStreamingBubble()Landroid/widget/TextView;

    move-result-object v8

    .line 335
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 337
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 338
    sget-object v0, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int v0, v0, p2

    .line 339
    const/4 v15, 0x0

    move v2, v15

    :goto_21
    if-ge v2, v0, :cond_45

    .line 340
    sget-object v4, Lcom/mastermod/survey/ChatActivity;->HISTORY:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 341
    aget-object v6, v4, v15

    const-string v9, "user"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_36

    goto :goto_38

    :cond_36
    const-string v9, "model"

    .line 342
    :goto_38
    new-instance v6, Lkotlin/Pair;

    aget-object v4, v4, v1

    invoke-direct {v6, v9, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 346
    :cond_45
    :try_start_45
    const-string v9, "fast"

    const-string v13, ""

    new-instance v14, Lcom/mastermod/survey/ChatActivity$7;

    invoke-direct {v14, v7, v3, v5, v8}, Lcom/mastermod/survey/ChatActivity$7;-><init>(Lcom/mastermod/survey/ChatActivity;ILjava/lang/StringBuilder;Landroid/widget/TextView;)V

    new-instance v0, Lcom/mastermod/survey/ChatActivity$8;

    move-object v1, v0

    move-object/from16 v2, p0

    move-object v4, v8

    move/from16 v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mastermod/survey/ChatActivity$8;-><init>(Lcom/mastermod/survey/ChatActivity;ILandroid/widget/TextView;Ljava/lang/StringBuilder;Z)V
    :try_end_59
    .catchall {:try_start_45 .. :try_end_59} :catchall_64

    const/4 v12, 0x0

    move-object/from16 v11, p1

    move v1, v15

    move-object v15, v0

    :try_start_5e
    invoke-static/range {v9 .. v15}, Lcom/mastermod/survey/GeminiChat;->start(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)Lokhttp3/Call;
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_62

    .line 401
    goto :goto_82

    .line 398
    :catchall_62
    move-exception v0

    goto :goto_66

    :catchall_64
    move-exception v0

    move v1, v15

    .line 399
    :goto_66
    iput-boolean v1, v7, Lcom/mastermod/survey/ChatActivity;->busy:Z

    .line 400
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

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 402
    :goto_82
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 87
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 89
    :try_start_3
    invoke-virtual {p0}, Lcom/mastermod/survey/ChatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mastermod/survey/GeminiChat;->init(Landroid/content/Context;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    .line 91
    goto :goto_c

    .line 90
    :catchall_b
    move-exception p1

    .line 93
    :goto_c
    :try_start_c
    invoke-virtual {p0}, Lcom/mastermod/survey/ChatActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_16

    .line 95
    goto :goto_17

    .line 94
    :catchall_16
    move-exception p1

    .line 97
    :goto_17
    :try_start_17
    invoke-direct {p0}, Lcom/mastermod/survey/ChatActivity;->buildUi()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    .line 100
    goto :goto_3b

    .line 98
    :catchall_1b
    move-exception p1

    .line 99
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062e\u0637\u0623 \u0641\u064a \u0641\u062a\u062d \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629: "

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

    .line 101
    :goto_3b
    return-void
.end method
