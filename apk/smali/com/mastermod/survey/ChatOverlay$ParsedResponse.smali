.class final Lcom/mastermod/survey/ChatOverlay$ParsedResponse;
.super Ljava/lang/Object;
.source "ChatOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mastermod/survey/ChatOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ParsedResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0012\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0007H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00072\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/mastermod/survey/ChatOverlay$ParsedResponse;",
        "",
        "translation",
        "",
        "answer",
        "other",
        "hasTranslationHeading",
        "",
        "hasAnswerHeading",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V",
        "getTranslation",
        "()Ljava/lang/String;",
        "getAnswer",
        "getOther",
        "getHasTranslationHeading",
        "()Z",
        "getHasAnswerHeading",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "hashCode",
        "",
        "toString",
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


# instance fields
.field private final answer:Ljava/lang/String;

.field private final hasAnswerHeading:Z

.field private final hasTranslationHeading:Z

.field private final other:Ljava/lang/String;

.field private final translation:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 1

    const-string v0, "translation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "answer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 946
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 947
    iput-object p1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    .line 948
    iput-object p2, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    .line 949
    iput-object p3, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    .line 950
    iput-boolean p4, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    .line 951
    iput-boolean p5, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/mastermod/survey/ChatOverlay$ParsedResponse;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZILjava/lang/Object;)Lcom/mastermod/survey/ChatOverlay$ParsedResponse;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-object p3, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget-boolean p4, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget-boolean p5, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    :cond_4
    move p6, p4

    move p7, p5

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/mastermod/survey/ChatOverlay$ParsedResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    return p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    return p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/mastermod/survey/ChatOverlay$ParsedResponse;
    .locals 6

    const-string p0, "translation"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "answer"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "other"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    iget-object v3, p1, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    iget-object v3, p1, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    iget-object v3, p1, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    iget-boolean v3, p1, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    iget-boolean p1, p1, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getAnswer()Ljava/lang/String;
    .locals 0

    .line 948
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    return-object p0
.end method

.method public final getHasAnswerHeading()Z
    .locals 0

    .line 951
    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    return p0
.end method

.method public final getHasTranslationHeading()Z
    .locals 0

    .line 950
    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    return p0
.end method

.method public final getOther()Ljava/lang/String;
    .locals 0

    .line 949
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    return-object p0
.end method

.method public final getTranslation()Ljava/lang/String;
    .locals 0

    .line 947
    iget-object p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->translation:Ljava/lang/String;

    iget-object v1, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->answer:Ljava/lang/String;

    iget-object v2, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->other:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasTranslationHeading:Z

    iget-boolean p0, p0, Lcom/mastermod/survey/ChatOverlay$ParsedResponse;->hasAnswerHeading:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ParsedResponse(translation="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", answer="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", other="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasTranslationHeading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasAnswerHeading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
