package com.mastermod.survey;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Magic Translation — multi-provider store.
 * Built-in Google Gemini plus any custom platform (OpenAI-compatible or Gemini-compatible):
 * name + base URL + API key, with auto model discovery and connection test.
 */
public final class ProviderStore {

    /** One AI provider (platform). */
    public static final class Provider {
        public String id;
        public String name;
        public String baseUrl;   // e.g. https://api.openai.com/v1  or  https://generativelanguage.googleapis.com
        public String apiKey;
        public String model;     // active model id
        public String format;    // "openai" | "gemini"
        public String modelsJson; // cached model id list, JSON array of strings
        public boolean builtin;

        public Provider() {
            id = "builtin_gemini";
            name = "Google Gemini";
            builtin = true;
            format = "gemini";
        }
    }

    private static final String PREFS = "magic_translation";
    private static final String KEY_PROVIDERS = "providers_json";
    private static final String KEY_ACTIVE = "active_provider_id";

    public static final String BUILTIN_ID = "builtin_gemini";

    private static final ExecutorService IO = Executors.newSingleThreadExecutor();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private ProviderStore() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    // ---------------------------------------------------------------- load/save

    public static Provider builtin() {
        Provider p = new Provider();
        p.id = BUILTIN_ID;
        p.name = "Google Gemini";
        p.baseUrl = "https://generativelanguage.googleapis.com";
        p.apiKey = "";
        p.model = "";
        p.format = "gemini";
        p.builtin = true;
        return p;
    }

