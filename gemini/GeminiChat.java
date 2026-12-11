package com.mastermod.survey;

import java.util.List;

import android.content.Context;
import android.content.SharedPreferences;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import okhttp3.Call;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Direct Google Gemini client — multi-model + auto-fallback + settings-driven key/model.
 * Settings screen: GeminiSettings (key change + live verification + manual/auto model).
 * Chat commands: /نماذج  /موديل N  /تلقائي
 */
public final class GeminiChat {

    // ===== Default Gemini API key (used when user has not set one in settings) =====
    public static final String DEFAULT_API_KEY = "__PUT_YOUR_GEMINI_KEY_HERE__";

    /** Official model IDs (verified against generativelanguage.googleapis.com/v1beta/models). */
    public static final String[] MODELS = {
            "gemini-3.5-flash-lite",
            "gemini-3.5-flash",
            "gemini-3.6-flash",
            "gemini-3.7-flash",
            "gemini-3.8-flash",
            "gemini-4-neon",
            "gemini-4-argon",
            "gemini-4-hydrogen",
            "gemini-4-carbon",
            "gemini-3.1-flash-lite",
            "gemini-3.1-flash-image",
            "gemini-3-pro-image",
            "gemini-flash-lite-latest",
            "gemini-flash-latest",
            "gemini-pro-latest",
    };

    public static volatile int activeModel = 0;
    /** true = user picked a specific model (no fallback). false = automatic fallback chain. */
    public static volatile boolean fallbackOff = false;
    public static volatile String prefModel = "auto";

    /** Partial-translation lens: crop rect as screen fractions {x, y, w, h}. */
    public static volatile float[] cropRect;
    /** Partial-translation lens: prompt override for the next request. */
    public static volatile String overridePrompt;

    private static volatile Context appCtx;
    private static volatile String keyCache = null;

    private static final String BASE_URL =
            "https://generativelanguage.googleapis.com/v1beta/models/";

    static final MediaType JSON_TYPE =
            MediaType.parse("application/json; charset=utf-8");

    static final OkHttpClient CLIENT = new OkHttpClient.Builder()
            .connectTimeout(30, java.util.concurrent.TimeUnit.SECONDS)
            .readTimeout(180, java.util.concurrent.TimeUnit.SECONDS)
            .writeTimeout(60, java.util.concurrent.TimeUnit.SECONDS)
            .build();

    private GeminiChat() {
    }

    // ---------------- preferences ----------------

    public static void init(Context c) {
        try {
            appCtx = c.getApplicationContext();
            LoginManager.init(c);
            SharedPreferences p = prefs();
            keyCache = p.getString("api_key", "");
            applyModelInternal(p.getString("model", "auto"));
        } catch (Throwable ignored) {
        }
    }

    private static SharedPreferences prefs() {
        return appCtx.getSharedPreferences("magic_translation", 0);
    }

    public static void applyKey(String k) {
        keyCache = k == null ? "" : k.trim();
        try {
            prefs().edit().putString("api_key", keyCache).apply();
        } catch (Throwable ignored) {
        }
    }

    public static void applyModel(String m) {
        applyModelInternal(m);
        try {
            prefs().edit().putString("model", prefModel).apply();
        } catch (Throwable ignored) {
        }
    }

    private static void applyModelInternal(String m) {
        if (m == null || m.length() == 0 || "auto".equals(m)) {
            prefModel = "auto";
            fallbackOff = false;
            return;
        }
        int i = indexOf(m);
        if (i >= 0) {
            activeModel = i;
        }
        prefModel = m;
        fallbackOff = true;
    }

    public static String currentKey() {
        String k = keyCache;
        return (k == null || k.length() == 0) ? DEFAULT_API_KEY : k;
    }

    public static int indexOf(String model) {
        for (int i = 0; i < MODELS.length; i++) {
            if (MODELS[i].equals(model)) {
                return i;
            }
        }
        return -1;
    }

    // ---------------- partial-translation crop ----------------

