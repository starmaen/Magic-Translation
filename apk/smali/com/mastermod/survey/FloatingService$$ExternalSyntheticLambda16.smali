.class public final synthetic Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/mastermod/survey/ChatOverlay;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$IntRef;

.field public final synthetic f$2:Lkotlin/jvm/internal/Ref$IntRef;

.field public final synthetic f$3:Lkotlin/jvm/internal/Ref$FloatRef;

.field public final synthetic f$4:Lkotlin/jvm/internal/Ref$FloatRef;

.field public final synthetic f$5:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic f$6:F

.field public final synthetic f$7:Lcom/mastermod/survey/FloatingService;

.field public final synthetic f$8:I


# direct methods
.method public synthetic constructor <init>(Lcom/mastermod/survey/ChatOverlay;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;FLcom/mastermod/survey/FloatingService;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iput-object p2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$1:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p3, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$2:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p4, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$3:Lkotlin/jvm/internal/Ref$FloatRef;

    iput-object p5, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$4:Lkotlin/jvm/internal/Ref$FloatRef;

    iput-object p6, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$5:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput p7, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$6:F

    iput-object p8, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$7:Lcom/mastermod/survey/FloatingService;

    iput p9, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$8:I

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 0
    iget-object v0, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$0:Lcom/mastermod/survey/ChatOverlay;

    iget-object v1, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$1:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v2, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$2:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v3, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$3:Lkotlin/jvm/internal/Ref$FloatRef;

    iget-object v4, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$4:Lkotlin/jvm/internal/Ref$FloatRef;

    iget-object v5, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$5:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget v6, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$6:F

    iget-object v7, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$7:Lcom/mastermod/survey/FloatingService;

    iget v8, p0, Lcom/mastermod/survey/FloatingService$$ExternalSyntheticLambda16;->f$8:I

    move-object v9, p1

    move-object v10, p2

    invoke-static/range {v0 .. v10}, Lcom/mastermod/survey/FloatingService;->setupDrag$lambda$17(Lcom/mastermod/survey/ChatOverlay;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$BooleanRef;FLcom/mastermod/survey/FloatingService;ILandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
