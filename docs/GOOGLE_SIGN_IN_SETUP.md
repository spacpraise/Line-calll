# Google sign-in setup

The Android client now uses Credential Manager to obtain a Google ID token and exchanges it with Supabase Auth using the Google ID-token grant. The app stores the returned Supabase access and refresh tokens using its existing encrypted Android Keystore session store.

## Required one-time provider configuration

1. In Google Cloud Console, configure an OAuth consent screen and create an **OAuth 2.0 Web application** client.
2. In the same Google Cloud project, create an **Android** OAuth client for package name `com.aistudio.linecall.vczr` using the SHA-1 fingerprint for each certificate that signs the app (debug and release/upload as applicable).
3. In Supabase Dashboard → Authentication → Sign In / Providers → Google, enable Google and add both the Web application client ID and Android client ID to the provider's Client IDs list, plus the Web client secret.
4. Copy the Google **Web application client ID** (not the Android client ID) into `GOOGLE_WEB_CLIENT_ID` in `app/src/main/java/com/example/services/BackendConfig.kt`.
5. Build and test on a physical Android device with Google Play services. Test both a first-time Google account and an account that already has a Line Call profile.

## Current intentional limitations

- Phone-number authentication is deliberately disabled in the welcome screen. The existing phone-number storage path is not OTP verification and must not be exposed as sign-in.
- Profile setup is only shown when Google sign-in creates a new Supabase account. Google email is read-only; name, phone number, address, and the imported Google avatar are optional. A profile phone number is stored as unverified contact information and is not used for authentication. Closing the screen skips setup and enters the app.
- The current repository's `google-services.json` has no OAuth client entries. Register the Android and Web OAuth clients before release. The profile address column is added by `supabase/migrations/20261209150230_add_optional_profile_address.sql` and is already applied to the linked Supabase project.
- Google sign-in cannot succeed until the Web client ID and Supabase Google provider credentials are configured. No fake client ID is committed.
