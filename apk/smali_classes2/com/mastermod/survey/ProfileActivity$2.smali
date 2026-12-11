.class Lcom/mastermod/survey/ProfileActivity$2;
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

    .line 147
    iput-object p1, p0, Lcom/mastermod/survey/ProfileActivity$2;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 151
    :try_start_0
    iget-object p1, p0, Lcom/mastermod/survey/ProfileActivity$2;->this$0:Lcom/mastermod/survey/ProfileActivity;

    invoke-static {p1}, Lcom/mastermod/survey/ChatWindow;->show(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 153
    goto :goto_7

    .line 152
    :catchall_6
    move-exception p1

    .line 154
    :goto_7
    return-void
.end method
