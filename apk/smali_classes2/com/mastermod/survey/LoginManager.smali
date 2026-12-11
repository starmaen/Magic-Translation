.class public final Lcom/mastermod/survey/LoginManager;
.super Ljava/lang/Object;
.source "LoginManager.java"


# static fields
.field private static volatile appCtx:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method public static getEmail()Ljava/lang/String;
    .registers 3

    .line 53
    const-string v0, ""

    :try_start_2
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "login_email"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_d

    return-object v0

    .line 54
    :catchall_d
    move-exception v1

    .line 55
    return-object v0
.end method

.method public static getType()Ljava/lang/String;
    .registers 3

    .line 61
    const-string v0, "guest"

    :try_start_2
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "login_type"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_d

    return-object v0

    .line 62
    :catchall_d
    move-exception v1

    .line 63
    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 1

    .line 16
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/mastermod/survey/LoginManager;->appCtx:Landroid/content/Context;
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    .line 18
    goto :goto_8

    .line 17
    :catchall_7
    move-exception p0

    .line 19
    :goto_8
    return-void
.end method

.method public static isLoggedIn()Z
    .registers 3

    .line 27
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "logged_in"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    return v0

    .line 28
    :catchall_c
    move-exception v1

    .line 29
    return v0
.end method

.method public static login(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 35
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "logged_in"

    .line 36
    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "login_type"

    .line 37
    if-nez p0, :cond_15

    const-string p0, "guest"

    :cond_15
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "login_email"

    .line 38
    if-nez p1, :cond_1f

    const-string p1, ""

    :cond_1f
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 39
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    .line 41
    goto :goto_28

    .line 40
    :catchall_27
    move-exception p0

    .line 42
    :goto_28
    return-void
.end method

.method public static logout()V
    .registers 3

    .line 46
    :try_start_0
    invoke-static {}, Lcom/mastermod/survey/LoginManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "logged_in"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 48
    goto :goto_14

    .line 47
    :catchall_13
    move-exception v0

    .line 49
    :goto_14
    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 22
    sget-object v0, Lcom/mastermod/survey/LoginManager;->appCtx:Landroid/content/Context;

    const-string v1, "magic_translation"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method
