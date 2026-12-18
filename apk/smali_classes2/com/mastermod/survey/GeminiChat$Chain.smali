.class final Lcom/mastermod/survey/GeminiChat$Chain;
.super Ljava/lang/Object;
.source "GeminiChat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mastermod/survey/GeminiChat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Chain"
.end annotation


# instance fields
.field volatile cur:Lokhttp3/Call;

.field volatile got:Z

.field final history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field volatile idx:I

.field final image:[B

.field final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mastermod/survey/ProviderStore$Provider;",
            ">;"
        }
    .end annotation
.end field

.field final onChunk:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final onDone:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final prompt:Ljava/lang/String;

.field final system:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/lang/String;[BLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mastermod/survey/ProviderStore$Provider;",
            ">;",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 499
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 493
    const/4 v0, 0x0

    iput v0, p0, Lcom/mastermod/survey/GeminiChat$Chain;->idx:I

    .line 494
    iput-boolean v0, p0, Lcom/mastermod/survey/GeminiChat$Chain;->got:Z

    .line 500
    iput-object p1, p0, Lcom/mastermod/survey/GeminiChat$Chain;->list:Ljava/util/List;

    .line 501
    iput-object p2, p0, Lcom/mastermod/survey/GeminiChat$Chain;->history:Ljava/util/List;

    .line 502
    iput-object p3, p0, Lcom/mastermod/survey/GeminiChat$Chain;->prompt:Ljava/lang/String;

    .line 503
    iput-object p4, p0, Lcom/mastermod/survey/GeminiChat$Chain;->image:[B

    .line 504
    iput-object p5, p0, Lcom/mastermod/survey/GeminiChat$Chain;->system:Ljava/lang/String;

    .line 505
    iput-object p6, p0, Lcom/mastermod/survey/GeminiChat$Chain;->onChunk:Lkotlin/jvm/functions/Function1;

    .line 506
    iput-object p7, p0, Lcom/mastermod/survey/GeminiChat$Chain;->onDone:Lkotlin/jvm/functions/Function2;

    .line 507
    return-void
.end method
