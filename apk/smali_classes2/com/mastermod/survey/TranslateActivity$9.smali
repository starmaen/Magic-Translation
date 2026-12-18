.class Lcom/mastermod/survey/TranslateActivity$9;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->append(Ljava/lang/String;)V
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

    .line 322
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$9;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 325
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$9;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {v0}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$fgetresult(Lcom/mastermod/survey/TranslateActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mastermod/survey/TranslateActivity$9;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {v1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$fgetout(Lcom/mastermod/survey/TranslateActivity;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 326
    return-void
.end method
