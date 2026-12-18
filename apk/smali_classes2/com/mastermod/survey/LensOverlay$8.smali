.class Lcom/mastermod/survey/LensOverlay$8;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->restoreVisible()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 329
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetlensView()Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 330
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetlensView()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 333
    :cond_e
    goto :goto_10

    .line 332
    :catchall_f
    move-exception v0

    .line 334
    :goto_10
    return-void
.end method
