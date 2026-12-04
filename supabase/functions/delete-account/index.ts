import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

serve(async (req) => {
  try {
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) {
      return new Response(JSON.stringify({ error: "Missing authorization" }), {
        status: 401,
      });
    }

    const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
    const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;

    // Verify the user with their JWT
    const userClient = createClient(supabaseUrl, Deno.env.get("SUPABASE_ANON_KEY")!, {
      global: { headers: { Authorization: authHeader } },
    });

    const {
      data: { user },
      error: authError,
    } = await userClient.auth.getUser();

    if (authError || !user) {
      return new Response(JSON.stringify({ error: "Invalid token" }), {
        status: 401,
      });
    }

    // Use service role to delete everything
    const adminClient = createClient(supabaseUrl, serviceRoleKey);

    // Delete profile photos from storage
    const { data: files } = await adminClient.storage
      .from("profile-photos")
      .list(user.id);

    if (files && files.length > 0) {
      const filePaths = files.map((f) => `${user.id}/${f.name}`);
      await adminClient.storage.from("profile-photos").remove(filePaths);
    }

    // Delete messages where user is sender
    await adminClient.from("messages").delete().eq("sender_id", user.id);

    // Delete conversations where user is participant
    await adminClient
      .from("conversations")
      .delete()
      .or(`participant_1.eq.${user.id},participant_2.eq.${user.id}`);

    // Delete match requests
    await adminClient
      .from("match_requests")
      .delete()
      .or(`sender_id.eq.${user.id},receiver_id.eq.${user.id}`);

    // Delete blocks/reports
    await adminClient
      .from("user_blocks_reports")
      .delete()
      .or(`reporter_id.eq.${user.id},reported_id.eq.${user.id}`);

    // Delete profile (cascades from auth.users)
    await adminClient.from("profiles").delete().eq("id", user.id);

    // Delete the auth user
    const { error: deleteError } = await adminClient.auth.admin.deleteUser(user.id);

    if (deleteError) {
      return new Response(
        JSON.stringify({ error: "Failed to delete auth user" }),
        { status: 500 }
      );
    }

    return new Response(
      JSON.stringify({ success: true, message: "Account permanently deleted" }),
      { headers: { "Content-Type": "application/json" }, status: 200 }
    );
  } catch (error) {
    return new Response(
      JSON.stringify({ error: (error as Error).message }),
      { status: 500 }
    );
  }
});
