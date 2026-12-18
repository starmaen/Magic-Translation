.class Lcom/mastermod/survey/LensOverlay$7;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$header:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 302
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$7;->val$header:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$7;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 305
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$7;->val$header:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    if-lez v0, :cond_f

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$7;->val$header:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    goto :goto_17

    :cond_f
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$7;->val$ctx:Landroid/content/Context;

    const/high16 v1, 0x42300000    # 44.0f

    invoke-static {v0, v1}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smdp(Landroid/content/Context;F)I

    move-result v0

    :goto_17
    invoke-static {v0}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfputheaderH(I)V

    .line 306
    return-void
.end method
