.class public final Lcom/mastermod/survey/CaptureService;
.super Landroid/app/Service;
.source "CaptureService.java"


# static fields
.field static final ACTION_START:Ljava/lang/String; = "com.mastermod.survey.CAPTURE_START"

.field private static final CHANNEL:Ljava/lang/String; = "magic_capture"

.field private static final IDLE_MS:J = 0x927c0L

.field private static final NOTIF_ID:I = 0x1e20

.field private static volatile instance:Lcom/mastermod/survey/CaptureService;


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

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    .line 51
    new-instance v0, Lcom/mastermod/survey/CaptureService$1;

    invoke-direct {v0, p0}, Lcom/mastermod/survey/CaptureService$1;-><init>(Lcom/mastermod/survey/CaptureService;)V

    iput-object v0, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    return-void
.end method

.method private doCapture()V
    .registers 7

    .line 171
    nop

    .line 173
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    .line 174
    if-eqz v1, :cond_37

    .line 175
    invoke-static {v1}, Lcom/mastermod/survey/CaptureService;->drain(Landroid/media/ImageReader;)V

    .line 176
    invoke-static {}, Lcom/mastermod/survey/LensOverlay;->beforeCapture()V

    .line 177
    const-wide/16 v2, 0x1c2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 178
    nop

    .line 179
    const/4 v2, 0x0

    move-object v3, v0

    :goto_14
    const/16 v4, 0x19

    if-ge v2, v4, :cond_28

    if-nez v3, :cond_28

    .line 180
    invoke-virtual {v1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v3

    .line 181
    if-nez v3, :cond_25

    .line 182
    const-wide/16 v4, 0x50

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_38

    .line 179
    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 185
    :cond_28
    if-eqz v3, :cond_37

    .line 187
    :try_start_2a
    invoke-direct {p0, v3}, Lcom/mastermod/survey/CaptureService;->toJpeg(Landroid/media/Image;)[B

    move-result-object v0
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_32

    .line 189
    :try_start_2e
    invoke-virtual {v3}, Landroid/media/Image;->close()V

    .line 190
    goto :goto_37

    .line 189
    :catchall_32
    move-exception v1

    invoke-virtual {v3}, Landroid/media/Image;->close()V

    .line 190
    throw v1
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_38

    .line 194
    :cond_37
    :goto_37
    goto :goto_39

    .line 193
    :catchall_38
    move-exception v1

    .line 195
    :goto_39
    nop

    .line 196
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    new-instance v2, Lcom/mastermod/survey/CaptureService$4;

    invoke-direct {v2, p0, v0}, Lcom/mastermod/survey/CaptureService$4;-><init>(Lcom/mastermod/survey/CaptureService;[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 202
    return-void
.end method

.method private static drain(Landroid/media/ImageReader;)V
    .registers 2

    .line 206
    :try_start_0
    invoke-virtual {p0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v0

    .line 207
    :goto_4
    if-eqz v0, :cond_e

    .line 208
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 209
    invoke-virtual {p0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_f

    goto :goto_4

    .line 212
    :cond_e
    goto :goto_10

    .line 211
    :catchall_f
    move-exception p0

    .line 213
    :goto_10
    return-void
.end method

.method private promoteToForeground()V
    .registers 6

    .line 136
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/mastermod/survey/CaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 137
    const-string v1, "Magic Translation"

    const-string v2, "magic_capture"

    if-eqz v0, :cond_17

    .line 138
    new-instance v3, Landroid/app/NotificationChannel;

    const/4 v4, 0x2

    invoke-direct {v3, v2, v1, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 141
    :cond_17
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 142
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 143
    const-string v1, "\u062c\u0644\u0633\u0629 \u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629 \u0644\u0644\u062a\u0631\u062c\u0645\u0629 \u0627\u0644\u062c\u0632\u0626\u064a\u0629 \u0646\u0634\u0637\u0629"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 144
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 145
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 146
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/16 v3, 0x1e20

    if-lt v1, v2, :cond_42

    .line 147
    const/16 v1, 0x20

    invoke-virtual {p0, v3, v0, v1}, Lcom/mastermod/survey/CaptureService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_45

    .line 149
    :cond_42
    invoke-virtual {p0, v3, v0}, Lcom/mastermod/survey/CaptureService;->startForeground(ILandroid/app/Notification;)V

    .line 151
    :goto_45
    return-void
.end method

.method private declared-synchronized releaseSession()V
    .registers 5

    monitor-enter p0

    .line 236
    :try_start_1
    iget-boolean v0, p0, Lcom/mastermod/survey/CaptureService;->released:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_4c

    if-eqz v0, :cond_7

    .line 237
    monitor-exit p0

    return-void

    .line 239
    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lcom/mastermod/survey/CaptureService;->released:Z

    .line 240
    const/4 v1, 0x0

    sput-object v1, Lcom/mastermod/survey/CaptureService;->instance:Lcom/mastermod/survey/CaptureService;

    .line 241
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_4c

    .line 243
    :try_start_14
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->display:Landroid/hardware/display/VirtualDisplay;

    if-eqz v2, :cond_1d

    .line 244
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->display:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v2}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_1e

    .line 247
    :cond_1d
    goto :goto_1f

    .line 246
    :catchall_1e
    move-exception v2

    .line 249
    :goto_1f
    :try_start_1f
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    if-eqz v2, :cond_28

    .line 250
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    invoke-virtual {v2}, Landroid/media/ImageReader;->close()V
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_29

    .line 253
    :cond_28
    goto :goto_2a

    .line 252
    :catchall_29
    move-exception v2

    .line 254
    :goto_2a
    :try_start_2a
    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    .line 255
    iput-object v1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_4c

    .line 257
    if-eqz v2, :cond_36

    .line 258
    :try_start_30
    invoke-virtual {v2}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_36

    .line 260
    :catchall_34
    move-exception v1

    goto :goto_37

    .line 261
    :cond_36
    :goto_36
    nop

    .line 263
    :goto_37
    :try_start_37
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_40

    .line 264
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_40
    .catchall {:try_start_37 .. :try_end_40} :catchall_41

    .line 267
    :cond_40
    goto :goto_42

    .line 266
    :catchall_41
    move-exception v1

    .line 269
    :goto_42
    :try_start_42
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/CaptureService;->stopForeground(Z)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 271
    goto :goto_47

    .line 270
    :catchall_46
    move-exception v0

    .line 272
    :goto_47
    :try_start_47
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->stopSelf()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4c

    .line 273
    monitor-exit p0

    return-void

    .line 235
    :catchall_4c
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static request(Landroid/content/Context;)Z
    .registers 4

    .line 63
    :try_start_0
    sget-object v0, Lcom/mastermod/survey/CaptureService;->instance:Lcom/mastermod/survey/CaptureService;

    .line 64
    const/4 v1, 0x1

    if-eqz v0, :cond_11

    iget-object v2, v0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    if-eqz v2, :cond_11

    iget-boolean v2, v0, Lcom/mastermod/survey/CaptureService;->released:Z

    if-nez v2, :cond_11

    .line 65
    invoke-virtual {v0}, Lcom/mastermod/survey/CaptureService;->captureNow()V

    .line 66
    return v1

    .line 68
    :cond_11
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/mastermod/survey/CapturePermissionActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 69
    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 70
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    .line 71
    return v1

    .line 72
    :catchall_21
    move-exception p0

    .line 73
    const/4 p0, 0x0

    return p0
.end method

.method private toJpeg(Landroid/media/Image;)[B
    .registers 7

    .line 216
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    .line 217
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 218
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v2

    .line 219
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result p1

    .line 220
    iget v3, p0, Lcom/mastermod/survey/CaptureService;->w:I

    mul-int/2addr v3, v2

    sub-int/2addr p1, v3

    .line 221
    iget v3, p0, Lcom/mastermod/survey/CaptureService;->w:I

    div-int v2, p1, v2

    add-int/2addr v3, v2

    iget v2, p0, Lcom/mastermod/survey/CaptureService;->h:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 222
    invoke-virtual {v2, v1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 223
    if-lez p1, :cond_32

    iget p1, p0, Lcom/mastermod/survey/CaptureService;->w:I

    iget v1, p0, Lcom/mastermod/survey/CaptureService;->h:I

    invoke-static {v2, v0, v0, p1, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_33

    :cond_32
    move-object p1, v2

    .line 224
    :goto_33
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 225
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x5a

    invoke-virtual {p1, v1, v3, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 226
    if-eq p1, v2, :cond_44

    .line 227
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 229
    :cond_44
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 230
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method captureNow()V
    .registers 6

    .line 156
    iget-object v0, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    .line 157
    if-eqz v0, :cond_23

    iget-boolean v1, p0, Lcom/mastermod/survey/CaptureService;->released:Z

    if-eqz v1, :cond_9

    goto :goto_23

    .line 160
    :cond_9
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 161
    iget-object v1, p0, Lcom/mastermod/survey/CaptureService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mastermod/survey/CaptureService;->idleStop:Ljava/lang/Runnable;

    const-wide/32 v3, 0x927c0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 162
    new-instance v1, Lcom/mastermod/survey/CaptureService$3;

    invoke-direct {v1, p0}, Lcom/mastermod/survey/CaptureService$3;-><init>(Lcom/mastermod/survey/CaptureService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 168
    return-void

    .line 158
    :cond_23
    :goto_23
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 81
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 1

    .line 131
    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->releaseSession()V

    .line 132
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 133
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 13

    .line 86
    const/4 p2, 0x2

    if-eqz p1, :cond_b5

    const-string p3, "com.mastermod.survey.CAPTURE_START"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_11

    goto/16 :goto_b5

    .line 91
    :cond_11
    :try_start_11
    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->promoteToForeground()V

    .line 92
    const-string p3, "code"

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    .line 93
    const-string v0, "data"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 94
    const-string v0, "media_projection"

    .line 95
    invoke-virtual {p0, v0}, Lcom/mastermod/survey/CaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    .line 96
    invoke-virtual {v0, p3, p1}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    .line 97
    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    if-eqz p1, :cond_a4

    .line 100
    new-instance p1, Landroid/os/HandlerThread;

    const-string p3, "magic-capture"

    invoke-direct {p1, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    .line 101
    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 102
    new-instance p1, Landroid/os/Handler;

    iget-object p3, p0, Lcom/mastermod/survey/CaptureService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    .line 105
    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    new-instance p3, Lcom/mastermod/survey/CaptureService$2;

    invoke-direct {p3, p0}, Lcom/mastermod/survey/CaptureService$2;-><init>(Lcom/mastermod/survey/CaptureService;)V

    iget-object v0, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    invoke-virtual {p1, p3, v0}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 112
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 113
    const-string p3, "window"

    invoke-virtual {p0, p3}, Lcom/mastermod/survey/CaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/WindowManager;

    .line 114
    invoke-interface {p3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 115
    iget p3, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p3, p0, Lcom/mastermod/survey/CaptureService;->w:I

    .line 116
    iget p3, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p3, p0, Lcom/mastermod/survey/CaptureService;->h:I

    .line 117
    iget p3, p0, Lcom/mastermod/survey/CaptureService;->w:I

    iget v0, p0, Lcom/mastermod/survey/CaptureService;->h:I

    const/4 v1, 0x1

    invoke-static {p3, v0, v1, p2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p3

    iput-object p3, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    .line 118
    iget-object v0, p0, Lcom/mastermod/survey/CaptureService;->projection:Landroid/media/projection/MediaProjection;

    const-string v1, "MagicLens"

    iget v2, p0, Lcom/mastermod/survey/CaptureService;->w:I

    iget v3, p0, Lcom/mastermod/survey/CaptureService;->h:I

    iget v4, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    iget-object p1, p0, Lcom/mastermod/survey/CaptureService;->reader:Landroid/media/ImageReader;

    .line 119
    invoke-virtual {p1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v6

    iget-object v8, p0, Lcom/mastermod/survey/CaptureService;->bg:Landroid/os/Handler;

    .line 118
    const/16 v5, 0x10

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object p1

    iput-object p1, p0, Lcom/mastermod/survey/CaptureService;->display:Landroid/hardware/display/VirtualDisplay;

    .line 120
    sput-object p0, Lcom/mastermod/survey/CaptureService;->instance:Lcom/mastermod/survey/CaptureService;

    .line 121
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->captureNow()V

    .line 125
    goto :goto_b4

    .line 98
    :cond_a4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p3, "no projection"

    invoke-direct {p1, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_ac
    .catchall {:try_start_11 .. :try_end_ac} :catchall_ac

    .line 122
    :catchall_ac
    move-exception p1

    .line 123
    invoke-direct {p0}, Lcom/mastermod/survey/CaptureService;->releaseSession()V

    .line 124
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/mastermod/survey/LensOverlay;->onCaptured([B)Z

    .line 126
    :goto_b4
    return p2

    .line 87
    :cond_b5
    :goto_b5
    invoke-virtual {p0}, Lcom/mastermod/survey/CaptureService;->stopSelf()V

    .line 88
    return p2
.end method
