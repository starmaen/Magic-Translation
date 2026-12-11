.class Lcom/mastermod/survey/LensOverlay$9;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->showResult(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 431
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$9;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 434
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->hideResult()V

    .line 435
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$9;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->show(Landroid/content/Context;)V

    .line 436
    return-void
.end method
