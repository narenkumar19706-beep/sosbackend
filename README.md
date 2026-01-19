# RRT Backend Setup Guide

## Prerequisites
- Node.js 14+ installed
- Firebase project with service account access

## Quick Setup

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Firebase Setup:**
   - Go to [Firebase Console](https://console.firebase.google.com)
   - Select your project → Settings → Service accounts
   - Generate new private key
   - Save as `serviceAccountKey.json` in this directory

3. **Environment Configuration:**
   ```bash
   cp .env.example .env
   # Edit .env and update:
   # FIREBASE_PROJECT_ID=your-actual-project-id
   ```

4. **Start Development Server:**
   ```bash
   npm run dev
   ```

## Environment Variables

Create a `.env` file with:

```env
FIREBASE_PROJECT_ID=your-firebase-project-id
FIREBASE_SERVICE_ACCOUNT_PATH=./serviceAccountKey.json
PORT=3000
NODE_ENV=development
PUBLIC_URL=http://localhost:3000
```

## Security Notes

- ⚠️ **Never commit `serviceAccountKey.json` to version control**
- ⚠️ **Never commit `.env` files with secrets**
- ✅ Use different service accounts for dev/staging/prod
- ✅ Rotate keys regularly in production

## API Endpoints

- `GET /health` - Health check
- `POST /api/sos` - Send SOS alert
- `POST /api/test-sos` - Test SOS endpoint

## Testing

```bash
# Health check
curl http://localhost:3000/health

# Test SOS
curl -X POST http://localhost:3000/api/test-sos
```

## Production Deployment

1. Use environment variables instead of local files
2. Set up proper HTTPS certificates
3. Configure proper CORS origins
4. Enable request rate limiting
5. Set up monitoring and logging

## Product Requirements (RRT)

1. Purpose: community-driven emergency alert app that lets a person in distress
   instantly notify nearby people in the same district.
2. First-time usage: one-time form with Name and Mobile number to enable
   emergency communication.
3. No login, OTP, passwords, email, or account creation; identity is device-based.
4. District mapping: auto-detect from device location, read-only, and used only
   for routing alerts.
5. SOS safety: SOS is locked by default and requires slide-to-unlock.
6. Intentional activation: SOS triggers only by press-and-hold, not taps.
7. District-only broadcast: alerts go only to users in the same district.
8. High-priority push: heads-up notification, works when app is closed or locked.
9. Push privacy: include name and approximate area only; exclude phone number,
   exact GPS, and sensitive personal data; enforced by backend.
10. Siren: loud siren plays for 10 seconds at SOS initiation, even on lock screen.
11. Siren mute: mute in-app or from lock-screen notification; muting does not
    resolve SOS.
12. Active SOS screen: show a count-up timer since SOS started.
13. Notes: user can add a short note during SOS; notes broadcast to district.
14. Phone number visibility: never in push; visible only in Alerts screen while
    SOS is ACTIVE; hidden immediately on resolve; calling disabled.
15. Live location: continuous updates while SOS is ACTIVE; stop immediately on
    resolve.
16. External navigation: open installed maps app for directions (Google Maps
    Android, Apple Maps future iOS).
17. Alerts screen: show only ACTIVE SOS in same district, with name, location,
    distance, and phone (active only); allow calling and navigation.
18. Stop SOS: requires explicit confirmation to resolve.
19. Post-resolution shutdown: siren stops, location stops, phone hidden, alert
    removed, and "SOS resolved" notification sent.
20. Stress-first design: minimal steps, reliable under poor connectivity, and
    prioritizes safety, speed, and privacy.