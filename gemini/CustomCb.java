package com.mastermod.survey;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.Response;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * OkHttp SSE callback for CUSTOM providers.
 * openai=true  -> POST {base}/chat/completions (delta.content stream)
 * openai=false -> Gemini-compatible streamGenerateContent (candidates/parts text stream)
 */
public final class CustomCb implements Callback {

    private final Function1<String, Unit> onChunk;
    private final Function2<String, Object, Unit> onDone;
    private final boolean openai;
    private final String label;

    private final StringBuilder all = new StringBuilder();
    private boolean footerDone;
    private boolean finished;

    public CustomCb(Function1<String, Unit> onChunk, Function2<String, Object, Unit> onDone,
                    boolean openai, String label) {
        this.onChunk = onChunk;
        this.onDone = onDone;
        this.openai = openai;
        this.label = label;
    }

    private void fail(String code) {
        if (finished) {
            return;
        }
        finished = true;
        try {
            Object err = Class.forName("com.mastermod.survey.ServerClient$Err")
                    .getConstructor(String.class).newInstance(code);
            onDone.invoke(null, err);
        } catch (Throwable ignored) {
        }
    }

    private void complete() {
        if (finished) {
            return;
        }
        finished = true;
        try {
            onDone.invoke(all.toString(), null);
        } catch (Throwable ignored) {
        }
    }

    private void emit(String piece) {
        if (piece == null || piece.length() == 0) {
            return;
        }
        if (!footerDone) {
            footerDone = true;
            piece = "\n⚡ " + label + "\n" + piece;
        }
        all.append(piece);
        try {
            onChunk.invoke(piece);
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void onFailure(Call call, IOException e) {
        fail("network");
    }

    @Override
    public void onResponse(Call call, Response response) {
        try {
            if (!response.isSuccessful()) {
                int code = response.code();
                if (code == 401) {
                    fail("auth");
                } else if (code == 402) {
                    fail("payment");
                } else if (code == 403) {
                    fail("banned");
                } else if (code == 429) {
                    fail("limit");
                } else {
                    fail("err");
                }
                return;
            }
            BufferedReader r = new BufferedReader(new InputStreamReader(
                    response.body().byteStream(), StandardCharsets.UTF_8));
            String line;
            while ((line = r.readLine()) != null) {
                line = line.trim();
                if (line.length() == 0) {
                    continue;
                }
                if (!line.startsWith("data:")) {
                    // some servers send plain JSON (non-SSE)
                    handlePayload(line);
                    continue;
                }
                String payload = line.substring(5).trim();
                if ("[DONE]".equals(payload)) {
                    break;
                }
                handlePayload(payload);
            }
            r.close();
            complete();
        } catch (Throwable t) {
            fail("network");
        }
    }

    private void handlePayload(String payload) {
        try {
            if (payload.length() == 0 || payload.charAt(0) != '{') {
                return;
            }
            JSONObject o = new JSONObject(payload);
            if (o.has("error")) {
                fail("err");
                return;
            }
            if (openai) {
                JSONArray choices = o.optJSONArray("choices");
                if (choices != null && choices.length() > 0) {
                    JSONObject delta = choices.getJSONObject(0).optJSONObject("delta");
                    if (delta != null) {
                        String piece = delta.optString("content", "");
                        if (piece.length() > 0) {
                            emit(piece);
                        }
                    }
                }
            } else {
                JSONArray candidates = o.optJSONArray("candidates");
                if (candidates != null && candidates.length() > 0) {
                    JSONObject content = candidates.getJSONObject(0).optJSONObject("content");
                    if (content != null) {
                        JSONArray parts = content.optJSONArray("parts");
                        if (parts != null) {
                            for (int i = 0; i < parts.length(); i++) {
                                String piece = parts.getJSONObject(i).optString("text", "");
                                if (piece.length() > 0) {
                                    emit(piece);
                                }
                            }
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
