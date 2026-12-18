.class Lcom/mastermod/survey/LensOverlay$13;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->setZone(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 601
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$13;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 605
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetzoneText()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3c

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetzoneScroll()Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_3c

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetlastCtx()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_13

    goto :goto_3c

    .line 608
    :cond_13
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetzoneText()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$13;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 609
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetzoneScroll()Landroid/widget/ScrollView;

    move-result-object v0

    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetlastCtx()Landroid/content/Context;

    move-result-object v1

    const v2, -0xdf4ede0

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3, v1}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smbg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 610
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$sfgetzoneScroll()Landroid/widget/ScrollView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 611
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smfit()V
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3d

    .line 613
    goto :goto_3e

    .line 606
    :cond_3c
    :goto_3c
    return-void

    .line 612
    :catchall_3d
    move-exception v0

    .line 614
    :goto_3e
    return-void
.end method
