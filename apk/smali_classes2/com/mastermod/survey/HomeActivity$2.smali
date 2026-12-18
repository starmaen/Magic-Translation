.class Lcom/mastermod/survey/HomeActivity$2;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/HomeActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/HomeActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/HomeActivity;)V
    .registers 2

    .line 125
    iput-object p1, p0, Lcom/mastermod/survey/HomeActivity$2;->this$0:Lcom/mastermod/survey/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 128
    iget-object p1, p0, Lcom/mastermod/survey/HomeActivity$2;->this$0:Lcom/mastermod/survey/HomeActivity;

    const-string v0, "image"

    invoke-static {p1, v0}, Lcom/mastermod/survey/HomeActivity;->-$$Nest$mopenTranslate(Lcom/mastermod/survey/HomeActivity;Ljava/lang/String;)V

    .line 129
    return-void
.end method
