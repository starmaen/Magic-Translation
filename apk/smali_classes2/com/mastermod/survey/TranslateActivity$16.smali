.class Lcom/mastermod/survey/TranslateActivity$16;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->translateDoc(Landroid/net/Uri;)V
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

    .line 632
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$16;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 635
    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$16;->this$0:Lcom/mastermod/survey/TranslateActivity;

    const-string v1, "\u23f3 \u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0631\u062c\u0645\u0629\u2026"

    invoke-static {v0, v1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$msetStatus(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 636
    return-void
.end method
