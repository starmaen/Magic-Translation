.class Lcom/mastermod/survey/GeminiSettings$2;
.super Ljava/lang/Object;
.source "GeminiSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/GeminiSettings;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/GeminiSettings;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/GeminiSettings;)V
    .registers 2

    .line 167
    iput-object p1, p0, Lcom/mastermod/survey/GeminiSettings$2;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 170
    iget-object p1, p0, Lcom/mastermod/survey/GeminiSettings$2;->this$0:Lcom/mastermod/survey/GeminiSettings;

    invoke-static {p1}, Lcom/mastermod/survey/GeminiSettings;->-$$Nest$msaveNow(Lcom/mastermod/survey/GeminiSettings;)V

    .line 171
    iget-object p1, p0, Lcom/mastermod/survey/GeminiSettings$2;->this$0:Lcom/mastermod/survey/GeminiSettings;

    const-string v0, "\u2705 \u062a\u0645 \u0627\u0644\u062d\u0641\u0638"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 172
    return-void
.end method
