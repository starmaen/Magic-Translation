.class public final Lcom/mastermod/survey/ChatOverlay$buildUI$1;
.super Landroid/widget/LinearLayout;
.source "ChatOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatOverlay;->buildUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000+\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0014R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "com/mastermod/survey/ChatOverlay$buildUI$1",
        "Landroid/widget/LinearLayout;",
        "surfacePaint",
        "Landroid/graphics/Paint;",
        "surfacePath",
        "Landroid/graphics/Path;",
        "visibleSurfacePath",
        "ballCutoutPath",
        "ballCutoutBounds",
        "Landroid/graphics/RectF;",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final ballCutoutBounds:Landroid/graphics/RectF;

.field private final ballCutoutPath:Landroid/graphics/Path;

.field private final surfacePaint:Landroid/graphics/Paint;

.field private final surfacePath:Landroid/graphics/Path;

.field final synthetic this$0:Lcom/mastermod/survey/ChatOverlay;

.field private final visibleSurfacePath:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatOverlay;Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->this$0:Lcom/mastermod/survey/ChatOverlay;

    .line 1162
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1163
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 1164
    invoke-static {p1}, Lcom/mastermod/survey/ChatOverlay;->access$getBG$p(Lcom/mastermod/survey/ChatOverlay;)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1165
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1163
    iput-object p2, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePaint:Landroid/graphics/Paint;

    .line 1167
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    .line 1168
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->visibleSurfacePath:Landroid/graphics/Path;

    .line 1169
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->ballCutoutPath:Landroid/graphics/Path;

    .line 1170
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->ballCutoutBounds:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1173
    invoke-virtual {p0}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 1174
    invoke-virtual {p0}, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpl-float v3, v0, v2

    if-lez v3, :cond_2

    .line 1175
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->this$0:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {v3}, Lcom/mastermod/survey/ChatOverlay;->access$getPointerHeight(Lcom/mastermod/survey/ChatOverlay;)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v1, v3

    if-lez v3, :cond_2

    .line 1176
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->this$0:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {v3}, Lcom/mastermod/survey/ChatOverlay;->access$getPointerHeight(Lcom/mastermod/survey/ChatOverlay;)I

    move-result v3

    int-to-float v3, v3

    .line 1177
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->this$0:Lcom/mastermod/survey/ChatOverlay;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v4, v5}, Lcom/mastermod/survey/ChatOverlay;->access$dp(Lcom/mastermod/survey/ChatOverlay;F)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v0, v5

    invoke-static {v4, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v4

    .line 1178
    iget-object v6, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->this$0:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {v6}, Lcom/mastermod/survey/ChatOverlay;->access$getPointerWidth(Lcom/mastermod/survey/ChatOverlay;)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    .line 1179
    iget-object v5, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->this$0:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {v5}, Lcom/mastermod/survey/ChatOverlay;->access$getTailCenterX$p(Lcom/mastermod/survey/ChatOverlay;)I

    move-result v5

    int-to-float v5, v5

    add-float v7, v4, v6

    sub-float v8, v0, v4

    sub-float v9, v8, v6

    invoke-static {v9, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v9

    invoke-static {v5, v7, v9}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    .line 1183
    iget-object v7, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    .line 1184
    iget-object v7, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    add-float v9, v3, v4

    invoke-virtual {v7, v2, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1185
    iget-object v7, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v7, v2, v3, v4, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1186
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    sub-float v7, v5, v6

    invoke-virtual {v4, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1187
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1188
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    add-float/2addr v5, v6

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1189
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v4, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1190
    iget-object v4, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v4, v0, v3, v0, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1191
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1192
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1193
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 1199
    iget-object v3, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->this$0:Lcom/mastermod/survey/ChatOverlay;

    invoke-static {v3}, Lcom/mastermod/survey/ChatOverlay;->access$currentBallBoundsInChat(Lcom/mastermod/survey/ChatOverlay;)Landroid/graphics/RectF;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1200
    iget v4, v3, Landroid/graphics/RectF;->right:F

    cmpl-float v4, v4, v2

    if-lez v4, :cond_1

    iget v4, v3, Landroid/graphics/RectF;->left:F

    cmpg-float v0, v4, v0

    if-gez v0, :cond_1

    iget v0, v3, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    iget v0, v3, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 1201
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->ballCutoutBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1202
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->ballCutoutPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1203
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->ballCutoutPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->ballCutoutBounds:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 1204
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->visibleSurfacePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 1205
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->visibleSurfacePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->ballCutoutPath:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1206
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->visibleSurfacePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 1208
    :cond_0
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 1211
    :cond_1
    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$buildUI$1;->surfacePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1214
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method
