.class Lcom/mastermod/survey/LensOverlay$12;
.super Ljava/lang/Object;
.source "LensOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/LensOverlay;->appendResult(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$piece:Ljava/lang/String;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    .line 517
    iput-object p1, p0, Lcom/mastermod/survey/LensOverlay$12;->val$tv:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mastermod/survey/LensOverlay$12;->val$piece:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 520
    iget-object v0, p0, Lcom/mastermod/survey/LensOverlay$12;->val$tv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mastermod/survey/LensOverlay$12;->val$piece:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 521
    return-void
.end method
