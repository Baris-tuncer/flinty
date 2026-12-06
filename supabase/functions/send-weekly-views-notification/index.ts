import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const EXPO_PUSH_URL = "https://exp.host/--/api/v2/push/send";
const BATCH_SIZE = 100;

interface ExpoPushMessage {
  to: string;
  title: string;
  body: string;
  data?: Record<string, unknown>;
  sound: "default";
  priority: "high";
}

const TITLES: Record<string, string> = {
  en: "Your Weekly Views",
  tr: "Haftalik Goruntulenmeleriniz",
  de: "Ihre wochentlichen Aufrufe",
  fr: "Vos vues de la semaine",
  es: "Tus vistas semanales",
};

const BODIES: Record<string, string> = {
  en: "Your profile was viewed {{count}} times this week! Open Flinty to see who's interested.",
  tr: "Profiliniz bu hafta {{count}} kez goruntulendi! Kimlerin ilgilendigi gormek icin Flinty'yi acin.",
  de: "Ihr Profil wurde diese Woche {{count}} Mal angesehen! Offnen Sie Flinty.",
  fr: "Votre profil a ete vu {{count}} fois cette semaine ! Ouvrez Flinty.",
  es: "Tu perfil fue visto {{count}} veces esta semana! Abre Flinty.",
};

serve(async (_req) => {
  try {
    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!
    );

    // Get all active users with push tokens
    const { data: users, error: usersError } = await supabase
      .from("profiles")
      .select("id, interface_language, expo_push_token")
      .not("expo_push_token", "is", null)
      .eq("is_active", true);

    if (usersError || !users || users.length === 0) {
      return new Response(
        JSON.stringify({ message: "No users to notify", error: usersError }),
        { status: 200, headers: { "Content-Type": "application/json" } }
      );
    }

    const messages: ExpoPushMessage[] = [];
    const notificationRows: { user_id: string; type: string; title: string; body: string; data: Record<string, unknown> }[] = [];

    for (const user of users) {
      const { data: viewCount } = await supabase.rpc("get_weekly_view_count", {
        p_user_id: user.id,
      });

      if (viewCount && viewCount > 0) {
        const lang = user.interface_language || "en";
        const title = TITLES[lang] ?? TITLES.en;
        const bodyTemplate = BODIES[lang] ?? BODIES.en;
        const body = bodyTemplate.replace("{{count}}", String(viewCount));
        const data = { screen: "requests", tab: "viewers" };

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
          type: "weekly_views",
          title,
          body,
          data,
        });
      }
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
      JSON.stringify({ success: true, total_users: users.length, sent }),
      { status: 200, headers: { "Content-Type": "application/json" } }
    );
  } catch (error) {
    return new Response(
      JSON.stringify({ error: (error as Error).message }),
      { status: 500, headers: { "Content-Type": "application/json" } }
    );
  }
});
