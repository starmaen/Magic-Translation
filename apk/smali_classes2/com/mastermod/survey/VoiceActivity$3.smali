.class Lcom/mastermod/survey/VoiceActivity$3;
.super Ljava/lang/Object;
.source "VoiceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/VoiceActivity;->pane(Z)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/VoiceActivity;

.field final synthetic val$side:I


# direct methods
.method constructor <init>(Lcom/mastermod/survey/VoiceActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lcom/mastermod/survey/VoiceActivity$3;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iput p2, p0, Lcom/mastermod/survey/VoiceActivity$3;->val$side:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 200
    iget-object p1, p0, Lcom/mastermod/survey/VoiceActivity$3;->this$0:Lcom/mastermod/survey/VoiceActivity;

    iget v0, p0, Lcom/mastermod/survey/VoiceActivity$3;->val$side:I

    invoke-static {p1, v0}, Lcom/mastermod/survey/VoiceActivity;->-$$Nest$msendText(Lcom/mastermod/survey/VoiceActivity;I)V

    .line 201
    return-void
.end method
