.class Lcom/mastermod/survey/TranslateActivity$8;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->setStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 334
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$8;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iput-object p2, p0, Lcom/mastermod/survey/TranslateActivity$8;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 337
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$8;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {v0}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$fgetstatus(Lcom/mastermod/survey/TranslateActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$8;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    return-void
.end method
