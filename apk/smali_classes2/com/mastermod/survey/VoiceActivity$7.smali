.class Lcom/mastermod/survey/VoiceActivity$7;
.super Ljava/lang/Object;
.source "VoiceActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/VoiceActivity;->scrollDown(Landroid/widget/ScrollView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/VoiceActivity;

.field final synthetic val$sv:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/VoiceActivity;Landroid/widget/ScrollView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 481
    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity$7;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iput-object p2, p0, Lcom/mastermod/survey/VoiceActivity$7;->val$sv:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 485
    :try_start_0
    iget-object v0, p0, Lcom/mastermod/survey/VoiceActivity$7;->val$sv:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 487
    goto :goto_9

    .line 486
    :catchall_8
    move-exception v0

    .line 488
    :goto_9
    return-void
.end method
