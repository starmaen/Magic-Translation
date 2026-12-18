package com.mastermod.survey;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.media.projection.MediaProjectionManager;
import android.os.Bundle;

/**
 * Transparent activity whose only job is to ask for the screen-capture permission
 * (MediaProjection) and hand the result to {@link CaptureService}.
 * Lets the partial-translation lens work WITHOUT the floating ball.
 */
public final class CapturePermissionActivity extends Activity {

    private static final int REQ = 7711;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            MediaProjectionManager mpm =
                    (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
            startActivityForResult(mpm.createScreenCaptureIntent(), REQ);
        } catch (Throwable t) {
            LensOverlay.onCaptured(null);
            finish();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ && resultCode == RESULT_OK && data != null) {
            try {
                Intent i = new Intent(this, CaptureService.class);
                i.setAction(CaptureService.ACTION_START);
                i.putExtra("code", resultCode);
                i.putExtra("data", data);
                startForegroundService(i);
                setResult(RESULT_OK, data);
            } catch (Throwable t) {
                LensOverlay.onCaptured(null);
                setResult(RESULT_CANCELED);
            }
        } else {
            CaptureService.cancelPending();
            LensOverlay.onCaptured(null);
            setResult(RESULT_CANCELED);
        }
        finish();
    }
}
