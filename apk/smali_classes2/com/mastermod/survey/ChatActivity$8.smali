.class Lcom/mastermod/survey/ChatActivity$8;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatActivity;->stream(Ljava/lang/String;Z)V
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
.field final synthetic this$0:Lcom/mastermod/survey/ChatActivity;

.field final synthetic val$answer:Ljava/lang/StringBuilder;

.field final synthetic val$bubble:Landroid/widget/TextView;

.field final synthetic val$gen:I

.field final synthetic val$newTurn:Z


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatActivity;ILandroid/widget/TextView;Ljava/lang/StringBuilder;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 364
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$8;->this$0:Lcom/mastermod/survey/ChatActivity;

    iput p2, p0, Lcom/mastermod/survey/ChatActivity$8;->val$gen:I

    iput-object p3, p0, Lcom/mastermod/survey/ChatActivity$8;->val$bubble:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/mastermod/survey/ChatActivity$8;->val$answer:Ljava/lang/StringBuilder;

    iput-boolean p5, p0, Lcom/mastermod/survey/ChatActivity$8;->val$newTurn:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 364
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/ChatActivity$8;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
    .registers 5

    .line 367
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$8;->this$0:Lcom/mastermod/survey/ChatActivity;

    new-instance v1, Lcom/mastermod/survey/ChatActivity$8$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/mastermod/survey/ChatActivity$8$1;-><init>(Lcom/mastermod/survey/ChatActivity$8;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/ChatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 395
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
