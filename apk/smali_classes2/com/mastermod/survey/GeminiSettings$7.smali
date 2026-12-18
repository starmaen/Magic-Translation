.class Lcom/mastermod/survey/GeminiSettings$7;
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

    .line 300
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 304
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$7;->this$0:Lcom/mastermod/survey/GeminiSettings;

    const-class v2, Lcom/mastermod/survey/VoiceActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/mastermod/survey/GeminiSettings;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 306
    goto :goto_10

    .line 305
    :catchall_f
    move-exception p1

    .line 307
    :goto_10
    return-void
.end method
