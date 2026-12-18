.class public final Lcom/mastermod/survey/CaptureService;
.super Landroid/app/Service;
.source "CaptureService.java"


# static fields
.field static final ACTION_START:Ljava/lang/String; = "com.mastermod.survey.CAPTURE_START"

.field private static final CHANNEL:Ljava/lang/String; = "magic_capture"

.field private static final IDLE_MS:J = 0x927c0L

.field private static final NOTIF_ID:I = 0x1e20

.field private static volatile instance:Lcom/mastermod/survey/CaptureService;

.field private static volatile pendingCapture:Z


# instance fields
.field private volatile bg:Landroid/os/Handler;

.field private display:Landroid/hardware/display/VirtualDisplay;

.field private h:I

.field private final idleStop:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field private volatile projection:Landroid/media/projection/MediaProjection;

.field private volatile reader:Landroid/media/ImageReader;

.field private released:Z

.field private thread:Landroid/os/HandlerThread;

.field private w:I


# direct methods
.method static bridge synthetic -$$Nest$mdoCapture(Lcom/mastermod/survey/CaptureService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->doCapture()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreleaseSession(Lcom/mastermod/survey/CaptureService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->releaseSession()V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 32
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    .line 52
    new-instance v0, Lcom/mastermod/survey/CaptureService$1;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/CaptureService$1;-><init>(Lcom/mastermod/survey/CaptureService;)V

    iput-object v0, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    return-void
.end method

.method public static cancelPending()V
    .registers 1

    .line 62
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mastermod/survey/CaptureService;->pendingCapture:Z

    .line 63
    return-void
.end method

.method private doCapture()V
    .registers 7

    .line 191
    nop

    .line 193
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    .line 194
    if-eqz v1, :cond_37

    .line 195
    invoke-static {v1}, Lcom/mastermod/survey/CaptureService;->drain(Landroid/media/ImageReader;)V

    .line 196
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->beforeCapture()V

    .line 197
    const-wide/16 v2, 0x1c2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 198
    nop

    .line 199
    const/4 v2, 0x0

    move-object v3, v0

    :goto_14
    const/16 v4, 0x19

    if-ge v2, v4, :cond_28

    if-nez v3, :cond_28

    .line 200
    invoke-virtual {v1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v3

    .line 201
    if-nez v3, :cond_25

    .line 202
    const-wide/16 v4, 0x50

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_38

    .line 199
    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 205
    :cond_28
    if-eqz v3, :cond_37

    .line 207
    :try_start_2a
    invoke-direct {p0, v3}, Lcom/mastermod/survey/CaptureService;->toJpeg(Landroid/media/Image;)[B

    move-result-object v0
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_32

    .line 209
    :try_start_2e
    invoke-virtual {v3}, Landroid/media/Image;->close()V

    .line 210
    goto :goto_37

    .line 209
    :catchall_32
    move-exception v1

    invoke-virtual {v3}, Landroid/media/Image;->close()V

    .line 210
    throw v1
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_38

    .line 214
    :cond_37
    :goto_37
    goto :goto_39

    .line 213
    :catchall_38
    move-exception v1

    .line 215
    :goto_39
    nop

    .line 216
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    new-instance v2, Lcom/mastermod/survey/CaptureService$4;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/CaptureService$4;-><init>(Lcom/mastermod/survey/CaptureService;[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 222
    return-void
.end method

.method private static drain(Landroid/media/ImageReader;)V
    .registers 2

    .line 226
    :try_start_0
    invoke-virtual {p0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v0

    .line 227
    :goto_4
    if-eqz v0, :cond_e

    .line 228
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 229
    invoke-virtual {p0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_f

    goto :goto_4

    .line 232
    :cond_e
    goto :goto_10

    .line 231
    :catchall_f
    move-exception p0

    .line 233
    :goto_10
    return-void
.end method

.method public static isActive()Z
    .registers 2

    .line 67
    sget-object v0, Lcom/mastermod/survey/CaptureService;->instance:Lcom/mastermod/survey/CaptureService;

    .line 68
    if-eqz v0, :cond_e

    iget-object v1, v0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    if-eqz v1, :cond_e

    iget-boolean v0, v0, Lcom/mastermod/survey/CaptureService;->released:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private promoteToForeground()V
    .registers 6

    .line 156
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/CaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 157
    const-string v1, "Magic Translation"

    const-string v2, "magic_capture"

    if-eqz v0, :cond_17

    .line 158
    new-instance v3, Landroid/app/NotificationChannel;

    const/4 v4, 0x2

    invoke-direct {v3, v2, v1, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 161
    :cond_17
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 162
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 163
    const-string v1, "\u062c\u0644\u0633\u0629 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629 \u0644\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629 \u0646\u0634\u0637\u0629"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 164
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 165
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 166
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/16 v3, 0x1e20

    if-lt v1, v2, :cond_42

    .line 167
    const/16 v1, 0x20

    invoke-virtual {p0, v3, v0, v1}, Lcom/mastermod/survey/CaptureService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_45

    .line 169
    :cond_42
    invoke-virtual {p0, v3, v0}, Lcom/mastermod/survey/CaptureService;->startForeground(ILandroid/app/Notification;)V

    .line 171
    :goto_45
    return-void
.end method

.method private declared-synchronized releaseSession()V
    .registers 5

    monitor-enter p0

    .line 256
    :try_start_1
    iget-boolean v0, p0, Lcom/mastermod/survey/CaptureService;->released:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_4c

    if-eqz v0, :cond_7

    .line 257
    monitor-exit p0

    return-void

    .line 259
    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lcom/mastermod/survey/CaptureService;->released:Z

    .line 260
    const/4 v1, 0x0

    sput-object v1, Lcom/mastermod/survey/CaptureService;->instance:Lcom/mastermod/survey/CaptureService;

    .line 261
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_4c

    .line 263
    :try_start_14
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->display:Landroid/hardware/display/VirtualDisplay;

    if-eqz v2, :cond_1d

    .line 264
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->display:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v2}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_1e

    .line 267
    :cond_1d
    goto :goto_1f

    .line 266
    :catchall_1e
    move-exception v2

    .line 269
    :goto_1f
    :try_start_1f
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    if-eqz v2, :cond_28

    .line 270
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    invoke-virtual {v2}, Landroid/media/ImageReader;->close()V
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_29

    .line 273
    :cond_28
    goto :goto_2a

    .line 272
    :catchall_29
    move-exception v2

    .line 274
    :goto_2a
    :try_start_2a
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    .line 275
    iput-object v1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_4c

    .line 277
    if-eqz v2, :cond_36

    .line 278
    :try_start_30
    invoke-virtual {v2}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_36

    .line 280
    :catchall_34
    move-exception v1

    goto :goto_37

    .line 281
    :cond_36
    :goto_36
    nop

    .line 283
    :goto_37
    :try_start_37
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_40

    .line 284
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_40
    .catchall {:try_start_37 .. :try_end_40} :catchall_41

    .line 287
    :cond_40
    goto :goto_42

    .line 286
    :catchall_41
    move-exception v1

    .line 289
    :goto_42
    :try_start_42
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/CaptureService;->stopForeground(Z)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 291
    goto :goto_47

    .line 290
    :catchall_46
    move-exception v0

    .line 292
    :goto_47
    :try_start_47
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->stopSelf()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4c

    .line 293
    monitor-exit p0

    return-void

    .line 255
    :catchall_4c
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static request(Landroid/content/Context;)Z
    .registers 4

    .line 74
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/CaptureService;->instance:Lcom/mastermod/survey/CaptureService;

    .line 75
    const/4 v1, 0x1

    if-eqz v0, :cond_11

    iget-object v2, v0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    if-eqz v2, :cond_11

    iget-boolean v2, v0, Lcom/mastermod/survey/CaptureService;->released:Z

    if-nez v2, :cond_11

    .line 76
    invoke-virtual {v0}, Lcom/mastermod/survey/CaptureService;->captureNow()V

    .line 77
    return v1

    .line 79
    :cond_11
    sput-boolean v1, Lcom/mastermod/survey/CaptureService;->pendingCapture:Z

    .line 80
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/mastermod/survey/CapturePermissionActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 81
    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 82
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 83
    return v1

    .line 84
    :catchall_23
    move-exception p0

    .line 85
    const/4 p0, 0x0

    sput-boolean p0, Lcom/mastermod/survey/CaptureService;->pendingCapture:Z

    .line 86
    return p0
.end method

.method private toJpeg(Landroid/media/Image;)[B
    .registers 7

    .line 236
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    .line 237
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 238
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v2

    .line 239
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result p1

    .line 240
    iget v3, p0, Lcom/mastermod/survey/CaptureService;->w:I

    mul-int/2addr v3, v2

    sub-int/2addr p1, v3

    .line 241
    iget v3, p0, Lcom/mastermod/survey/CaptureService;->w:I

    div-int v2, p1, v2

    add-int/2addr v3, v2

    iget v2, p0, Lcom/mastermod/survey/CaptureService;->h:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 242
    invoke-virtual {v2, v1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 243
    if-lez p1, :cond_32

    iget p1, p0, Lcom/mastermod/survey/CaptureService;->w:I

    iget v1, p0, Lcom/mastermod/survey/CaptureService;->h:I

    invoke-static {v2, v0, v0, p1, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_33

    :cond_32
    move-object p1, v2

    .line 244
    :goto_33
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 245
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x5a

    invoke-virtual {p1, v1, v3, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 246
    if-eq p1, v2, :cond_44

    .line 247
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 249
    :cond_44
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 250
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method captureNow()V
    .registers 6

    .line 176
    iget-object v0, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    .line 177
    if-eqz v0, :cond_23

    iget-boolean v1, p0, Lcom/mastermod/survey/CaptureService;->released:Z

    if-eqz v1, :cond_9

    goto :goto_23

    .line 180
    :cond_9
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 181
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    const-wide/32 v3, 0x927c0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 182
    new-instance v1, Lcom/mastermod/survey/CaptureService$3;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/CaptureService$3;-><init>(Lcom/mastermod/survey/CaptureService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 188
    return-void

    .line 178
    :cond_23
    :goto_23
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 94
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 1

    .line 151
    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->releaseSession()V

    .line 152
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 153
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 14

    .line 99
    const/4 p2, 0x2

    if-eqz p1, :cond_c4

    const-string p3, "com.mastermod.survey.CAPTURE_START"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_11

    goto/16 :goto_c4

    .line 103
    :cond_11
    invoke-static {}, Lcom/mastermod/survey/CaptureService;->isActive()Z

    move-result p3

    if-eqz p3, :cond_18

    .line 104
    return p2

    .line 107
    :cond_18
    const/4 p3, 0x0

    :try_start_19
    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->promoteToForeground()V

    .line 108
    const-string v0, "code"

    invoke-virtual {p1, v0, p3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 109
    const-string v1, "data"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 110
    const-string v1, "media_projection"

    .line 111
    invoke-virtual {p0, v1}, Lcom/mastermod/survey/CaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/projection/MediaProjectionManager;

    .line 112
    invoke-virtual {v1, v0, p1}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    .line 113
    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    if-eqz p1, :cond_b1

    .line 116
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "magic-capture"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    .line 117
    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 118
    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    .line 121
    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    new-instance v0, Lcom/mastermod/survey/CaptureService$2;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/CaptureService$2;-><init>(Lcom/mastermod/survey/CaptureService;)V

    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 128
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 129
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/CaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 130
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 131
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v0, p0, Lcom/mastermod/survey/CaptureService;->w:I

    .line 132
    iget v0, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/mastermod/survey/CaptureService;->h:I

    .line 133
    iget v0, p0, Lcom/mastermod/survey/CaptureService;->w:I

    iget v1, p0, Lcom/mastermod/survey/CaptureService;->h:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, p2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    .line 134
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    const-string v2, "MagicLens"

    iget v3, p0, Lcom/mastermod/survey/CaptureService;->w:I

    iget v4, p0, Lcom/mastermod/survey/CaptureService;->h:I

    iget v5, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    .line 135
    invoke-virtual {p1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    iget-object v9, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    .line 134
    const/16 v6, 0x10

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v9}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->display:Landroid/hardware/display/VirtualDisplay;

    .line 136
    sput-object p0, Lcom/mastermod/survey/CaptureService;->instance:Lcom/mastermod/survey/CaptureService;

    .line 137
    sget-boolean p1, Lcom/mastermod/survey/CaptureService;->pendingCapture:Z

    if-eqz p1, :cond_b0

    .line 138
    sput-boolean p3, Lcom/mastermod/survey/CaptureService;->pendingCapture:Z

    .line 139
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->captureNow()V

    .line 145
    :cond_b0
    goto :goto_c3

    .line 114
    :cond_b1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "no projection"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_b9
    .catchall {:try_start_19 .. :try_end_b9} :catchall_b9

    .line 141
    :catchall_b9
    move-exception p1

    .line 142
    sput-boolean p3, Lcom/mastermod/survey/CaptureService;->pendingCapture:Z

    .line 143
    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->releaseSession()V

    .line 144
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z

    .line 146
    :goto_c3
    return p2

    .line 100
    :cond_c4
    :goto_c4
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->stopSelf()V

    .line 101
    return p2
.end method
