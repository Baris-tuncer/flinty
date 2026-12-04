import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

serve(async (req) => {
  try {
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) {
      return new Response(JSON.stringify({ error: "Unauthorized" }), { status: 401 });
    }

    const { messageId, targetLanguage } = await req.json();

    if (!messageId || !targetLanguage) {
      return new Response(
        JSON.stringify({ error: "messageId and targetLanguage required" }),
        { status: 400 }
      );
    }

    const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
    const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
    const adminClient = createClient(supabaseUrl, serviceRoleKey);

    // Fetch the message
    const { data: message, error: msgError } = await adminClient
      .from("messages")
      .select("content, translations")
      .eq("id", messageId)
      .single();

    if (msgError || !message) {
      return new Response(JSON.stringify({ error: "Message not found" }), {
        status: 404,
      });
    }

    // Check cache
    const translations = (message.translations as Record<string, string>) ?? {};
    if (translations[targetLanguage]) {
      return new Response(
        JSON.stringify({
          translation: translations[targetLanguage],
          cached: true,
        }),
        { headers: { "Content-Type": "application/json" }, status: 200 }
      );
    }

    // Call translation API
    // This is a placeholder for your preferred translation service
    // Options: Google Translate API, DeepL, LibreTranslate, etc.
    const translationApiKey = Deno.env.get("TRANSLATION_API_KEY");
    let translatedText: string;

    if (translationApiKey) {
      // Example using a generic translation API
      const response = await fetch(
        `https://translation.googleapis.com/language/translate/v2`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            q: message.content,
            target: targetLanguage,
            key: translationApiKey,
          }),
        }
      );
      const result = await response.json();
      translatedText =
        result?.data?.translations?.[0]?.translatedText ?? message.content;
    } else {
      // Fallback: return original with a note
      translatedText = `[Translation unavailable] ${message.content}`;
    }

    // Cache the translation
    translations[targetLanguage] = translatedText;
    await adminClient
      .from("messages")
      .update({ translations })
      .eq("id", messageId);

    return new Response(
      JSON.stringify({ translation: translatedText, cached: false }),
      { headers: { "Content-Type": "application/json" }, status: 200 }
    );
  } catch (error) {
    return new Response(
      JSON.stringify({ error: (error as Error).message }),
      { status: 500 }
    );
  }
});
