# MAMADGRAM — expanded cross-platform starter

Persian-first Android/iOS messenger starter using Expo Router, React Native, TypeScript and Supabase.

## Included in this bundle
- Phone-number OTP authentication (requires Supabase phone auth + SMS provider configuration)
- Profile creation/editing
- Direct and group/channel conversation data model
- Realtime message subscription
- Text messages and media upload to Supabase Storage
- Basic chat list, conversation, create group/channel and profile screens
- Expo push-token registration scaffold
- Voice/video call entry screen and integration notes (call transport is not implemented)
- SQL schema and RLS policies

## Run
1. Install Node.js LTS and Expo Go, then run `npm install`.
2. Copy `.env.example` to `.env` and set your Supabase URL and anon key.
3. In Supabase SQL Editor, run `supabase/schema.sql`.
4. In Supabase Storage, create a private bucket named `chat-media`.
5. Enable Phone provider in Supabase Auth and configure a real SMS provider.
6. Enable Realtime for `messages`.
7. Run `npx expo start`.

## Important limitations
This is an expanded starter, not a finished production messenger. Push delivery needs an Expo/EAS project and server-side sender. Voice/video calls need a signaling server plus a WebRTC implementation and TURN servers. End-to-end encryption is not included. Do not claim calls, push delivery, or end-to-end encryption are production-ready until implemented and tested.

Never ship a Supabase service-role key in the app. Keep RLS enabled, review policies, add rate limits, block/report tools, account deletion, privacy terms, backups, and security testing before public release.
