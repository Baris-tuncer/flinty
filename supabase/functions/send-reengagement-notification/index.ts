import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const EXPO_PUSH_URL = "https://exp.host/--/api/v2/push/send";
const BATCH_SIZE = 100;
const INACTIVE_DAYS = 3;

interface ExpoPushMessage {
  to: string;
  title: string;
  body: string;
  data?: Record<string, unknown>;
  sound: "default";
  priority: "high";
}

const TITLES: Record<string, string> = {
  en: "We miss you!",
  tr: "Seni ozledik!",
  de: "Wir vermissen dich!",
  fr: "Tu nous manques !",
  es: "Te echamos de menos!",
};

const BODIES: Record<string, string> = {
  en: "New profiles are waiting for you. Come back and discover them!",
  tr: "Yeni profiller seni bekliyor. Gel ve kesfet!",
  de: "Neue Profile warten auf dich. Komm zuruck und entdecke sie!",
  fr: "De nouveaux profils t'attendent. Reviens les decouvrir !",
  es: "Nuevos perfiles te esperan. Vuelve y descubrelos!",
};

serve(async (_req) => {
  try {
    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!
    );

    // Find users inactive for 3+ days
    const cutoffDate = new Date(
      Date.now() - INACTIVE_DAYS * 24 * 60 * 60 * 1000
    ).toISOString();

    const { data: users, error } = await supabase
      .from("profiles")
      .select("id, interface_language, expo_push_token, last_active")
      .not("expo_push_token", "is", null)
      .eq("is_active", true)
      .eq("is_onboarded", true)
      .lt("last_active", cutoffDate);

    if (error || !users || users.length === 0) {
      return new Response(
        JSON.stringify({ message: "No inactive users to notify", error }),
        { status: 200, headers: { "Content-Type": "application/json" } }
      );
    }

    const messages: ExpoPushMessage[] = [];
    const notificationRows: { user_id: string; type: string; title: string; body: string; data: Record<string, unknown> }[] = [];

    for (const user of users) {
      const lang = user.interface_language || "en";
      const title = TITLES[lang] ?? TITLES.en;
      const body = BODIES[lang] ?? BODIES.en;
      const data = { screen: "discover" };

      messages.push({
        to: user.expo_push_token,
        title,
        body,
        data,
        sound: "default",
        priority: "high",
      });

      notificationRows.push({
        user_id: user.id,
        type: "reengagement",
        title,
        body,
        data,
      });
    }

    // Store in notifications table
    if (notificationRows.length > 0) {
      await supabase.from("notifications").insert(notificationRows);
    }

    // Send push notifications in batches
    let sent = 0;
    for (let i = 0; i < messages.length; i += BATCH_SIZE) {
      const batch = messages.slice(i, i + BATCH_SIZE);
      const response = await fetch(EXPO_PUSH_URL, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Accept: "application/json",
        },
        body: JSON.stringify(batch),
      });

      if (response.ok) {
        sent += batch.length;
      }
    }

    return new Response(
      JSON.stringify({
        success: true,
        inactive_users: users.length,
        sent,
      }),
      { status: 200, headers: { "Content-Type": "application/json" } }
    );
  } catch (error) {
    return new Response(
      JSON.stringify({ error: (error as Error).message }),
      { status: 500, headers: { "Content-Type": "application/json" } }
    );
  }
});
