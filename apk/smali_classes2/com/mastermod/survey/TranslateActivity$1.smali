.class Lcom/mastermod/survey/TranslateActivity$1;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;)V
    .registers 2

    .line 112
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$1;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInit(I)V
    .registers 3

    .line 115
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$1;->this$0:Lcom/mastermod/survey/TranslateActivity;

    if-nez p1, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    invoke-static {v0, p1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$fputttsReady(Lcom/mastermod/survey/TranslateActivity;Z)V

    .line 116
    return-void
.end method
