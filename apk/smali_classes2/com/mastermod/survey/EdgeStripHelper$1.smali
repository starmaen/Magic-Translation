.class Lcom/mastermod/survey/EdgeStripHelper$1;
.super Ljava/lang/Object;
.source "EdgeStripHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/EdgeStripHelper;->snap(Landroid/content/Context;I[IIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lcom/mastermod/survey/EdgeStripHelper$1;->val$fctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 175
    iget-object p1, p0, Lcom/mastermod/survey/EdgeStripHelper$1;->val$fctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/mastermod/survey/EdgeStripHelper;->-$$Nest$smunSnap(Landroid/content/Context;)V

    .line 176
    return-void
.end method
