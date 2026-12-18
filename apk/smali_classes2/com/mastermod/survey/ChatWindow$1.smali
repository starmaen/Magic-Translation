.class Lcom/mastermod/survey/ChatWindow$1;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->watchInsets(Landroid/view/View;Lcom/mastermod/survey/ChatWindow$InsetSink;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$sink:Lcom/mastermod/survey/ChatWindow$InsetSink;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ChatWindow$InsetSink;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lcom/mastermod/survey/ChatWindow$1;->val$sink:Lcom/mastermod/survey/ChatWindow$InsetSink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 98
    const/4 p1, 0x2

    const/4 v0, 0x1

    if-eqz p3, :cond_3a

    :try_start_4
    array-length v1, p3

    if-ne v1, p1, :cond_3a

    aget-object v1, p3, v0

    if-eqz v1, :cond_3a

    const-string v1, "onApplyWindowInsets"

    .line 99
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3a

    .line 100
    aget-object p2, p3, v0

    .line 101
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getSystemWindowInsetBottom"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 102
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    .line 103
    invoke-virtual {v1, p2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 104
    iget-object v1, p0, Lcom/mastermod/survey/ChatWindow$1;->val$sink:Lcom/mastermod/survey/ChatWindow$InsetSink;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-interface {v1, p2}, Lcom/mastermod/survey/ChatWindow$InsetSink;->onBottom(I)V
    :try_end_37
    .catchall {:try_start_4 .. :try_end_37} :catchall_38

    goto :goto_3a

    .line 106
    :catchall_38
    move-exception p2

    goto :goto_3b

    .line 107
    :cond_3a
    :goto_3a
    nop

    .line 108
    :goto_3b
    if-eqz p3, :cond_43

    array-length p2, p3

    if-ne p2, p1, :cond_43

    aget-object p1, p3, v0

    goto :goto_44

    :cond_43
    const/4 p1, 0x0

    :goto_44
    return-object p1
.end method
