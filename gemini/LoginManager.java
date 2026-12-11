package com.mastermod.survey;

import android.content.Context;
import android.content.SharedPreferences;

/** Local login state (no server). Persisted in prefs "magic_translation". */
public final class LoginManager {

    private static volatile Context appCtx;

    private LoginManager() {
    }

    public static void init(Context c) {
        try {
            appCtx = c.getApplicationContext();
        } catch (Throwable ignored) {
        }
    }

    private static SharedPreferences prefs() {
        return appCtx.getSharedPreferences("magic_translation", 0);
    }

    public static boolean isLoggedIn() {
        try {
            return prefs().getBoolean("logged_in", false);
        } catch (Throwable t) {
            return false;
        }
    }

    public static void login(String type, String email) {
        try {
            prefs().edit()
                    .putBoolean("logged_in", true)
                    .putString("login_type", type == null ? "guest" : type)
                    .putString("login_email", email == null ? "" : email)
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    public static void logout() {
        try {
            prefs().edit().putBoolean("logged_in", false).apply();
        } catch (Throwable ignored) {
        }
    }

    public static String getEmail() {
        try {
            return prefs().getString("login_email", "");
        } catch (Throwable t) {
            return "";
        }
    }

    public static String getType() {
        try {
            return prefs().getString("login_type", "guest");
        } catch (Throwable t) {
            return "guest";
        }
    }
}