    public static List<Provider> list(Context c) {
        List<Provider> out = new ArrayList<>();
        out.add(builtin());
        try {
            String raw = prefs(c).getString(KEY_PROVIDERS, "[]");
            JSONArray arr = new JSONArray(raw);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.getJSONObject(i);
                Provider p = new Provider();
                p.id = o.optString("id", UUID.randomUUID().toString());
                p.name = o.optString("name", "مزود");
                p.baseUrl = o.optString("base", "");
                p.apiKey = o.optString("key", "");
                p.model = o.optString("model", "");
                p.format = o.optString("format", "openai");
                p.modelsJson = o.optString("models", "[]");
                p.builtin = false;
                out.add(p);
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    public static Provider getActive(Context c) {
        String id = prefs(c).getString(KEY_ACTIVE, BUILTIN_ID);
        for (Provider p : list(c)) {
            if (p.id.equals(id)) {
                return p;
            }
        }
        return builtin();
    }

    public static String activeId(Context c) {
        return prefs(c).getString(KEY_ACTIVE, BUILTIN_ID);
    }

    public static void setActive(Context c, String id) {
        prefs(c).edit().putString(KEY_ACTIVE, id).apply();
    }

    public static void save(Context c, Provider p) {
        try {
            JSONArray arr = new JSONArray();
            for (Provider x : list(c)) {
                if (x.builtin || x.id.equals(p.id)) {
                    continue;
                }
                arr.put(toJson(x));
            }
            arr.put(toJson(p));
            prefs(c).edit().putString(KEY_PROVIDERS, arr.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    public static void delete(Context c, String id) {
        try {
            JSONArray arr = new JSONArray();
            for (Provider x : list(c)) {
                if (x.builtin || x.id.equals(id)) {
                    continue;
                }
                arr.put(toJson(x));
            }
            prefs(c).edit().putString(KEY_PROVIDERS, arr.toString()).apply();
            if (id.equals(activeId(c))) {
                setActive(c, BUILTIN_ID);
            }
        } catch (Throwable ignored) {
        }
    }

    private static JSONObject toJson(Provider p) {
        JSONObject o = new JSONObject();
        try {
            o.put("id", p.id);
            o.put("name", p.name);
            o.put("base", p.baseUrl);
            o.put("key", p.apiKey);
            o.put("model", p.model);
            o.put("format", p.format);
            o.put("models", p.modelsJson == null ? "[]" : p.modelsJson);
        } catch (Throwable ignored) {
        }
        return o;
    }

    // ---------------------------------------------------------------- network

    public interface Callback<T> {
        void onResult(boolean ok, T data, String error);
    }

    /** Normalize base url: strip trailing slashes and a trailing /v1 or /v1beta. */
    public static String normalizeBase(String base) {
        String b = base.trim();
        while (b.endsWith("/")) {
            b = b.substring(0, b.length() - 1);
        }
        return b;
    }

    /** Fetch model list on IO thread. Tries OpenAI /models then Gemini /v1beta/models. */
    public static void fetchModels(final Context c, final Provider p,
                                   final Callback<List<String>> cb) {
        IO.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    final List<String> models = fetchModelsSync(p);
                    p.modelsJson = new JSONArray(models).toString();
                    save(c, p);
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            cb.onResult(true, models, null);
                        }
                    });
                } catch (Throwable t) {
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            cb.onResult(false, null, String.valueOf(t));
                        }
                    });
                }
            }
        });
    }

    static List<String> fetchModelsSync(Provider p) throws Exception {
        String base = normalizeBase(p.baseUrl);
        String fmt = p.format;

        if (!"gemini".equals(fmt)) {
            // OpenAI-compatible: GET {base}/models
            try {
                String body = httpGet(base + "/models", "Bearer " + p.apiKey);
                JSONArray data = new JSONObject(body).optJSONArray("data");
                if (data != null && data.length() > 0) {
                    List<String> out = new ArrayList<>();
                    for (int i = 0; i < data.length(); i++) {
                        String id = data.getJSONObject(i).optString("id", "");
                        if (id.length() > 0) {
                            out.add(id);
                        }
                    }
                    if (!out.isEmpty()) {
                        if ("auto".equals(fmt)) {
                            p.format = "openai";
                        }
                        return out;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        if (!"openai".equals(fmt)) {
            // Gemini-compatible: GET {base}/v1beta/models?key=
            try {
                String body = httpGet(base + "/v1beta/models?key=" + p.apiKey, null);
                JSONArray data = new JSONObject(body).optJSONArray("models");
                if (data != null && data.length() > 0) {
                    List<String> out = new ArrayList<>();
                    for (int i = 0; i < data.length(); i++) {
                        String n = data.getJSONObject(i).optString("name", "");
                        if (n.startsWith("models/")) {
                            n = n.substring(7);
                        }
                        if (n.length() > 0) {
                            out.add(n);
                        }
                    }
                    if (!out.isEmpty()) {
                        if ("auto".equals(fmt)) {
                            p.format = "gemini";
                        }
                        return out;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        throw new Exception("تعذّر جلب قائمة النماذج — تحقق من الرابط والمفتاح");
    }

    /** Test connection on IO thread; returns a short reply or error. */
    public static void test(final Provider p, final Callback<String> cb) {
        IO.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    String model = p.model != null && p.model.length() > 0 ? p.model : null;
                    if (model == null) {
                        List<String> m = fetchModelsSync(p);
                        if (m.isEmpty()) {
                            throw new Exception("لا توجد نماذج");
                        }
                        model = m.get(0);
                    }
                    String reply;
                    if ("gemini".equals(p.format)) {
                        String base = normalizeBase(p.baseUrl);
                        JSONObject body = new JSONObject();
                        JSONArray contents = new JSONArray();
                        JSONObject user = new JSONObject();
                        user.put("role", "user");
                        JSONArray parts = new JSONArray();
                        parts.put(new JSONObject().put("text", "hi"));
                        user.put("parts", parts);
                        contents.put(user);
                        body.put("contents", contents);
                        body.put("generationConfig", new JSONObject().put("maxOutputTokens", 8));
                        String resp = httpPost(
                                base + "/v1beta/models/" + model + ":generateContent?key=" + p.apiKey,
                                body.toString(), null);
                        reply = new JSONObject(resp)
                                .getJSONArray("candidates").getJSONObject(0)
                                .getJSONObject("content").getJSONArray("parts")
                                .getJSONObject(0).optString("text", "ok");
                    } else {
                        String base = normalizeBase(p.baseUrl);
                        JSONObject body = new JSONObject();
                        body.put("model", model);
                        body.put("max_tokens", 8);
                        JSONArray messages = new JSONArray();
                        messages.put(new JSONObject().put("role", "user").put("content", "hi"));
                        body.put("messages", messages);
                        String resp = httpPost(base + "/chat/completions", body.toString(),
                                "Bearer " + p.apiKey);
                        reply = new JSONObject(resp)
                                .getJSONArray("choices").getJSONObject(0)
                                .getJSONObject("message").optString("content", "ok");
                    }
                    final String r = reply == null || reply.length() == 0 ? "✅ اتصال ناجح" : reply.trim();
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            cb.onResult(true, r, null);
                        }
                    });
                } catch (Throwable t) {
                    final String e = String.valueOf(t);
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            cb.onResult(false, null, e);
                        }
                    });
                }
            }
        });
    }

    // ---------------------------------------------------------------- http

    static String httpGet(String urlStr, String auth) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(urlStr).openConnection();
        conn.setRequestMethod("GET");
        conn.setConnectTimeout(15000);
        conn.setReadTimeout(20000);
        if (auth != null) {
            conn.setRequestProperty("Authorization", auth);
        }
        int code = conn.getResponseCode();
        BufferedReader r = new BufferedReader(new InputStreamReader(
                code < 400 ? conn.getInputStream() : conn.getErrorStream(), StandardCharsets.UTF_8));
        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = r.readLine()) != null) {
            sb.append(line);
        }
        r.close();
        conn.disconnect();
        if (code >= 400) {
            throw new Exception("HTTP " + code + ": " + sb.substring(0, Math.min(200, sb.length())));
        }
        return sb.toString();
    }

    static String httpPost(String urlStr, String jsonBody, String auth) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(urlStr).openConnection();
        conn.setRequestMethod("POST");
        conn.setConnectTimeout(15000);
        conn.setReadTimeout(30000);
        conn.setRequestProperty("Content-Type", "application/json");
        if (auth != null) {
            conn.setRequestProperty("Authorization", auth);
        }
        conn.setDoOutput(true);
        OutputStream os = conn.getOutputStream();
        os.write(jsonBody.getBytes(StandardCharsets.UTF_8));
        os.close();
        int code = conn.getResponseCode();
        BufferedReader r = new BufferedReader(new InputStreamReader(
                code < 400 ? conn.getInputStream() : conn.getErrorStream(), StandardCharsets.UTF_8));
        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = r.readLine()) != null) {
            sb.append(line);
        }
        r.close();
        conn.disconnect();
        if (code >= 400) {
            String msg = sb.substring(0, Math.min(300, sb.length()));
            if (code == 401) {
                throw new Exception("auth: " + msg);
            }
            if (code == 402) {
                throw new Exception("payment: " + msg);
            }
            if (code == 403) {
                throw new Exception("banned: " + msg);
            }
            if (code == 429) {
                throw new Exception("limit: " + msg);
            }
            throw new Exception("HTTP " + code + ": " + msg);
        }
        return sb.toString();
    }
}
