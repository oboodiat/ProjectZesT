package io.dynamicmotion.zoryx.xposed;

import android.app.Application;
import android.app.KeyguardManager;
import android.content.Context;
import android.database.ContentObserver;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XSharedPreferences;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import io.dynamicmotion.zoryx.ui.bridge.PrefsSyncProvider;

public final class NativeDynamicXBridge {
    private static final String TAG = "NativeDynamicXBridge";
    private static volatile Application sApp;
    private static volatile boolean sInitialized;
    private static volatile String sDetectedAuthMode = "face_id_compact";
    private static volatile long sAuthAnimUntilMs;
    private static volatile boolean sControlPanelOpen;
    private static final Paint GLOW_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint BAR_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF TMP_BOUNDS = new RectF();
    private static final RectF TMP_GLOW = new RectF();
    private static final RectF TMP_BAR = new RectF();

    static {
        GLOW_PAINT.setStyle(Paint.Style.FILL);
        GLOW_PAINT.setColor(0x55FFD60A);
        BAR_PAINT.setStyle(Paint.Style.FILL);
        BAR_PAINT.setColor(0xFFFFD60A);
    }

    private NativeDynamicXBridge() {}

    public static Context getAppContext() {
        return sApp;
    }

    public static String getDetectedAuthMode() {
        return sDetectedAuthMode;
    }

