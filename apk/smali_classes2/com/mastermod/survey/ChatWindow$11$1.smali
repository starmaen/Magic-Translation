.class Lcom/mastermod/survey/ChatWindow$11$1;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow$11;->invoke(Ljava/lang/String;)Lkotlin/Unit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ChatWindow$11;

.field final synthetic val$piece:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatWindow$11;Ljava/lang/String;)V
    .registers 3

    .line 537
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$11$1;->this$0:Lcom/mastermod/survey/ChatWindow$11;

    iput-object p2, p0, Lcom/mastermod/survey/ChatWindow$11$1;->val$piece:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 540
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$11$1;->this$0:Lcom/mastermod/survey/ChatWindow$11;

    iget v0, v0, Lcom/mastermod/survey/ChatWindow$11;->val$gen:I

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetgeneration()I

    move-result v1

    if-ne v0, v1, :cond_32

    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_32

    .line 543
    :cond_11
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$11$1;->this$0:Lcom/mastermod/survey/ChatWindow$11;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$11;->val$answer:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$11$1;->val$piece:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 544
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$11$1;->this$0:Lcom/mastermod/survey/ChatWindow$11;

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$11;->val$bubble:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$11$1;->val$piece:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 545
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetH()Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mastermod/survey/ChatWindow$11$1$1;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/ChatWindow$11$1$1;-><init>(Lcom/mastermod/survey/ChatWindow$11$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 554
    return-void

    .line 541
    :cond_32
    :goto_32
    return-void
.end method
