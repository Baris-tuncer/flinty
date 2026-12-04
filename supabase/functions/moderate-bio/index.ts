import { serve } from "https://deno.land/std@0.177.0/http/server.ts";

// Patterns to block in public bios
const BLOCKED_PATTERNS = [
  // Phone numbers (international formats)
  /(\+?\d{1,4}[\s.-]?)?\(?\d{1,4}\)?[\s.-]?\d{2,4}[\s.-]?\d{2,4}[\s.-]?\d{0,4}/gi,
  // URLs
  /https?:\/\/[^\s]+/gi,
  /www\.[^\s]+/gi,
  // Social media handles and keywords
  /@[\w.]+/gi,
  /instagram|insta|snap(chat)?|whats\s*app|telegram|tele(gram)?|tiktok|twitter|facebook|fb|signal|discord|skype|viber|wechat|line\s+id/gi,
  // Email addresses
  /[\w.-]+@[\w.-]+\.\w+/gi,
  // Escort/commercial solicitation keywords
  /escort|massage\s*(service|parlor)?|companion\s*service|sugar\s*(daddy|mama|baby)|pay\s*(per|for)\s*(meet|date|hour)|rates?\s*per\s*hour|incall|outcall|donation\s*required|generous\s*(men|gentlemen)|financial\s*arrangement|sponsor\s*me/gi,
];

interface ModerationRequest {
  bio: string;
}

interface ModerationResult {
  isClean: boolean;
  violations: string[];
  sanitized: string;
}

function moderateBio(bio: string): ModerationResult {
  const violations: string[] = [];
  let sanitized = bio;

  for (const pattern of BLOCKED_PATTERNS) {
    // Reset lastIndex for global patterns
    pattern.lastIndex = 0;
    const matches = bio.match(pattern);
    if (matches) {
      violations.push(...matches.map((m) => m.trim()).filter(Boolean));
      sanitized = sanitized.replace(pattern, "[removed]");
    }
  }

  return {
    isClean: violations.length === 0,
    violations: [...new Set(violations)],
    sanitized: sanitized.trim(),
  };
}

serve(async (req) => {
  try {
    const { bio }: ModerationRequest = await req.json();

    if (typeof bio !== "string") {
      return new Response(
        JSON.stringify({ error: "bio must be a string" }),
        { status: 400 }
      );
    }

    const result = moderateBio(bio);

    return new Response(JSON.stringify(result), {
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