    static byte[] cropJpeg(byte[] jpeg, float[] r) {
        try {
            android.graphics.Bitmap bmp = android.graphics.BitmapFactory
                    .decodeByteArray(jpeg, 0, jpeg.length);
            if (bmp == null) {
                return jpeg;
            }
            int W = bmp.getWidth();
            int H = bmp.getHeight();
            int x = Math.max(0, (int) (r[0] * W));
            int y = Math.max(0, (int) (r[1] * H));
            int w = Math.min(W - x, (int) (r[2] * W));
            int h = Math.min(H - y, (int) (r[3] * H));
            if (w <= 4 || h <= 4) {
                bmp.recycle();
                return jpeg;
            }
            android.graphics.Bitmap c = android.graphics.Bitmap.createBitmap(bmp, x, y, w, h);
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            c.compress(android.graphics.Bitmap.CompressFormat.JPEG, 88, bos);
            bmp.recycle();
            c.recycle();
            return bos.toByteArray();
        } catch (Throwable t) {
            return jpeg;
        }
    }

    // ---------------- failure helper ----------------

    private static void fail(Function2<String, Object, Unit> onDone, String code) {
        try {
            Object err = Class.forName("com.mastermod.survey.ServerClient$Err")
                    .getConstructor(String.class).newInstance(code);
            onDone.invoke(null, err);
        } catch (Throwable ignored) {
        }
    }

    // ---------------- chat commands ----------------

    private static boolean isListCmd(String c) {
        return c.equals("/m") || c.equalsIgnoreCase("/models") || c.equalsIgnoreCase("/model")
                || c.equals("/نماذج") || c.equals("/الموديلات") || c.equals("/الموديل")
                || c.equals("/النماذج") || c.equals("النماذج") || c.equals("الموديلات");
    }

    private static boolean isSwitchCmd(String c) {
        return c.startsWith("/موديل") || c.toLowerCase(java.util.Locale.US).startsWith("/model")
                || c.toLowerCase(java.util.Locale.US).startsWith("/m ");
    }

    private static boolean isAutoCmd(String c) {
        return c.equalsIgnoreCase("/auto") || c.equals("/تلقائي") || c.equals("/التلقائي");
    }

    private static void handleCommand(String cmd, Function1<String, Unit> onChunk,
                                      Function2<String, Object, Unit> onDone) {
        String reply;
        // custom provider aware commands
        try {
            if (appCtx != null) {
                ProviderStore.Provider prov = ProviderStore.getActive(appCtx);
                if (prov != null && !prov.builtin) {
                    reply = customCommand(prov, cmd);
                    onChunk.invoke(reply);
                    onDone.invoke(reply, null);
                    return;
                }
            }
        } catch (Throwable ignored) {
        }
        if (isListCmd(cmd)) {
            StringBuilder sb = new StringBuilder("النماذج — اكتب /موديل رقم أو /تلقائي:\n");
            sb.append("0) تلقائي — fallback chain");
            if ("auto".equals(prefModel)) {
                sb.append("  ← نشط ⭐");
            }
            sb.append('\n');
            for (int i = 0; i < MODELS.length; i++) {
                sb.append(i + 1).append(") ").append(MODELS[i]);
                if (!fallbackOff && i == activeModel) {
                    sb.append("  ← البداية ⭐");
                } else if (fallbackOff && i == activeModel) {
                    sb.append("  ← نشط ⭐");
                }
                sb.append('\n');
            }
            reply = sb.toString();
        } else if (isAutoCmd(cmd)) {
            applyModel("auto");
            reply = "✅ وضع تلقائي — سيتم اختيار النموذج الأسرع تلقائيًا مع fallback.";
        } else if (isSwitchCmd(cmd)) {
            String arg = cmd.trim();
            int sp = arg.indexOf(' ');
            arg = sp >= 0 ? arg.substring(sp + 1).trim() : "";
            int idx = -1;
            try {
                int n = Integer.parseInt(arg);
                if (n >= 1 && n <= MODELS.length) {
                    idx = n - 1;
                }
            } catch (NumberFormatException ignored) {
            }
            if (idx < 0) {
                idx = indexOf(arg);
            }
            if (idx >= 0) {
                applyModel(MODELS[idx]);
                reply = "✅ تم التبديل إلى النموذج " + (idx + 1) + " : " + MODELS[idx]
                        + "\n(تثبيت يدوي — بدون fallback)";
            } else {
                reply = "❌ رقم غير صحيح — اكتب /نماذج لعرض القائمة (مثال: /موديل 2 أو /تلقائي)";
            }
        } else {
            reply = "الأوامر المتاحة:\n/نماذج — عرض النماذج\n/موديل رقم — تغيير النموذج\n/تلقائي — الوضع التلقائي";
        }
        onChunk.invoke(reply);
        onDone.invoke(reply, null);
    }

