.class Lcom/mastermod/survey/TranslateActivity$17;
.super Ljava/lang/Object;
.source "TranslateActivity.java"

# interfaces
.implements Lcom/mastermod/survey/TranslateActivity$Done;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/TranslateActivity;->pdfPage(Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/TranslateActivity;

.field final synthetic val$i:I

.field final synthetic val$n:I

.field final synthetic val$pfd:Landroid/os/ParcelFileDescriptor;

.field final synthetic val$r:Landroid/graphics/pdf/PdfRenderer;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/TranslateActivity;Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 700
    iput-object p1, p0, Lcom/mastermod/survey/TranslateActivity$17;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iput-object p2, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$r:Landroid/graphics/pdf/PdfRenderer;

    iput-object p3, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$pfd:Landroid/os/ParcelFileDescriptor;

    iput p4, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$i:I

    iput p5, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 703
    if-eqz p2, :cond_44

    .line 704
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$17;->this$0:Lcom/mastermod/survey/TranslateActivity;

    invoke-static {p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$smerrMsg(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\u274c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 705
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$17;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iget-object p2, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$r:Landroid/graphics/pdf/PdfRenderer;

    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$pfd:Landroid/os/ParcelFileDescriptor;

    invoke-static {p1, p2, v0}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mclosePdf(Lcom/mastermod/survey/TranslateActivity;Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;)V

    .line 706
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$17;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iget p2, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$i:I

    add-int/lit8 p2, p2, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0648\u0642\u0641\u062a \u0627\u0644\u062a\u0631\u062c\u0645\u0629 \u0639\u0646\u062f \u0627\u0644\u0635\u0641\u062d\u0629 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mfinishWork(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 707
    return-void

    .line 709
    :cond_44
    iget-object p2, p0, Lcom/mastermod/survey/TranslateActivity$17;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iget v0, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$i:I

    add-int/lit8 v0, v0, 0x1

    if-nez p1, :cond_4f

    const-string p1, ""

    goto :goto_53

    :cond_4f
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2501\u2501 \u0635\u0641\u062d\u0629 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2501\u2501\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mappend(Lcom/mastermod/survey/TranslateActivity;Ljava/lang/String;)V

    .line 710
    iget-object p1, p0, Lcom/mastermod/survey/TranslateActivity$17;->this$0:Lcom/mastermod/survey/TranslateActivity;

    iget-object p2, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$r:Landroid/graphics/pdf/PdfRenderer;

    iget-object v0, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$pfd:Landroid/os/ParcelFileDescriptor;

    iget v1, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$i:I

    add-int/lit8 v1, v1, 0x1

    iget v2, p0, Lcom/mastermod/survey/TranslateActivity$17;->val$n:I

    invoke-static {p1, p2, v0, v1, v2}, Lcom/mastermod/survey/TranslateActivity;->-$$Nest$mpdfPage(Lcom/mastermod/survey/TranslateActivity;Landroid/graphics/pdf/PdfRenderer;Landroid/os/ParcelFileDescriptor;II)V

    .line 711
    return-void
.end method
