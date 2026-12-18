package com.mastermod.survey;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Reflection bridge to the running FloatingService.
 * Requires the `running` static field patched into FloatingService.smali.
 */
public final class Svc {

    private Svc() {
    }

    public static Object running() {
        try {
            return Class.forName("com.mastermod.survey.FloatingService")
                    .getField("running").get(null);
        } catch (Throwable t) {
            return null;
        }
    }

    /** true when the floating ball service is alive (the lens then reuses its capture). */
    public static boolean ballRunning() {
        return running() != null;
    }

    public static boolean triggerCapture() {
        try {
            Object s = running();
            if (s == null) {
                return false;
            }
            Method m = s.getClass().getDeclaredMethod("performCapture");
            m.setAccessible(true);
            m.invoke(s);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    public static void setPendingLabel(String label) {
        try {
            Object s = running();
            if (s == null) {
                return;
            }
            Field f = s.getClass().getDeclaredField("pendingLabel");
            f.setAccessible(true);
            f.set(s, label);
        } catch (Throwable ignored) {
        }
    }

    public static boolean moveBall(int x, int y) {
        try {
            Object s = running();
            if (s == null) {
                return false;
            }
            Field f = s.getClass().getDeclaredField("chatOverlay");
            f.setAccessible(true);
            Object co = f.get(s);
            if (co == null) {
                return false;
            }
            Method m = co.getClass().getMethod("moveBall", int.class, int.class);
            m.invoke(co, x, y);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }
}
