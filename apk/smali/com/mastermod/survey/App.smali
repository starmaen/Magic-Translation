.class public final Lcom/mastermod/survey/App;
.super Landroid/app/Application;
.source "App.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/mastermod/survey/App;",
        "Landroid/app/Application;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    .line 7
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 8
    sget-object v0, Lcom/mastermod/survey/AuthManager;->INSTANCE:Lcom/mastermod/survey/AuthManager;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/mastermod/survey/AuthManager;->init(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/mastermod/survey/GeminiChat;->init(Landroid/content/Context;)V

    return-void
.end method
