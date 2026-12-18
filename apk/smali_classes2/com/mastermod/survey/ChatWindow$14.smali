.class Lcom/mastermod/survey/ChatWindow$14;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$answer:Ljava/lang/StringBuilder;

.field final synthetic val$bubble:Landroid/widget/TextView;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(ILjava/lang/StringBuilder;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 580
    iput p1, p0, Lcom/mastermod/survey/ChatWindow$14;->val$gen:I

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$14;->val$answer:Ljava/lang/StringBuilder;

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$14;->val$bubble:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 580
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mastermod/survey/ChatWindow$14;->invoke(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;)Lkotlin/Unit;
    .registers 3

    .line 583
    new-instance v0, Lcom/mastermod/survey/ChatWindow$14$1;

    invoke-direct {v0, p0, p1}, Lcom/mastermod/survey/ChatWindow$14$1;-><init>(Lcom/mastermod/survey/ChatWindow$14;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$smpost(Ljava/lang/Runnable;)V

    .line 602
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
