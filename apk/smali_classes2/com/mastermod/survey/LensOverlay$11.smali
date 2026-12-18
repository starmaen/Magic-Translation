.class Lcom/mastermod/survey/LensOverlay$11;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$first:[Z


# direct methods
.method constructor <init>([Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 558
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$11;->val$first:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 558
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/LensOverlay$11;->invoke(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;)Lkotlin/Unit;
    .registers 4

    .line 561
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$11;->val$first:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_13

    .line 562
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$11;->val$first:[Z

    aput-boolean v1, v0, v1

    .line 563
    if-nez p1, :cond_f

    const-string p1, ""

    :cond_f
    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smsetZone(Ljava/lang/String;)V

    goto :goto_16

    .line 565
    :cond_13
    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smappendZone(Ljava/lang/String;)V

    .line 567
    :goto_16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
