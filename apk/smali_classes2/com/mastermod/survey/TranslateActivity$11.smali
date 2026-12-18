.class Lcom/mastermod/survey/TranslateActivity$11;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->callAI(Ljava/lang/String;[BLcom/mastermod/survey/TranslateActivity$Done;)V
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
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;)V
    .registers 2

    .line 363
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$11;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 363
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/TranslateActivity$11;->invoke(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;)Lkotlin/Unit;
    .registers 2

    .line 366
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
