.class Lcom/mastermod/survey/ChatWindow$3;
.super Ljava/lang/Object;
.source "ChatWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 177
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfgetgeneration()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lcom/mastermod/survey/ChatWindow;->-$$Nest$sfputgeneration(I)V

    .line 178
    invoke-static {}, Lcom/mastermod/survey/ChatWindow;->hide()V

    .line 179
    return-void
.end method
