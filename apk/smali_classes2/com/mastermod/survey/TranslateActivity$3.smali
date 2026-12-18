.class Lcom/mastermod/survey/TranslateActivity$3;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 201
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$3;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 204
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$3;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {p1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mstartText(Lcom/mastermod/survey/TranslateActivity;)V

    .line 205
    return-void
.end method
