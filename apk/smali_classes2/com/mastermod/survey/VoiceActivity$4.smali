.class Lcom/mastermod/survey/VoiceActivity$4;
.super Ljava/lang/Object;
.source "VoiceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/VoiceActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/VoiceActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/VoiceActivity;)V
    .registers 2

    .line 249
    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity$4;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 252
    iget-object p1, p0, Lcom/mastermod/survey/VoiceActivity$4;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-static {p1}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$fgetmsgsA(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 253
    iget-object p1, p0, Lcom/mastermod/survey/VoiceActivity$4;->this$0:Lcom/mastermod/survey/VoiceActivity;

    invoke-static {p1}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$fgetmsgsB(Lcom/mastermod/survey/VoiceActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 254
    return-void
.end method
