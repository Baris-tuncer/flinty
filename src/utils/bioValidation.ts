const BLOCKED_PATTERNS: RegExp[] = [
  // Phone numbers
  /(\+?\d{1,4}[\s.-]?)?\(?\d{1,4}\)?[\s.-]?\d{2,4}[\s.-]?\d{2,4}[\s.-]?\d{0,4}/gi,
  // URLs
  /https?:\/\/[^\s]+/gi,
  /www\.[^\s]+/gi,
  // Social media handles
  /@[\w.]{3,}/gi,
  // Social media platform names
  /instagram|insta|snap(chat)?|whats\s*app|telegram|tele(gram)?|tiktok|twitter|facebook|fb|signal|discord|skype|viber|wechat|line\s+id/gi,
  // Email addresses
  /[\w.-]+@[\w.-]+\.\w+/gi,
  // Escort/commercial solicitation
  /escort|massage\s*(service|parlor)?|companion\s*service|sugar\s*(daddy|mama|baby)|pay\s*(per|for)\s*(meet|date|hour)|rates?\s*per\s*hour|incall|outcall|donation\s*required|generous\s*(men|gentlemen)|financial\s*arrangement|sponsor\s*me/gi,
];

export interface BioValidationResult {
  isValid: boolean;
  violations: string[];
}

export function validateBio(bio: string): BioValidationResult {
  const violations: string[] = [];

  for (const pattern of BLOCKED_PATTERNS) {
    pattern.lastIndex = 0;
    const matches = bio.match(pattern);
    if (matches) {
      violations.push(...matches.map((m) => m.trim()).filter(Boolean));
    }
  }

  const uniqueViolations = [...new Set(violations)];

  return {
    isValid: uniqueViolations.length === 0,
    violations: uniqueViolations,
  };
}

export function sanitizeBio(bio: string): string {
  let sanitized = bio;
  for (const pattern of BLOCKED_PATTERNS) {
    pattern.lastIndex = 0;
    sanitized = sanitized.replace(pattern, '');
  }
  return sanitized.replace(/\s+/g, ' ').trim();
}