    // ---------------- custom provider commands ----------------

    private static String customCommand(ProviderStore.Provider prov, String cmd) {
        String c = cmd.trim();
        if (isListCmd(c)) {
            List<String> models = new java.util.ArrayList<String>();
            try {
                JSONArray arr = new JSONArray(prov.modelsJson == null ? "[]" : prov.modelsJson);
                for (int i = 0; i < arr.length(); i++) {
                    models.add(arr.getString(i));
                }
            } catch (Throwable ignored) {
            }
            StringBuilder sb = new StringBuilder("نماذج المزود «" + prov.name + "» — اكتب /موديل رقم:\n");
            if (models.isEmpty()) {
                sb.append("(لم تُجلب النماذج بعد — عدّل المزود من الإعدادات لجلبها)\n");
                sb.append("النموذج الحالي: ").append(prov.model).append("  ← نشط ⭐");
                return sb.toString();
            }
            for (int i = 0; i < models.size(); i++) {
                sb.append(i + 1).append(") ").append(models.get(i));
                if (models.get(i).equals(prov.model)) {
                    sb.append("  ← نشط ⭐");
                }
                sb.append('\n');
            }
            return sb.toString();
        }
        if (isSwitchCmd(c)) {
            String arg = c;
            int sp = arg.indexOf(' ');
            arg = sp >= 0 ? arg.substring(sp + 1).trim() : "";
            List<String> models = new java.util.ArrayList<String>();
            try {
                JSONArray arr = new JSONArray(prov.modelsJson == null ? "[]" : prov.modelsJson);
                for (int i = 0; i < arr.length(); i++) {
                    models.add(arr.getString(i));
                }
            } catch (Throwable ignored) {
            }
            int idx = -1;
            try {
                int n = Integer.parseInt(arg);
                if (n >= 1 && n <= models.size()) {
                    idx = n - 1;
                }
            } catch (NumberFormatException ignored) {
            }
            if (idx < 0) {
                for (int i = 0; i < models.size(); i++) {
                    if (models.get(i).equalsIgnoreCase(arg)) {
                        idx = i;
                    }
                }
            }
            if (idx >= 0) {
                prov.model = models.get(idx);
                if (appCtx != null) {
                    ProviderStore.save(appCtx, prov);
                }
                return "✅ تم التبديل إلى النموذج: " + prov.model + "\n(المزود: " + prov.name + ")";
            }
            return "❌ رقم غير صحيح — اكتب /نماذج لعرض قائمة «" + prov.name + "»";
        }
        return "المزود النشط: «" + prov.name + "» • " + prov.model
                + "\nالأوامر: /نماذج — عرض النماذج • /موديل رقم — التبديل"
                + "\n(للتغيير إلى Google Gemini أو مزود آخر: الإعدادات ← المزودون)";
    }

    // ---------------- request dispatch with fallback ----------------

    static Call dispatch(final JSONObject body, final int modelIdx,
                         final Function1<String, Unit> onChunk,
                         final Function2<String, Object, Unit> onDone) {
        try {
            String model = MODELS[modelIdx];
            String url = BASE_URL + model + ":generateContent?key=" + currentKey();
            Request request = new Request.Builder()
                    .url(url)
                    .post(RequestBody.Companion.create(body.toString(), JSON_TYPE))
                    .build();
            Call call = CLIENT.newCall(request);
            call.enqueue(new GeminiCb(onChunk, onDone, body, modelIdx));
            return call;
        } catch (Throwable t) {
            fail(onDone, "network");
            return null;
        }
    }

    // ---------------- main entry (called from ServerClient.chat smali) ----------------

