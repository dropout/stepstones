# auth module

Sign-in screens and authentication on Firebase Auth: Google, Apple, email/password; sign-out and account deletion.

## Dependencies
- Uses: core only (plus `firebase_provider`, `particle_field`, `assets`).
- Used by: profile, timer, chanting, home, admin_access, both apps. It must never depend on another feature module.

## Layout
- `public/`: `AuthPublicApi`, `AuthPublicFailure` (+ `toPublicFailure()`), `AuthCubit`.
- `data/datasource/auth/`: `FirebaseAuthDataProvider`; per-provider sign-in in `template/` (`GoogleAuthTemplate`, `AppleAuthTemplate`); first-sign-in detection and reauthentication in `util/`.
- No ports: auth has no outgoing module calls.
- Routes: `/login`, `/login/email` (go_router_builder).

## Rules
- Firebase exceptions are mapped to `AuthPublicFailure` before leaving the module; never expose Firebase types publicly.
- Login screens rely on the app-provided core `AuthStateCubit`.
- Email/password sign-in is what `mobile_app` integration tests log in with; don't remove it as unused.
- Expected failures are `Result` values: a cancelled provider sign-in returns to signed-out, invalid credentials show the error state without a Crashlytics report; only unknown failures are recorded.

## Codegen
freezed, go_router_builder, l10n (`auth_en.arb`, `auth_hu.arb`).
