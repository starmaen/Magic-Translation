.class Lcom/mastermod/survey/GeminiSettings$6;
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

    .line 283
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$6;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 287
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/GeminiSettings$6;->this$0:Lcom/mastermod/survey/GeminiSettings;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$6;->this$0:Lcom/mastermod/survey/GeminiSettings;

    const-class v2, Lcom/mastermod/survey/ChatActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/mastermod/survey/GeminiSettings;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 289
    goto :goto_10

    .line 288
    :catchall_f
    move-exception p1

    .line 290
    :goto_10
    return-void
.end method
