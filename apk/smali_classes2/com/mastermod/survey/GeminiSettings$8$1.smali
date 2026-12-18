.class Lcom/mastermod/survey/GeminiSettings$8$1;
.super Ljava/lang/Object;
.source "GeminiSettings.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/GeminiSettings$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mastermod/survey/GeminiSettings$8;

.field final synthetic val$dot:I

.field final synthetic val$msg:Ljava/lang/String;

.field final synthetic val$txtColor:I


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiSettings$8;ILjava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->this$1:Lcom/mastermod/survey/GeminiSettings$8;

    iput p2, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->val$dot:I

    iput-object p3, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->val$msg:Ljava/lang/String;

    iput p4, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->val$txtColor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 466
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->this$1:Lcom/mastermod/survey/GeminiSettings$8;

    iget-object v0, v0, Lcom/mastermod/survey/GeminiSettings$8;->this$0:Lcom/mastermod/survey/GeminiSettings;

    iget v1, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->val$dot:I

    iget-object v2, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->val$msg:Ljava/lang/String;

    iget v3, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->val$txtColor:I

    invoke-static {v0, v1, v2, v3}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$msetStatus(Lcom/mastermod/survey/GeminiSettings;ILjava/lang/String;I)V

    .line 467
    iget v0, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->val$dot:I

    const v1, -0xe95cb6

    if-ne v0, v1, :cond_29

    .line 469
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->this$1:Lcom/mastermod/survey/GeminiSettings$8;

    iget-object v0, v0, Lcom/mastermod/survey/GeminiSettings$8;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-static {v0}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$msaveNow(Lcom/mastermod/survey/GeminiSettings;)V

    .line 470
    iget-object v0, p0, Lcom/mastermod/survey/GeminiSettings$8$1;->this$1:Lcom/mastermod/survey/GeminiSettings$8;

    iget-object v0, v0, Lcom/mastermod/survey/GeminiSettings$8;->this$0:Lcom/mastermod/survey/GeminiSettings;

    const-string v1, "\u2705 \u062a\u0645 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0631\u0628\u0637 \u2014 \u062a\u0645 \u0627\u0644\u062d\u0641\u0638"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 471
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 473
    :cond_29
    return-void
.end method
