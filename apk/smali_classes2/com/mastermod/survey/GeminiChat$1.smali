.class Lcom/mastermod/survey/GeminiChat$1;
.super Ljava/lang/Object;
.source "GeminiChat.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$ch:Lcom/mastermod/survey/GeminiChat$Chain;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiChat$Chain;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 516
    iput-object p1, p0, Lcom/mastermod/survey/GeminiChat$1;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 516
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/GeminiChat$1;->invoke(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;)Lkotlin/Unit;
    .registers 4

    .line 519
    iget-object v0, p0, Lcom/mastermod/survey/GeminiChat$1;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mastermod/survey/GeminiChat$Chain;->got:Z

    .line 520
    iget-object v0, p0, Lcom/mastermod/survey/GeminiChat$1;->val$ch:Lcom/mastermod/survey/GeminiChat$Chain;

    iget-object v0, v0, Lcom/mastermod/survey/GeminiChat$Chain;->onChunk:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Unit;

    return-object p1
.end method
