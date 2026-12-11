.class Lcom/mastermod/survey/ProfileActivity$3;
.super Ljava/lang/Object;
.source "ProfileActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mastermod/survey/ProfileActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mastermod/survey/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/mastermod/survey/ProfileActivity;)V
    .registers 2

    .line 161
    iput-object p1, p0, Lcom/mastermod/survey/ProfileActivity$3;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 164
    iget-object p1, p0, Lcom/mastermod/survey/ProfileActivity$3;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ProfileActivity;->-$$Nest$mpickGoogle(Lcom/mastermod/survey/ProfileActivity;)V

    .line 165
    return-void
.end method
