.class Lcom/mastermod/survey/LensOverlay$11;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->setHint(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$t:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 457
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$11;->val$t:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 460
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgethintView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 461
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgethintView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$11;->val$t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    :cond_f
    return-void
.end method