    public static Call start(String mode, List<?> history, String prompt, byte[] image,
                             String system, Function1<String, Unit> onChunk,
                             Function2<String, Object, Unit> onDone) {
        try {
            String trimmed = prompt == null ? "" : prompt.trim();
            if (trimmed.startsWith("/") || isListCmd(trimmed)) {
                handleCommand(trimmed, onChunk, onDone);
                return null;
            }

            // ---- multi-provider routing: custom provider active? ----
            try {
                if (appCtx != null) {
                    ProviderStore.Provider prov = ProviderStore.getActive(appCtx);
                    if (prov != null && !prov.builtin) {
                        return startCustom(prov, history, prompt, image, system, onChunk, onDone);
                    }
                }
            } catch (Throwable ignored) {
            }

            JSONArray contents = new JSONArray();

            // ---- history (last 24 turns) ----
            if (history != null) {
                int n = history.size();
                int from = Math.max(0, n - 24);
                for (int i = from; i < n; i++) {
                    Object item = history.get(i);
                    if (!(item instanceof kotlin.Pair)) {
                        continue;
                    }
                    kotlin.Pair<?, ?> pair = (kotlin.Pair<?, ?>) item;
                    String role = String.valueOf(pair.getFirst());
                    String text = String.valueOf(pair.getSecond());
                    String gemRole = ("model".equals(role) || "assistant".equals(role))
                            ? "model" : "user";

                    JSONObject part = new JSONObject();
                    part.put("text", text);
                    JSONArray parts = new JSONArray();
                    parts.put(part);

                    JSONObject msg = new JSONObject();
                    msg.put("role", gemRole);
                    msg.put("parts", parts);
                    contents.put(msg);
                }
            }

            // ---- partial-translation lens support ----
            byte[] effImage = image;
            if (cropRect != null && image != null && image.length > 0) {
                effImage = cropJpeg(image, cropRect);
                cropRect = null;
            }
            String effPrompt = prompt;
            if (overridePrompt != null) {
                effPrompt = overridePrompt;
                overridePrompt = null;
            }
            if (effPrompt == null || (effPrompt.length() == 0 && effImage != null)) {
                effPrompt = "اقرأ الشاشة وأجب.";
            }

            // ---- current turn (text + screenshot) ----
            JSONArray userParts = new JSONArray();
            JSONObject textPart = new JSONObject();
            textPart.put("text", effPrompt);
            userParts.put(textPart);

            if (effImage != null && effImage.length > 0) {
                JSONObject inline = new JSONObject();
                inline.put("mime_type", "image/jpeg");
                inline.put("data", okio.ByteString.of(effImage).base64());
                JSONObject imgPart = new JSONObject();
                imgPart.put("inline_data", inline);
                userParts.put(imgPart);
            }

            JSONObject userMsg = new JSONObject();
            userMsg.put("role", "user");
            userMsg.put("parts", userParts);
            contents.put(userMsg);

            // ---- system instruction ----
            JSONObject sysPart = new JSONObject();
            sysPart.put("text", system == null ? "" : system);
            JSONArray sysParts = new JSONArray();
            sysParts.put(sysPart);
            JSONObject sysInstr = new JSONObject();
            sysInstr.put("parts", sysParts);

            // ---- body ----
            JSONObject body = new JSONObject();
            body.put("systemInstruction", sysInstr);
            body.put("contents", contents);
            JSONObject genCfg = new JSONObject();
            genCfg.put("maxOutputTokens", 4096);
            body.put("generationConfig", genCfg);

            return dispatch(body, activeModel, onChunk, onDone);
        } catch (Throwable t) {
            fail(onDone, "network");
            return null;
        }
    }

    // ---------------- custom provider path (OpenAI-compatible / Gemini-compatible) ----------------

