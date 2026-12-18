package com.mastermod.survey;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.PixelFormat;
import android.hardware.display.VirtualDisplay;
import android.media.Image;
import android.media.ImageReader;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.view.WindowManager;

import java.io.ByteArrayOutputStream;
import java.nio.ByteBuffer;

/**
 * Standalone screen-capture session (independent of the floating ball).
 * Holds one MediaProjection + VirtualDisplay and returns a full-screen JPEG on demand
 * to {@link LensOverlay#onCaptured(byte[])}. Stops itself after 10 idle minutes.
 */
public final class CaptureService extends Service {

    static final String ACTION_START = "com.mastermod.survey.CAPTURE_START";
    private static final String CHANNEL = "magic_capture";
    private static final int NOTIF_ID = 7712;
    private static final long IDLE_MS = 10L * 60L * 1000L;

    private static volatile CaptureService instance;
    private static volatile boolean pendingCapture;

    private volatile MediaProjection projection;
    private volatile ImageReader reader;
    private VirtualDisplay display;
    private HandlerThread thread;
    private volatile Handler bg;
    private int w;
    private int h;
    private boolean released;
    private final Handler main = new Handler(Looper.getMainLooper());

    private final Runnable idleStop = new Runnable() {
        @Override
        public void run() {
            releaseSession();
        }
    };

    // ------------------------------------------------------------ public entry

    public static void cancelPending() {
        pendingCapture = false;
    }

    /** True when a live capture session already exists (no permission dialog needed). */
    public static boolean isActive() {
        CaptureService s = instance;
        return s != null && s.projection != null && !s.released;
    }

    /** Ask for one capture. Returns false only if we could not even start the flow. */
    public static boolean request(Context ctx) {
        try {
            CaptureService s = instance;
            if (s != null && s.projection != null && !s.released) {
                s.captureNow();
                return true;
            }
            pendingCapture = true;
            Intent i = new Intent(ctx, CapturePermissionActivity.class);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
            return true;
        } catch (Throwable t) {
            pendingCapture = false;
            return false;
        }
    }

    // ------------------------------------------------------------ service

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent == null || !ACTION_START.equals(intent.getAction())) {
            stopSelf();
            return START_NOT_STICKY;
        }
        if (isActive()) {
            return START_NOT_STICKY;
        }
        try {
            promoteToForeground();
            int code = intent.getIntExtra("code", 0);
            Intent data = (Intent) intent.getParcelableExtra("data");
            MediaProjectionManager mpm =
                    (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
            projection = mpm.getMediaProjection(code, data);
            if (projection == null) {
                throw new IllegalStateException("no projection");
            }
            thread = new HandlerThread("magic-capture");
            thread.start();
            bg = new Handler(thread.getLooper());

            // Android 14+: a callback MUST be registered before createVirtualDisplay
            projection.registerCallback(new MediaProjection.Callback() {
                @Override
                public void onStop() {
                    releaseSession();
                }
            }, bg);

            DisplayMetrics dm = new DisplayMetrics();
            WindowManager wmgr = (WindowManager) getSystemService(Context.WINDOW_SERVICE);
            wmgr.getDefaultDisplay().getRealMetrics(dm);
            w = dm.widthPixels;
            h = dm.heightPixels;
            reader = ImageReader.newInstance(w, h, PixelFormat.RGBA_8888, 2);
            display = projection.createVirtualDisplay("MagicLens", w, h, dm.densityDpi,
                    16 /* VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR */, reader.getSurface(), null, bg);
            instance = this;
            if (pendingCapture) {
                pendingCapture = false;
                captureNow();
            }
        } catch (Throwable t) {
            pendingCapture = false;
            releaseSession();
            LensOverlay.onCaptured(null);
        }
        return START_NOT_STICKY;
    }

    @Override
    public void onDestroy() {
        releaseSession();
        super.onDestroy();
    }

    private void promoteToForeground() {
        NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null) {
            nm.createNotificationChannel(new NotificationChannel(CHANNEL,
                    "Magic Translation", NotificationManager.IMPORTANCE_LOW));
        }
        Notification n = new Notification.Builder(this, CHANNEL)
                .setContentTitle("Magic Translation")
                .setContentText("جلسة التقاط الشاشة للترجمة الجزئية نشطة")
                .setSmallIcon(getApplicationInfo().icon)
                .build();
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(NOTIF_ID, n, 32 /* FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION */);
        } else {
            startForeground(NOTIF_ID, n);
        }
    }

    // ------------------------------------------------------------ capture

    void captureNow() {
        final Handler handler = bg;
        if (handler == null || released) {
            return;
        }
        main.removeCallbacks(idleStop);
        main.postDelayed(idleStop, IDLE_MS);
        handler.post(new Runnable() {
            @Override
            public void run() {
                doCapture();
            }
        });
    }

    private void doCapture() {
        byte[] out = null;
        try {
            ImageReader r = reader;
            if (r != null) {
                drain(r);
                LensOverlay.beforeCapture();      // hide the lens frame
                Thread.sleep(450);                // let the hidden frame reach the display
                Image img = null;
                for (int i = 0; i < 25 && img == null; i++) {
                    img = r.acquireLatestImage();
                    if (img == null) {
                        Thread.sleep(80);
                    }
                }
                if (img != null) {
                    try {
                        out = toJpeg(img);
                    } finally {
                        img.close();
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        final byte[] result = out;
        main.post(new Runnable() {
            @Override
            public void run() {
                LensOverlay.onCaptured(result);
            }
        });
    }

    private static void drain(ImageReader r) {
        try {
            Image old = r.acquireLatestImage();
            while (old != null) {
                old.close();
                old = r.acquireLatestImage();
            }
        } catch (Throwable ignored) {
        }
    }

    private byte[] toJpeg(Image img) {
        Image.Plane p = img.getPlanes()[0];
        ByteBuffer buf = p.getBuffer();
        int pixelStride = p.getPixelStride();
        int rowStride = p.getRowStride();
        int pad = rowStride - pixelStride * w;
        Bitmap full = Bitmap.createBitmap(w + pad / pixelStride, h, Bitmap.Config.ARGB_8888);
        full.copyPixelsFromBuffer(buf);
        Bitmap shot = pad > 0 ? Bitmap.createBitmap(full, 0, 0, w, h) : full;
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        shot.compress(Bitmap.CompressFormat.JPEG, 90, bos);
        if (shot != full) {
            shot.recycle();
        }
        full.recycle();
        return bos.toByteArray();
    }

    // ------------------------------------------------------------ cleanup

    private synchronized void releaseSession() {
        if (released) {
            return;
        }
        released = true;
        instance = null;
        main.removeCallbacks(idleStop);
        try {
            if (display != null) {
                display.release();
            }
        } catch (Throwable ignored) {
        }
        try {
            if (reader != null) {
                reader.close();
            }
        } catch (Throwable ignored) {
        }
        MediaProjection p = projection;
        projection = null;
        try {
            if (p != null) {
                p.stop();
            }
        } catch (Throwable ignored) {
        }
        try {
            if (thread != null) {
                thread.quitSafely();
            }
        } catch (Throwable ignored) {
        }
        try {
            stopForeground(true);
        } catch (Throwable ignored) {
        }
        stopSelf();
    }
}
