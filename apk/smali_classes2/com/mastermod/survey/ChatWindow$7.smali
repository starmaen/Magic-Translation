.class Lcom/mastermod/survey/ChatWindow$7;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Lcom/mastermod/survey/ChatWindow$InsetSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$applyBottom:[Ljava/lang/Runnable;

.field final synthetic val$lastBottom:[I

.field final synthetic val$navH:I

.field final synthetic val$scroll:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>([II[Ljava/lang/Runnable;Landroid/widget/ScrollView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 348
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$lastBottom:[I

    iput p2, p0, Lcom/mastermod/survey/ChatWindow$7;->val$navH:I

    iput-object p3, p0, Lcom/mastermod/survey/ChatWindow$7;->val$applyBottom:[Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/mastermod/survey/ChatWindow$7;->val$scroll:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBottom(I)V
    .registers 4

    .line 351
    iget-object v0, p0, Lcom/mastermod/survey/ChatWindow$7;->val$lastBottom:[I

    iget v1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$navH:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 352
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$applyBottom:[Ljava/lang/Runnable;

    aget-object p1, p1, v1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 353
    iget-object p1, p0, Lcom/mastermod/survey/ChatWindow$7;->val$scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/mastermod/survey/ChatWindow$7$1;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/ChatWindow$7$1;-><init>(Lcom/mastermod/survey/ChatWindow$7;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 362
    return-void
.end method
