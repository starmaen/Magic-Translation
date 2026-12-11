.class final Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;
.super Ljava/lang/Object;
.source "ChatWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mastermod/survey/ChatWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WindowManagerHolder"
.end annotation


# instance fields
.field input:Landroid/widget/EditText;

.field messages:Landroid/widget/LinearLayout;

.field root:Landroid/widget/LinearLayout;

.field scroll:Landroid/widget/ScrollView;

.field send:Landroid/widget/Button;

.field subtitle:Landroid/widget/TextView;

.field wm:Landroid/view/WindowManager;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mastermod/survey/ChatWindow$WindowManagerHolder-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mastermod/survey/ChatWindow$WindowManagerHolder;-><init>()V

    return-void
.end method
