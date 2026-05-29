/*
  # Forkbolt - Initial Database Schema

  1. New Tables
    - `GeneratedApp` - Store generated applications
      - `id` (text, primary key, nanoid)
      - `model` (text)
      - `prompt` (text)
      - `code` (text)
      - `createdAt` (timestamp)
    
    - `Chat` - Store chat sessions
      - `id` (text, primary key, nanoid)
      - `model` (text)
      - `quality` (text)
      - `prompt` (text)
      - `title` (text)
      - `llamaCoderVersion` (text, default "v2")
      - `shadcn` (boolean)
      - `createdAt` (timestamp)
    
    - `Message` - Store chat messages
      - `id` (text, primary key, nanoid)
      - `role` (text)
      - `content` (text)
      - `files` (json, optional)
      - `chatId` (text, foreign key)
      - `position` (integer)
      - `createdAt` (timestamp)

  2. Security
    - Enable RLS on all tables
    - Add policies for public access (for this demo)
*/

-- Create GeneratedApp table
CREATE TABLE IF NOT EXISTS "GeneratedApp" (
  "id" TEXT PRIMARY KEY,
  "model" TEXT NOT NULL,
  "prompt" TEXT NOT NULL,
  "code" TEXT NOT NULL,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create Chat table
CREATE TABLE IF NOT EXISTS "Chat" (
  "id" TEXT PRIMARY KEY,
  "model" TEXT NOT NULL,
  "quality" TEXT NOT NULL,
  "prompt" TEXT NOT NULL,
  "title" TEXT NOT NULL,
  "llamaCoderVersion" TEXT DEFAULT 'v2',
  "shadcn" BOOLEAN NOT NULL,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create Message table
CREATE TABLE IF NOT EXISTS "Message" (
  "id" TEXT PRIMARY KEY,
  "role" TEXT NOT NULL,
  "content" TEXT NOT NULL,
  "files" JSON,
  "chatId" TEXT NOT NULL REFERENCES "Chat"("id") ON DELETE CASCADE,
  "position" INTEGER NOT NULL,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes
CREATE INDEX IF NOT EXISTS "GeneratedApp_id_idx" ON "GeneratedApp"("id");
CREATE INDEX IF NOT EXISTS "Chat_createdAt_idx" ON "Chat"("createdAt");
CREATE INDEX IF NOT EXISTS "Message_chatId_idx" ON "Message"("chatId");
CREATE INDEX IF NOT EXISTS "Message_chatId_createdAt_idx" ON "Message"("chatId", "createdAt");

-- Enable RLS
ALTER TABLE "GeneratedApp" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Chat" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Message" ENABLE ROW LEVEL SECURITY;

-- Create policies for public access (demo purposes)
CREATE POLICY "Allow public access to GeneratedApp"
  ON "GeneratedApp" FOR ALL
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Allow public access to Chat"
  ON "Chat" FOR ALL
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Allow public access to Message"
  ON "Message" FOR ALL
  USING (true)
  WITH CHECK (true);