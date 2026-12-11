.class Lcom/mastermod/survey/LensOverlay$7;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 317
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$7;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 317
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/LensOverlay$7;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
    .registers 6

    .line 320
    const/4 v0, 0x0

    if-eqz p2, :cond_20

    .line 321
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$7;->val$ctx:Landroid/content/Context;

    invoke-static {p2}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smerrMessage(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u274c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v0}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smshowResult(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_40

    .line 322
    :cond_20
    if-eqz p1, :cond_39

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_39

    .line 323
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfputlastTranslation(Ljava/lang/String;)V

    .line 324
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$7;->val$ctx:Landroid/content/Context;

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetlastTranslation()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v0}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smshowResult(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_40

    .line 326
    :cond_39
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$7;->val$ctx:Landroid/content/Context;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smappendResult(Landroid/content/Context;Ljava/lang/String;)V

    .line 328
    :goto_40
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
