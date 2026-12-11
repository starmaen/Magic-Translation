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

    .line 25
    const/4 v0, -0x1

    sput v0, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method public static cleanup()V
    .registers 2

    .line 48
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;

    if-eqz v0, :cond_f

    .line 49
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->wm:Landroid/view/WindowManager;

    sget-object v1, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 52
    :cond_f
    goto :goto_11

    .line 51
    :catchall_10
    move-exception v0

    .line 53
    :goto_11
    const/4 v0, 0x0

    sput-object v0, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;

    .line 54
    const/4 v0, -0x1

    sput v0, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    .line 55
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 3

    .line 31
    nop

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 31
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static maybeSnap()V
    .registers 11

    .line 112
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    .line 113
    if-eqz v0, :cond_61

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_61

    .line 116
    :cond_b
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 117
    const/4 v1, 0x2

    new-array v4, v1, [I

    .line 118
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 119
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 120
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 121
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v7, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 122
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v8, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 123
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {v2, v0}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 125
    nop

    .line 126
    const/4 v3, 0x0

    aget v9, v4, v3

    if-gt v9, v0, :cond_3e

    .line 127
    goto :goto_5a

    .line 128
    :cond_3e
    aget v3, v4, v3

    add-int/2addr v3, v5

    sub-int v9, v7, v0

    const/4 v10, 0x1

    if-lt v3, v9, :cond_48

    .line 129
    move v3, v10

    goto :goto_5a

    .line 130
    :cond_48
    aget v3, v4, v10

    if-gt v3, v0, :cond_4e

    .line 131
    move v3, v1

    goto :goto_5a

    .line 132
    :cond_4e
    aget v1, v4, v10

    add-int/2addr v1, v6

    sub-int v0, v8, v0

    if-lt v1, v0, :cond_58

    .line 133
    const/4 v0, 0x3

    move v3, v0

    goto :goto_5a

    .line 132
    :cond_58
    const/4 v0, -0x1

    move v3, v0

    .line 135
    :goto_5a
    if-gez v3, :cond_5d

    .line 136
    return-void

    .line 138
    :cond_5d
    invoke-static/range {v2 .. v8}, Lcom/mastermod/survey/EdgeStripHelper;->snap(Landroid/content/Context;I[IIIII)V
    :try_end_60
    .catchall {:try_start_0 .. :try_end_60} :catchall_62

    .line 140
    goto :goto_63

    .line 114
    :cond_61
    :goto_61
    return-void

    .line 139
    :catchall_62
    move-exception v0

    .line 141
    :goto_63
    return-void
.end method

.method private static snap(Landroid/content/Context;I[IIIII)V
    .registers 18

    .line 146
    move-object v0, p0

    move v1, p1

    :try_start_2
    invoke-static {}, Lcom/mastermod/survey/EdgeStripHelper;->cleanup()V

    .line 148
    sget-object v2, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 149
    sput v1, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    .line 151
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 152
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 153
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 154
    const v5, -0x22dd3aa2

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 155
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 156
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    const v3, 0x3f6b851f    # 0.92f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 159
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 160
    const/high16 v5, 0x42dc0000    # 110.0f

    invoke-static {p0, v5}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 163
    const/high16 v6, 0x42700000    # 60.0f

    const/4 v7, 0x1

    if-eqz v1, :cond_65

    if-ne v1, v7, :cond_48

    goto :goto_65

    .line 167
    :cond_48
    const/4 v8, 0x2

    if-ne v1, v8, :cond_4d

    move v8, v4

    goto :goto_4f

    :cond_4d
    sub-int v8, p6, v3

    .line 168
    :goto_4f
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

    goto :goto_7f

    .line 164
    :cond_65
    :goto_65
    if-nez v1, :cond_68

    goto :goto_6a

    :cond_68
    sub-int v4, p5, v3

    .line 165
    :goto_6a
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

    .line 171
    :goto_7f
    nop

    .line 172
    new-instance v6, Lcom/mastermod/survey/EdgeStripHelper$1;

    invoke-direct {v6, p0}, Lcom/mastermod/survey/EdgeStripHelper$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    .line 180
    if-eqz v1, :cond_91

    if-ne v1, v7, :cond_8f

    goto :goto_91

    :cond_8f
    move v9, v5

    goto :goto_92

    :cond_91
    :goto_91
    move v9, v3

    .line 181
    :goto_92
    if-eqz v1, :cond_96

    if-ne v1, v7, :cond_97

    :cond_96
    move v3, v5

    :cond_97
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

    .line 185
    const v1, 0x800033

    iput v1, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 186
    iput v4, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 187
    iput v8, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 189
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 190
    if-nez v0, :cond_bb

    .line 191
    return-void

    .line 193
    :cond_bb
    invoke-interface {v0, v2, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    sput-object v0, Lcom/mastermod/survey/EdgeStripHelper;->wm:Landroid/view/WindowManager;

    .line 195
    sput-object v2, Lcom/mastermod/survey/EdgeStripHelper;->strip:Landroid/view/View;
    :try_end_c2
    .catchall {:try_start_2 .. :try_end_c2} :catchall_c3

    .line 197
    goto :goto_c4

    .line 196
    :catchall_c3
    move-exception v0

    .line 198
    :goto_c4
    return-void
.end method

.method private static unSnap(Landroid/content/Context;)V
    .registers 8

    .line 201
    invoke-static {}, Lcom/mastermod/survey/EdgeStripHelper;->cleanup()V

    .line 203
    :try_start_3
    sget-object v0, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    .line 204
    if-eqz v0, :cond_70

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_70

    .line 205
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 206
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 207
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 208
    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {p0, v3}, Lcom/mastermod/survey/EdgeStripHelper;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 209
    nop

    .line 210
    div-int/lit8 v4, v2, 0x3

    .line 211
    sget v5, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_3b

    .line 212
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int v3, v1, v3

    goto :goto_50

    .line 213
    :cond_3b
    sget v1, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    const/4 v5, 0x2

    if-ne v1, v5, :cond_42

    .line 214
    move v4, v3

    goto :goto_50

    .line 215
    :cond_42
    sget v1, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    const/4 v5, 0x3

    if-ne v1, v5, :cond_50

    .line 216
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v2, v1

    mul-int/lit8 v1, v3, 0x2

    sub-int/2addr v2, v1

    move v4, v2

    .line 218
    :cond_50
    :goto_50
    invoke-static {v3, v4}, Lcom/mastermod/survey/Svc;->moveBall(II)Z

    move-result v1

    if-nez v1, :cond_70

    .line 219
    nop

    .line 220
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 221
    if-eqz v1, :cond_70

    .line 222
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 223
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 224
    const-string v2, "window"

    .line 225
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 226
    if-eqz p0, :cond_70

    .line 227
    invoke-interface {p0, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_70
    .catchall {:try_start_3 .. :try_end_70} :catchall_71

    .line 233
    :cond_70
    goto :goto_72

    .line 232
    :catchall_71
    move-exception p0

    .line 234
    :goto_72
    const/4 p0, -0x1

    sput p0, Lcom/mastermod/survey/EdgeStripHelper;->stripEdge:I

    .line 235
    return-void
.end method

.method public static wrap(Landroid/view/View;Landroid/view/View$OnTouchListener;)V
    .registers 4

    .line 38
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/EdgeStripHelper;->cleanup()V

    .line 39
    sput-object p0, Lcom/mastermod/survey/EdgeStripHelper;->ballView:Landroid/view/View;

    .line 40
    new-instance v0, Lcom/mastermod/survey/EdgeStripHelper$Listener;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/mastermod/survey/EdgeStripHelper$Listener;-><init>(Landroid/view/View$OnTouchListener;Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 42
    goto :goto_13

    .line 41
    :catchall_12
    move-exception p0

    .line 43
    :goto_13
    return-void
.end method
