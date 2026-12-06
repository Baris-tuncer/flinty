import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const EXPO_PUSH_URL = "https://exp.host/--/api/v2/push/send";

interface PushPayload {
  type: "match_request" | "match_accepted" | "new_message" | "new_like";
  record: Record<string, unknown>;
}

interface ExpoPushMessage {
  to: string;
  title: string;
  body: string;
  data?: Record<string, unknown>;
  sound: "default";
  priority: "high";
}

serve(async (req) => {
  try {
    const payload: PushPayload = await req.json();
    const { type, record } = payload;

    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!
    );

    let recipientId: string;
    let title: string;
    let body: string;
    let data: Record<string, unknown> = {};

    switch (type) {
      case "match_request": {
        recipientId = record.receiver_id as string;
        const { data: sender } = await supabase
          .from("profiles")
          .select("full_name")
          .eq("id", record.sender_id)
          .single();
        title = "New Match Request";
        body = `${sender?.full_name ?? "Someone"} wants to connect with you`;
        data = { screen: "requests", requestId: record.id };
        break;
      }
      case "match_accepted": {
        recipientId = record.sender_id as string;
        const { data: accepter } = await supabase
          .from("profiles")
          .select("full_name")
          .eq("id", record.receiver_id)
          .single();
        title = "Match Accepted";
        body = `${accepter?.full_name ?? "Someone"} accepted your request. Start chatting!`;
        data = { screen: "chats" };
        break;
      }
      case "new_message": {
        const { data: conversation } = await supabase
          .from("conversations")
          .select("participant_1, participant_2")
          .eq("id", record.conversation_id)
          .single();

        if (!conversation) {
          return new Response(JSON.stringify({ error: "Conversation not found" }), {
            status: 404,
          });
        }

        recipientId =
          conversation.participant_1 === record.sender_id
            ? conversation.participant_2
            : conversation.participant_1;

        const { data: sender } = await supabase
          .from("profiles")
          .select("full_name")
          .eq("id", record.sender_id)
          .single();

        title = sender?.full_name ?? "New Message";
        const content = (record.content as string) ?? "";
        body = content.length > 100 ? content.substring(0, 100) + "..." : content;
        data = { screen: "chat", conversationId: record.conversation_id };
        break;
      }
      case "new_like": {
        recipientId = record.liked_id as string;
        title = "Someone likes you";
        body = "Open Flinty to see who liked your profile";
        data = { screen: "requests" };
        break;
      }
      default:
        return new Response(JSON.stringify({ error: "Unknown notification type" }), {
          status: 400,
        });
    }

    // Store notification in DB for in-app notification center
    await supabase.from("notifications").insert({
      user_id: recipientId,
      type,
      title,
      body,
      data,
    });

    const { data: recipient } = await supabase
      .from("profiles")
      .select("expo_push_token")
      .eq("id", recipientId)
      .single();

    if (!recipient?.expo_push_token) {
      return new Response(
        JSON.stringify({ message: "No push token for recipient" }),
        { status: 200 }
      );
    }

    const message: ExpoPushMessage = {
      to: recipient.expo_push_token,
      title,
      body,
      data,
      sound: "default",
      priority: "high",
    };

    const pushResponse = await fetch(EXPO_PUSH_URL, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Accept: "application/json",
      },
      body: JSON.stringify(message),
    });

    const pushResult = await pushResponse.json();

    return new Response(JSON.stringify({ success: true, result: pushResult }), {
      headers: { "Content-Type": "application/json" },
      status: 200,
    });
  } catch (error) {
    return new Response(
      JSON.stringify({ error: (error as Error).message }),
      { status: 500 }
    );
  }
});
