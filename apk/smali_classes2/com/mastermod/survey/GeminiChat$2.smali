.class Lcom/mastermod/survey/GeminiChat$2;
.super Ljava/lang/Object;
.source "GeminiChat.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/GeminiChat;->runChain(Lcom/mastermod/survey/GeminiChat$Chain;)Lokhttp3/Call;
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
.field final synthetic val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

.field final synthetic val$myIdx:I

.field final synthetic val$p:Lcom/mastermod/survey/ProviderStore$Provider;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiChat$Chain;ILcom/mastermod/survey/ProviderStore$Provider;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 523
    iput-object p1, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iput p2, p0, Lcom/mastermod/survey/GeminiChat$2;->val$myIdx:I

    iput-object p3, p0, Lcom/mastermod/survey/GeminiChat$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 523
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/GeminiChat$2;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
    .registers 6

    .line 526
    nop

    .line 528
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget-object v2, v2, Lcom/mastermod/survey/GeminiChat$Chain;->cur:Lokhttp3/Call;

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget-object v2, v2, Lcom/mastermod/survey/GeminiChat$Chain;->cur:Lokhttp3/Call;

    invoke-interface {v2}, Lokhttp3/Call;->isCanceled()Z

    move-result v2
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_15

    if-eqz v2, :cond_14

    move v1, v0

    .line 530
    :cond_14
    goto :goto_16

    .line 529
    :catchall_15
    move-exception v2

    .line 531
    :goto_16
    if-eqz p2, :cond_44

    iget-object v2, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget-boolean v2, v2, Lcom/mastermod/survey/GeminiChat$Chain;->got:Z

    if-nez v2, :cond_44

    if-nez v1, :cond_44

    iget v1, p0, Lcom/mastermod/survey/GeminiChat$2;->val$myIdx:I

    add-int/2addr v1, v0

    iget-object v2, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget-object v2, v2, Lcom/mastermod/survey/GeminiChat$Chain;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_44

    iget-object v1, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget v1, v1, Lcom/mastermod/survey/GeminiChat$Chain;->idx:I

    iget v2, p0, Lcom/mastermod/survey/GeminiChat$2;->val$myIdx:I

    if-ne v1, v2, :cond_44

    .line 533
    iget-object p1, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget p2, p0, Lcom/mastermod/survey/GeminiChat$2;->val$myIdx:I

    add-int/2addr p2, v0

    iput p2, p1, Lcom/mastermod/survey/GeminiChat$Chain;->idx:I

    .line 534
    iget-object p1, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    invoke-static {p1}, Lcom/mastermod/survey/GeminiChat;->-$$Nest$smrunChain(Lcom/mastermod/survey/GeminiChat$Chain;)Lokhttp3/Call;

    .line 535
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 537
    :cond_44
    if-nez p2, :cond_4c

    .line 538
    iget-object v0, p0, Lcom/mastermod/survey/GeminiChat$2;->val$p:Lcom/mastermod/survey/ProviderStore$Provider;

    iget-object v0, v0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    sput-object v0, Lcom/mastermod/survey/GeminiChat;->lastProviderName:Ljava/lang/String;

    .line 540
    :cond_4c
    iget-object v0, p0, Lcom/mastermod/survey/GeminiChat$2;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget-object v0, v0, Lcom/mastermod/survey/GeminiChat$Chain;->onDone:Lkotlin/jvm/functions/Function2;

    invoke-interface {v0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Unit;

    return-object p1
.end method