    private static Call startCustom(ProviderStore.Provider prov, List<?> history, String prompt,
                                    byte[] image, String system,
                                    Function1<String, Unit> onChunk,
                                    Function2<String, Object, Unit> onDone) {
        try {
            byte[] effImage = image;
            if (cropRect != null && image != null && image.length > 0) {
                effImage = cropJpeg(image, cropRect);
                cropRect = null;
            }
            String effPrompt = prompt;
            if (overridePrompt != null) {
                effPrompt = overridePrompt;
                overridePrompt = null;
            }
            if (effPrompt == null || (effPrompt.length() == 0 && effImage != null)) {
                effPrompt = "اقرأ الشاشة وأجب.";
            }

            String base = ProviderStore.normalizeBase(prov.baseUrl);
            String model = prov.model == null ? "" : prov.model.trim();
            if (model.length() == 0 || prov.apiKey == null || prov.apiKey.length() == 0) {
                fail(onDone, "nokey");
                return null;
            }

            boolean geminiFmt = "gemini".equals(prov.format);
            JSONObject body;
            String url;
            String auth = null;

            if (geminiFmt) {
                JSONArray contents = new JSONArray();
                if (history != null) {
                    int n = history.size();
                    int from = Math.max(0, n - 24);
                    for (int i = from; i < n; i++) {
                        Object item = history.get(i);
                        if (!(item instanceof kotlin.Pair)) {
                            continue;
                        }
                        kotlin.Pair<?, ?> pair = (kotlin.Pair<?, ?>) item;
                        String role = String.valueOf(pair.getFirst());
                        String text = String.valueOf(pair.getSecond());
                        JSONObject part = new JSONObject();
                        part.put("text", text);
                        JSONArray parts = new JSONArray();
                        parts.put(part);
                        JSONObject msg = new JSONObject();
                        msg.put("role", ("model".equals(role) || "assistant".equals(role))
                                ? "model" : "user");
                        msg.put("parts", parts);
                        contents.put(msg);
                    }
                }
                JSONArray userParts = new JSONArray();
                JSONObject textPart = new JSONObject();
                textPart.put("text", effPrompt == null ? "" : effPrompt);
                userParts.put(textPart);
                if (effImage != null && effImage.length > 0) {
                    JSONObject inline = new JSONObject();
                    inline.put("mime_type", "image/jpeg");
                    inline.put("data", okio.ByteString.of(effImage).base64());
                    JSONObject imgPart = new JSONObject();
                    imgPart.put("inline_data", inline);
                    userParts.put(imgPart);
                }
                JSONObject userMsg = new JSONObject();
                userMsg.put("role", "user");
                userMsg.put("parts", userParts);
                contents.put(userMsg);

                body = new JSONObject();
                if (system != null && system.length() > 0) {
                    JSONObject sysPart = new JSONObject();
                    sysPart.put("text", system);
                    JSONArray sysParts = new JSONArray();
                    sysParts.put(sysPart);
                    JSONObject sysInstr = new JSONObject();
                    sysInstr.put("parts", sysParts);
                    body.put("systemInstruction", sysInstr);
                }
                body.put("contents", contents);
                JSONObject genCfg = new JSONObject();
                genCfg.put("maxOutputTokens", 4096);
                body.put("generationConfig", genCfg);
                url = base + "/v1beta/models/" + model
                        + ":streamGenerateContent?alt=sse&key=" + prov.apiKey;
            } else {
                // OpenAI-compatible chat completions
                JSONArray messages = new JSONArray();
                if (system != null && system.length() > 0) {
                    messages.put(new JSONObject().put("role", "system").put("content", system));
                }
                if (history != null) {
                    int n = history.size();
                    int from = Math.max(0, n - 24);
                    for (int i = from; i < n; i++) {
                        Object item = history.get(i);
                        if (!(item instanceof kotlin.Pair)) {
                            continue;
                        }
                        kotlin.Pair<?, ?> pair = (kotlin.Pair<?, ?>) item;
                        String role = String.valueOf(pair.getFirst());
                        String text = String.valueOf(pair.getSecond());
                        String oaiRole = ("model".equals(role) || "assistant".equals(role))
                                ? "assistant" : "user";
                        messages.put(new JSONObject().put("role", oaiRole).put("content", text));
                    }
                }
                JSONObject userMsg = new JSONObject();
                userMsg.put("role", "user");
                if (effImage != null && effImage.length > 0) {
                    JSONArray content = new JSONArray();
                    content.put(new JSONObject().put("type", "text")
                            .put("text", effPrompt == null ? "" : effPrompt));
                    JSONObject img = new JSONObject();
                    img.put("url", "data:image/jpeg;base64,"
                            + okio.ByteString.of(effImage).base64());
                    content.put(new JSONObject().put("type", "image_url").put("image_url", img));
                    userMsg.put("content", content);
                } else {
                    userMsg.put("content", effPrompt == null ? "" : effPrompt);
                }
                messages.put(userMsg);

                body = new JSONObject();
                body.put("model", model);
                body.put("stream", true);
                body.put("max_tokens", 4096);
                body.put("messages", messages);
                url = base + "/chat/completions";
                auth = "Bearer " + prov.apiKey;
            }

            Request.Builder rb = new Request.Builder()
                    .url(url)
                    .post(RequestBody.Companion.create(body.toString(), JSON_TYPE));
            if (auth != null) {
                rb = rb.addHeader("Authorization", auth);
            }
            Call call = CLIENT.newCall(rb.build());
            call.enqueue(new CustomCb(onChunk, onDone, !geminiFmt,
                    model + " • " + prov.name));
            return call;
        } catch (Throwable t) {
            fail(onDone, "network");
            return null;
        }
    }
}
