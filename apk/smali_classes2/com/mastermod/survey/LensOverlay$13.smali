.class Lcom/mastermod/survey/LensOverlay$13;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->appendZone(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$piece:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 486
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$13;->val$piece:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 490
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetzoneText()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$13;->val$piece:Ljava/lang/String;

    if-eqz v0, :cond_16

    .line 491
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetzoneText()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$13;->val$piece:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 492
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smfit()V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 495
    :cond_16
    goto :goto_18

    .line 494
    :catchall_17
    move-exception v0

    .line 496
    :goto_18
    return-void
.end method
