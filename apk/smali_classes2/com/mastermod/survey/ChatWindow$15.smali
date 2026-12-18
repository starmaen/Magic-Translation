.class Lcom/mastermod/survey/ChatWindow$15;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->stream(Landroid/content/Context;Ljava/lang/String;Z)V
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
.field final synthetic val$answer:Ljava/lang/StringBuilder;

.field final synthetic val$bubble:Landroid/widget/TextView;

.field final synthetic val$gen:I

.field final synthetic val$newTurn:Z


# direct methods
.method constructor <init>(ILandroid/widget/TextView;Ljava/lang/StringBuilder;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 605
    iput p1, p0, Lcom/mastermod/survey/ChatWindow$15;->val$gen:I

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$15;->val$bubble:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$15;->val$answer:Ljava/lang/StringBuilder;

    iput-boolean p4, p0, Lcom/mastermod/survey/ChatWindow$15;->val$newTurn:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 605
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mastermod/survey/ChatWindow$15;->invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;Ljava/lang/Object;)Lkotlin/Unit;
    .registers 4

    .line 608
    new-instance v0, Lcom/mastermod/survey/ChatWindow$15$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/mastermod/survey/ChatWindow$15$1;-><init>(Lcom/mastermod/survey/ChatWindow$15;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smpost(Ljava/lang/Runnable;)V

    .line 637
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
