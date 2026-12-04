-- Add orientation column and update gender to accept more values
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS orientation TEXT;

-- Update gender column to TEXT (remove enum constraint if any)
ALTER TABLE profiles ALTER COLUMN gender TYPE TEXT;
