import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const EXPO_PUSH_URL = "https://exp.host/--/api/v2/push/send";

const TITLES: Record<string, string> = {
  en: "Welcome to Flinty!",
  tr: "Flinty'e hos geldin!",
  de: "Willkommen bei Flinty!",
  fr: "Bienvenue sur Flinty !",
  es: "Bienvenido a Flinty!",
};

const BODIES: Record<string, string> = {
  en: "Your profile is live! Start discovering people who match your vibe.",
  tr: "Profilin yayinda! Sana uygun profilleri kesfetmeye basla.",
  de: "Dein Profil ist online! Entdecke Menschen, die zu dir passen.",
  fr: "Ton profil est en ligne ! Decouvre des personnes qui te correspondent.",
  es: "Tu perfil esta activo! Empieza a descubrir personas afines a ti.",
};

serve(async (req) => {
  try {
    const { user_id } = await req.json();

    if (!user_id) {
      return new Response(
        JSON.stringify({ error: "user_id is required" }),
        { status: 400, headers: { "Content-Type": "application/json" } }
      );
    }

    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!
    );

    const { data: profile } = await supabase
      .from("profiles")
      .select("interface_language, expo_push_token")
      .eq("id", user_id)
      .single();

    if (!profile) {
      return new Response(
        JSON.stringify({ error: "Profile not found" }),
        { status: 404, headers: { "Content-Type": "application/json" } }
      );
    }

    const lang = profile.interface_language || "en";
    const title = TITLES[lang] ?? TITLES.en;
    const body = BODIES[lang] ?? BODIES.en;
    const data = { screen: "discover" };

    // Store in notifications table
    await supabase.from("notifications").insert({
      user_id,
      type: "welcome",
      title,
      body,
      data,
    });

    // Send push notification if token exists
    if (profile.expo_push_token) {
      try {
        const pushResponse = await fetch(EXPO_PUSH_URL, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            Accept: "application/json",
          },
          body: JSON.stringify({
            to: profile.expo_push_token,
            title,
            body,
            data,
            sound: "default",
            priority: "high",
          }),
        });
        if (!pushResponse.ok) {
          console.error("Push notification failed:", await pushResponse.text());
        }
      } catch (pushError) {
        console.error("Push notification error:", pushError);
      }
    }

    return new Response(
      JSON.stringify({ success: true }),
      { status: 200, headers: { "Content-Type": "application/json" } }
    );
  } catch (error) {
    return new Response(
      JSON.stringify({ error: (error as Error).message }),
      { status: 500, headers: { "Content-Type": "application/json" } }
    );
  }
});
