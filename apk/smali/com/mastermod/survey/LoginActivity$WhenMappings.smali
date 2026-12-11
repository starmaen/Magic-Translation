.class public final synthetic Lcom/mastermod/survey/LoginActivity$WhenMappings;
.super Ljava/lang/Object;
.source "LoginActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mastermod/survey/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I

.field public static final synthetic $EnumSwitchMapping$1:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    invoke-static {}, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->values()[Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->START_LOGIN:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    invoke-virtual {v2}, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v2, 0x2

    :try_start_1
    sget-object v3, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->OPEN_TELEGRAM:Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;

    invoke-virtual {v3}, Lcom/mastermod/survey/LoginActivity$AfterPermissionAction;->ordinal()I

    move-result v3

    aput v2, v0, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    sput-object v0, Lcom/mastermod/survey/LoginActivity$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-static {}, Lcom/mastermod/survey/LoginActivity$State;->values()[Lcom/mastermod/survey/LoginActivity$State;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_2
    sget-object v3, Lcom/mastermod/survey/LoginActivity$State;->WAITING:Lcom/mastermod/survey/LoginActivity$State;

    invoke-virtual {v3}, Lcom/mastermod/survey/LoginActivity$State;->ordinal()I

    move-result v3

    aput v1, v0, v3
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->IDLE:Lcom/mastermod/survey/LoginActivity$State;

    invoke-virtual {v1}, Lcom/mastermod/survey/LoginActivity$State;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->STARTING:Lcom/mastermod/survey/LoginActivity$State;

    invoke-virtual {v1}, Lcom/mastermod/survey/LoginActivity$State;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->OK:Lcom/mastermod/survey/LoginActivity$State;

    invoke-virtual {v1}, Lcom/mastermod/survey/LoginActivity$State;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v1, Lcom/mastermod/survey/LoginActivity$State;->ERROR:Lcom/mastermod/survey/LoginActivity$State;

    invoke-virtual {v1}, Lcom/mastermod/survey/LoginActivity$State;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    sput-object v0, Lcom/mastermod/survey/LoginActivity$WhenMappings;->$EnumSwitchMapping$1:[I

    return-void
.end method
