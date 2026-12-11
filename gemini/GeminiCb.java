package com.mastermod.survey;

import java.io.IOException;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.Response;
import okhttp3.ResponseBody;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * OkHttp callback for Google Gemini generateContent.
 * On retryable errors (404/429/5xx) it falls back to the NEXT model in the chain.
 */
public final class GeminiCb implements Callback {

    private final Function1<String, Unit> onChunk;
    private final Function2<String, Object, Unit> onDone;
    private final JSONObject body;
    private final int modelIdx;

    public GeminiCb(Function1<String, Unit> onChunk, Function2<String, Object, Unit> onDone,
                    JSONObject body, int modelIdx) {
        this.onChunk = onChunk;
        this.onDone = onDone;
        this.body = body;
        this.modelIdx = modelIdx;
    }

    private void fail(String code) {
        try {
            Object err = Class.forName("com.mastermod.survey.ServerClient$Err")
                    .getConstructor(String.class).newInstance(code);
            onDone.invoke(null, err);
        } catch (Throwable ignored) {
        }
    }

    private boolean tryFallback() {
        if (GeminiChat.fallbackOff) {
            return false; // manual model chosen by user — no silent switching
        }
        int next = modelIdx + 1;
        if (next < GeminiChat.MODELS.length) {
            GeminiChat.dispatch(body, next, onChunk, onDone);
            return true;
        }
        return false;
    }

    @Override
    public void onFailure(Call call, IOException e) {
        fail("network");
    }

    @Override
    public void onResponse(Call call, Response response) {
        try {
            ResponseBody rb = response.body();
            String raw = rb != null ? rb.string() : "";

            if (!response.isSuccessful()) {
                int c = response.code();
                if (c == 404 || c == 429 || c >= 500) {
                    if (tryFallback()) {
                        return;
                    }
                    if (c == 429) {
                        fail("limit");
                    } else if (c >= 500) {
                        fail("busy");
                    } else {
                        fail("network");
                    }
                } else if (c == 401 || c == 403) {
                    fail("auth");
                } else if (c == 402) {
                    fail("payment");
                } else {
                    fail("network");
                }
                return;
            }

            JSONObject root = new JSONObject(raw);
            StringBuilder sb = new StringBuilder();
            JSONArray candidates = root.optJSONArray("candidates");
            if (candidates != null && candidates.length() > 0) {
                JSONObject cand = candidates.getJSONObject(0);
                JSONObject content = cand.optJSONObject("content");
                if (content != null) {
                    JSONArray parts = content.optJSONArray("parts");
                    if (parts != null) {
                        for (int i = 0; i < parts.length(); i++) {
                            sb.append(parts.getJSONObject(i).optString("text", ""));
                        }
                    }
                }
            }

            String text = sb.toString();
            if (text.length() == 0) {
                text = "لم أستطع قراءة شيء.";
            }
            onChunk.invoke(text);
            onDone.invoke(text, null);
        } catch (Throwable t) {
            fail("network");
        }
    }
}
