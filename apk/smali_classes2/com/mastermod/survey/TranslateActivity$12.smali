.class Lcom/mastermod/survey/TranslateActivity$12;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;

.field final synthetic val$done:Lcom/mastermod/survey/TranslateActivity$Done;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;Lcom/mastermod/survey/TranslateActivity$Done;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 391
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$12;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iput-object p2, p0, Lcom/mastermod/survey/TranslateActivity$12;->val$done:Lcom/mastermod/survey/TranslateActivity$Done;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 391
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/TranslateActivity$12;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
    .registers 4

    .line 394
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$12;->val$done:Lcom/mastermod/survey/TranslateActivity$Done;

    invoke-interface {v0, p1, p2}, Lcom/mastermod/survey/TranslateActivity$Done;->run(Ljava/lang/String;Ljava/lang/Object;)V

    .line 395
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