    public static boolean isMasterEnabled() {
        Context ctx = sApp;
        if (ctx == null) return true;
        try {
            return Settings.Secure.getInt(ctx.getContentResolver(), "unica_dynamic_island", 1) != 0;
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static boolean isKeyguardLocked() {
        Context ctx = sApp;
        if (ctx == null) return false;
        try {
            KeyguardManager km = (KeyguardManager) ctx.getSystemService(Context.KEYGUARD_SERVICE);
            return km != null && km.isKeyguardLocked();
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void setPanelOpen(boolean open) {
        sControlPanelOpen = open;
    }

    /**
     * Returns true when Dynamic Island should be suppressed on the lock screen
     * (i.e. on keyguard and NOT showing a Fingerprint/Face auth animation),
     * when Control Center / Notification Center is open, or when master toggle is OFF.
     */
    public static boolean shouldSuppressDraw(View host) {
        if (!isMasterEnabled()) return true;
        if (sControlPanelOpen) return true;
        if (isKeyguardLocked() && SystemClock.uptimeMillis() > sAuthAnimUntilMs) {
            return true;
        }
        return false;
    }

    public static void onFaceAuthenticated() {
        sDetectedAuthMode = "face_id_compact";
        sAuthAnimUntilMs = SystemClock.uptimeMillis() + 3000L;
        notifyPrefsChanged();
    }

    public static void onFingerprintAuthenticated() {
        sDetectedAuthMode = "fingerprint";
        sAuthAnimUntilMs = SystemClock.uptimeMillis() + 3000L;
        notifyPrefsChanged();
    }

    public static void notifyPrefsChanged() {
        Context ctx = sApp;
        if (ctx == null) return;
        try {
            ctx.getContentResolver().notifyChange(PrefsSyncProvider.oo, null);
        } catch (Throwable ignored) {
        }
    }

    public static void initSystemUi(Application app) {
        if (app == null || sInitialized) return;
        sInitialized = true;
        sApp = app;
        try {
            Handler main = new Handler(Looper.getMainLooper());
            ContentObserver obs = new ContentObserver(main) {
                @Override
                public void onChange(boolean selfChange) {
                    notifyPrefsChanged();
                }
            };
            app.getContentResolver().registerContentObserver(
                    Settings.Secure.getUriFor(XSharedPreferences.SECURE_KEY), false, obs);
            app.getContentResolver().registerContentObserver(
                    Settings.Secure.getUriFor("unica_dynamic_island"), false, obs);

            XC_LoadPackage.LoadPackageParam lpp = new XC_LoadPackage.LoadPackageParam();
            lpp.packageName = "com.android.systemui";
            lpp.processName = "com.android.systemui";
            lpp.classLoader = app.getClassLoader();
            lpp.appInfo = app.getApplicationInfo();
            lpp.isFirstApplication = true;

            Class<?> entryCls = Class.forName(
                    "io.dynamicmotion.zoryx.xposed.Entry", true, app.getClassLoader());
            IXposedHookLoadPackage entry =
                    (IXposedHookLoadPackage) entryCls.getDeclaredConstructor().newInstance();
            entry.handleLoadPackage(lpp);

            XposedBridge.dispatchBefore(
                    "android.app.Instrumentation#callApplicationOnCreate", null, app);
            XposedBridge.dispatchAfterVoid(
                    "android.app.Instrumentation#callApplicationOnCreate", null, app);
            Log.i(TAG, "DynamicX 2.5.1 native SystemUI host initialized");
        } catch (Throwable t) {
            Log.e(TAG, "Failed to initialize DynamicX 2.5.1 native host", t);
        }
    }

    /**
     * Draws the small glowing indicator pill centered below the Dynamic Island pill
     * ONLY while Dynamic Island is actively showing content; hides automatically when idle/inactive
     * or suppressed on the lock screen.
     */
    public static void drawActiveIndicator(View host, Canvas canvas, Path pillPath) {
        if (host == null || canvas == null || pillPath == null) return;
        if (shouldSuppressDraw(host)) return;
        if (host.getVisibility() != View.VISIBLE || host.getAlpha() <= 0.05f) return;

        TMP_BOUNDS.setEmpty();
        pillPath.computeBounds(TMP_BOUNDS, true);
        float density = host.getResources().getDisplayMetrics().density;
        float w = TMP_BOUNDS.width();
        float h = TMP_BOUNDS.height();
        // Idle camera pill is narrow (~80-115dp); active compact/expanded island is wider (>124dp).
        if (w <= 124f * density || h < 22f * density) return;

        float cx = TMP_BOUNDS.centerX();
        float barW = 28f * density;
        float barH = 3.5f * density;
        float gap = 5f * density;
        float top = TMP_BOUNDS.bottom + gap;
        if (top + barH + 3f * density > host.getHeight()) return;

        float glowPadX = 3f * density;
        float glowPadY = 2f * density;
        TMP_GLOW.set(
                cx - barW * 0.5f - glowPadX,
                top - glowPadY,
                cx + barW * 0.5f + glowPadX,
                top + barH + glowPadY);
        canvas.drawRoundRect(
                TMP_GLOW, (barH + glowPadY * 2f) * 0.5f, (barH + glowPadY * 2f) * 0.5f, GLOW_PAINT);

        TMP_BAR.set(cx - barW * 0.5f, top, cx + barW * 0.5f, top + barH);
        canvas.drawRoundRect(TMP_BAR, barH * 0.5f, barH * 0.5f, BAR_PAINT);
    }

    public static void onOngoingActivityInit(Object self) {
        XposedBridge.dispatchAfterVoid(
                "com.android.systemui.statusbar.phone.ongoingactivity.OngoingActivityController#<init>",
                self);
    }

    public static void onAfter0(String key, Object thisObj) {
        XposedBridge.dispatchBefore(key, thisObj);
        XposedBridge.dispatchAfterVoid(key, thisObj);
    }

    public static void onAfter1(String key, Object thisObj, Object a0) {
        XposedBridge.dispatchBefore(key, thisObj, a0);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0);
    }

    public static void onAfter2(String key, Object thisObj, Object a0, Object a1) {
        XposedBridge.dispatchBefore(key, thisObj, a0, a1);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0, a1);
    }

    public static void onAfter3(String key, Object thisObj, Object a0, Object a1, Object a2) {
        XposedBridge.dispatchBefore(key, thisObj, a0, a1, a2);
        XposedBridge.dispatchAfterVoid(key, thisObj, a0, a1, a2);
    }

    public static XC_MethodHook.MethodHookParam onBefore0(String key, Object thisObj) {
        return XposedBridge.dispatchBefore(key, thisObj);
    }

    public static XC_MethodHook.MethodHookParam onBefore1(String key, Object thisObj, Object a0) {
        return XposedBridge.dispatchBefore(key, thisObj, a0);
    }

    public static XC_MethodHook.MethodHookParam onBefore2(
            String key, Object thisObj, Object a0, Object a1) {
        return XposedBridge.dispatchBefore(key, thisObj, a0, a1);
    }
}
