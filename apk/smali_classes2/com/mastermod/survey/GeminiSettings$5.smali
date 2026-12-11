.class Lcom/mastermod/survey/GeminiSettings$5;
.super Ljava/lang/Object;
.source "GeminiSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/GeminiSettings;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/GeminiSettings;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiSettings;)V
    .registers 2

    .line 244
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$5;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 248
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/GeminiSettings$5;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-static {p1}, Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 250
    goto :goto_7

    .line 249
    :catchall_6
    move-exception p1

    .line 251
    :goto_7
    return-void
.end method
