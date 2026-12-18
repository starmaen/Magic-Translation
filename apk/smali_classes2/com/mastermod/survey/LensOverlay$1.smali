.class Lcom/mastermod/survey/LensOverlay$1;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$1;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 121
    iget-object p1, p0, Lcom/mastermod/survey/LensOverlay$1;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$1;->val$box:Landroid/widget/LinearLayout;

    invoke-static {p1, v0}, Lcom/mastermod/survey/LensOverlay;->-$$Nest$smtranslate(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 122
    return-void
.end method
