.class Lcom/mastermod/survey/GeminiSettings$6;
.super Ljava/lang/Object;
.source "GeminiSettings.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/GeminiSettings;->setStatus(ILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/GeminiSettings;

.field final synthetic val$dotColor:I

.field final synthetic val$msg:Ljava/lang/String;

.field final synthetic val$textColor:I


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiSettings;ILjava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 296
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$6;->this$0:Lcom/mastermod/survey/GeminiSettings;

    iput p2, p0, Lcom/mastermod/survey/GeminiSettings$6;->val$dotColor:I

    iput-object p3, p0, Lcom/mastermod/survey/GeminiSettings$6;->val$msg:Ljava/lang/String;

    iput p4, p0, Lcom/mastermod/survey/GeminiSettings$6;->val$textColor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 299
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$6;->this$0:Lcom/mastermod/survey/GeminiSettings;

    iget v1, p0, Lcom/mastermod/survey/GeminiSettings$6;->val$dotColor:I

    invoke-static {v0, v1}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$msetDot(Lcom/mastermod/survey/GeminiSettings;I)V

    .line 300
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$6;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-static {v0}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$fgetstatusText(Lcom/mastermod/survey/GeminiSettings;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mastermod/survey/GeminiSettings$6;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 301
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$6;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-static {v0}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$fgetstatusText(Lcom/mastermod/survey/GeminiSettings;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p0, Lcom/mastermod/survey/GeminiSettings$6;->val$textColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 302
    return-void
.end method
