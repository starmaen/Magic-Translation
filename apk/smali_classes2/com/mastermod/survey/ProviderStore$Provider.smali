.class public final Lcom/mastermod/survey/ProviderStore$Provider;
.super Ljava/lang/Object;
.source "ProviderStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mastermod/survey/ProviderStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Provider"
.end annotation


# instance fields
.field public apiKey:Ljava/lang/String;

.field public baseUrl:Ljava/lang/String;

.field public builtin:Z

.field public format:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public model:Ljava/lang/String;

.field public modelsJson:Ljava/lang/String;

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const-string v0, "builtin_gemini"

    iput-object v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->id:Ljava/lang/String;

    .line 43
    const-string v0, "Google Gemini"

    iput-object v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->name:Ljava/lang/String;

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->builtin:Z

    .line 45
    const-string v0, "gemini"

    iput-object v0, p0, Lcom/mastermod/survey/ProviderStore$Provider;->format:Ljava/lang/String;

    .line 46
    return-void
.end method
