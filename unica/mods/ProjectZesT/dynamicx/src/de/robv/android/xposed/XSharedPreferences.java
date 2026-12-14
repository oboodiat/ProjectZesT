package de.robv.android.xposed;

import android.content.Context;
import android.provider.Settings;
import io.dynamicmotion.zoryx.xposed.NativeDynamicXBridge;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

public class XSharedPreferences {
    public static final String SECURE_KEY = "unica_dynamicx_prefs";
    private volatile Map<String, Object> cached = buildDefaults();

    public XSharedPreferences(String packageName, String prefFileName) {
        reload();
    }

    private static Map<String, Object> buildDefaults() {
        Map<String, Object> m = new HashMap<>();
        // Keep DynamicX built-in app defaults; only apply lightweight GPU/CPU optimizations
        m.put("media_background_style", "classic");
        m.put("media_glow_enabled", Boolean.FALSE);
        m.put("triple_island_enabled", Boolean.FALSE);
        return m;
    }

    public void reload() {
        Map<String, Object> map = buildDefaults();
        Context ctx = NativeDynamicXBridge.getAppContext();
        if (ctx != null) {
            try {
                String raw = Settings.Secure.getString(ctx.getContentResolver(), SECURE_KEY);
                if (raw != null && !raw.isEmpty()) {
                    JSONObject obj = new JSONObject(raw);
                    Iterator<String> it = obj.keys();
                    while (it.hasNext()) {
                        String k = it.next();
                        Object v = obj.opt(k);
                        if (v != null && v != JSONObject.NULL) {
                            if (v instanceof Double) {
                                map.put(k, Float.valueOf(((Double) v).floatValue()));
                            } else {
                                map.put(k, v);
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        // Reflect live biometric detection (fingerprint vs face_id_compact) when mode is auto or unset
        Object curAuth = map.get("lock_auth_mode");
        if (curAuth == null || "auto".equals(curAuth)) {
            String detected = NativeDynamicXBridge.getDetectedAuthMode();
            if (detected != null) {
                map.put("lock_auth_mode", detected);
            }
        }
        cached = map;
    }

    public Map<String, ?> getAll() {
        return cached;
    }
}
