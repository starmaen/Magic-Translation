.class Lcom/mastermod/survey/ChatActivity$7;
.super Ljava/lang/Object;
.source "ChatActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ChatActivity;

.field final synthetic val$answer:Ljava/lang/StringBuilder;

.field final synthetic val$bubble:Landroid/widget/TextView;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatActivity;ILjava/lang/StringBuilder;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 347
    iput-object p1, p0, Lcom/mastermod/survey/ChatActivity$7;->this$0:Lcom/mastermod/survey/ChatActivity;

    iput p2, p0, Lcom/mastermod/survey/ChatActivity$7;->val$gen:I

    iput-object p3, p0, Lcom/mastermod/survey/ChatActivity$7;->val$answer:Ljava/lang/StringBuilder;

    iput-object p4, p0, Lcom/mastermod/survey/ChatActivity$7;->val$bubble:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 347
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/ChatActivity$7;->invoke(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;)Lkotlin/Unit;
    .registers 4

    .line 350
    iget-object v0, p0, Lcom/mastermod/survey/ChatActivity$7;->this$0:Lcom/mastermod/survey/ChatActivity;

    new-instance v1, Lcom/mastermod/survey/ChatActivity$7$1;

    invoke-direct {v1, p0, p1}, Lcom/mastermod/survey/ChatActivity$7$1;-><init>(Lcom/mastermod/survey/ChatActivity$7;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/mastermod/survey/ChatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 361
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
