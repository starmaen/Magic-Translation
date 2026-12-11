.class public final Lcom/mastermod/survey/EdgeStripHelper;
.super Ljava/lang/Object;
.source "EdgeStripHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mastermod/survey/EdgeStripHelper$Listener;
    }
.end annotation


# static fields
.field private static volatile ballView:Landroid/view/View;

.field private static volatile strip:Landroid/view/View;

.field private static volatile stripEdge:I

.field private static volatile wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$smmaybeSnap()V
    .registers 0

    invoke-static {}, Lcom/mastermod/survey/EdgeStripHelper;->maybeSnap()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smunSnap(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/mastermod/survey/EdgeStripHelper;->unSnap(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 22
    const/4 v0, -0x1

    sput v0, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 28
    nop

    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 28
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static maybeSnap()V
    .registers 11

    .line 71
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    .line 72
    if-eqz v0, :cond_61

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_61

    .line 75
    :cond_b
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 76
    const/4 v1, 0x2

    new-array v4, v1, [I

    .line 77
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 78
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 79
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 80
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v7, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 81
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v8, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 82
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {v2, v0}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 84
    nop

    .line 85
    const/4 v3, 0x0

    aget v9, v4, v3

    if-gt v9, v0, :cond_3e

    .line 86
    goto :goto_5a

    .line 87
    :cond_3e
    aget v3, v4, v3

    add-int/2addr v3, v5

    sub-int v9, v7, v0

    const/4 v10, 0x1

    if-lt v3, v9, :cond_48

    .line 88
    move v3, v10

    goto :goto_5a

    .line 89
    :cond_48
    aget v3, v4, v10

    if-gt v3, v0, :cond_4e

    .line 90
    move v3, v1

    goto :goto_5a

    .line 91
    :cond_4e
    aget v1, v4, v10

    add-int/2addr v1, v6

    sub-int v0, v8, v0

    if-lt v1, v0, :cond_58

    .line 92
    const/4 v0, 0x3

    move v3, v0

    goto :goto_5a

    .line 91
    :cond_58
    const/4 v0, -0x1

    move v3, v0

    .line 94
    :goto_5a
    if-gez v3, :cond_5d

    .line 95
    return-void

    .line 97
    :cond_5d
    invoke-static/range {v2 .. v8}, Lcom/mastermod/survey/EdgeStripHelper;->snap(Landroid/content/Context;I[IIIII)V
    :try_end_60
    .catchall {:try_start_0 .. :try_end_60} :catchall_62

    .line 99
    goto :goto_63

    .line 73
    :cond_61
    :goto_61
    return-void

    .line 98
    :catchall_62
    move-exception v0

    .line 100
    :goto_63
    return-void
.end method

.method private static snap(Landroid/content/Context;I[IIIII)V
    .registers 18

    .line 104
    move-object v0, p0

    move v1, p1

    :try_start_2
    sget-object v2, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 105
    sput v1, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    .line 107
    nop

    .line 108
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 109
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 110
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 111
    const v5, -0x22dd3aa2

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 112
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 113
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 114
    const v3, 0x3f6b851f    # 0.92f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 116
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 117
    const/high16 v5, 0x42dc0000    # 110.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 120
    const/high16 v6, 0x42700000    # 60.0f

    const/4 v7, 0x1

    if-eqz v1, :cond_63

    if-ne v1, v7, :cond_46

    goto :goto_63

    .line 124
    :cond_46
    const/4 v8, 0x2

    if-ne v1, v8, :cond_4b

    move v8, v4

    goto :goto_4d

    :cond_4b
    sub-int v8, p6, v3

    .line 125
    :goto_4d
    invoke-static {p0, v6}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v9

    aget v4, p2, v4

    sub-int v10, p5, v5

    invoke-static {p0, v6}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr v10, v6

    invoke-static {v4, v10}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_7d

    .line 121
    :cond_63
    :goto_63
    if-nez v1, :cond_66

    goto :goto_68

    :cond_66
    sub-int v4, p5, v3

    .line 122
    :goto_68
    invoke-static {p0, v6}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v8

    aget v9, p2, v7

    sub-int v10, p6, v5

    invoke-static {p0, v6}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr v10, v6

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 128
    :goto_7d
    nop

    .line 129
    nop

    .line 130
    new-instance v6, Lcom/mastermod/survey/EdgeStripHelper$1;

    invoke-direct {v6, p0}, Lcom/mastermod/survey/EdgeStripHelper$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    .line 138
    if-eqz v1, :cond_90

    if-ne v1, v7, :cond_8e

    goto :goto_90

    :cond_8e
    move v9, v5

    goto :goto_91

    :cond_90
    :goto_90
    move v9, v3

    .line 139
    :goto_91
    if-eqz v1, :cond_95

    if-ne v1, v7, :cond_96

    :cond_95
    move v3, v5

    :cond_96
    const/16 v1, 0x8

    const/4 v5, -0x3

    const/16 v7, 0x7f6

    move-object p1, v6

    move p2, v9

    move p3, v3

    move p4, v7

    move/from16 p5, v1

    move/from16 p6, v5

    invoke-direct/range {p1 .. p6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 143
    const v1, 0x800033

    iput v1, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 144
    iput v4, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 145
    iput v8, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 147
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 148
    if-nez v0, :cond_ba

    .line 149
    return-void

    .line 151
    :cond_ba
    invoke-interface {v0, v2, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    sput-object v0, Lcom/mastermod/survey/EdgeStripHelper;->wm:Landroid/view/WindowManager;

    .line 153
    sput-object v2, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;
    :try_end_c1
    .catchall {:try_start_2 .. :try_end_c1} :catchall_c2

    .line 155
    goto :goto_c3

    .line 154
    :catchall_c2
    move-exception v0

    .line 156
    :goto_c3
    return-void
.end method

.method private static unSnap(Landroid/content/Context;)V
    .registers 8

    .line 160
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;

    if-eqz v0, :cond_f

    .line 161
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 164
    :cond_f
    goto :goto_11

    .line 163
    :catchall_10
    move-exception v0

    .line 165
    :goto_11
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;

    .line 167
    :try_start_14
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    .line 168
    if-eqz v0, :cond_7b

    .line 169
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 170
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 171
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 172
    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 173
    nop

    .line 174
    div-int/lit8 v4, v2, 0x3

    .line 175
    sget v5, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_46

    .line 176
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int v3, v1, v3

    goto :goto_5b

    .line 177
    :cond_46
    sget v1, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    const/4 v5, 0x2

    if-ne v1, v5, :cond_4d

    .line 178
    move v4, v3

    goto :goto_5b

    .line 179
    :cond_4d
    sget v1, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    const/4 v5, 0x3

    if-ne v1, v5, :cond_5b

    .line 180
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v2, v1

    mul-int/lit8 v1, v3, 0x2

    sub-int/2addr v2, v1

    move v4, v2

    .line 182
    :cond_5b
    :goto_5b
    invoke-static {v3, v4}, Lcom/mastermod/survey/Svc;->moveBall(II)Z

    move-result v1

    if-nez v1, :cond_7b

    .line 183
    nop

    .line 184
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 185
    if-eqz v1, :cond_7b

    .line 186
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 187
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 188
    const-string v2, "window"

    .line 189
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 190
    if-eqz p0, :cond_7b

    .line 191
    invoke-interface {p0, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_7b
    .catchall {:try_start_14 .. :try_end_7b} :catchall_7c

    .line 197
    :cond_7b
    goto :goto_7d

    .line 196
    :catchall_7c
    move-exception p0

    .line 198
    :goto_7d
    const/4 p0, -0x1

    sput p0, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    .line 199
    return-void
.end method

.method public static wrap(Landroid/view/View;Landroid/view/View$OnTouchListener;)V
    .registers 3

    .line 35
    :try_start_0
    sput-object p0, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    .line 36
    new-instance v0, Lcom/mastermod/survey/EdgeStripHelper$Listener;

    invoke-direct {v0, p1}, Lcom/mastermod/survey/EdgeStripHelper$Listener;-><init>(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 38
    goto :goto_c

    .line 37
    :catchall_b
    move-exception p0

    .line 39
    :goto_c
    return-void
.end method
