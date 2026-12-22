# Revcord roadmap

Revcord is an independent customization project built from the Vencord desktop codebase. This roadmap separates work that can be delivered from this repository from work that needs a distinct mobile implementation.

## 1. Desktop foundation — Windows, macOS, Linux

- [x] Establish the Revcord fork and repository identity.
- [x] Add Revcord project metadata and README.
- [ ] Replace user-facing Vencord branding with Revcord branding while preserving upstream copyright and license notices.
- [ ] Add Revcord settings entry and product information page.
- [ ] Verify development build, production build, and installer output on CI.
- [ ] Add release artifacts for supported desktop operating systems.
- [ ] Add a documented upstream-sync process.

## 2. Revcord desktop features

- [ ] Revcord plugin settings and curated plugin catalog.
- [ ] Theme manager and CSS editor improvements.
- [ ] Presence/RPC configuration and rich-presence templates.
- [ ] Spotify integration and lyrics display where supported by the platform and API.
- [ ] Profile customization and optional visual badges.
- [ ] Import/export for themes and settings.
- [ ] Accessibility, privacy, and performance checks.

Existing Vencord plugin infrastructure should be reused where possible rather than duplicated. Plugins must not collect credentials, bypass platform permissions, or automate abusive activity.

## 3. Shared Revcord configuration

- [ ] Define a versioned configuration schema.
- [ ] Define plugin metadata and compatibility requirements.
- [ ] Add safe import/export and migration handling.
- [ ] Keep cloud sync optional; never store Discord passwords or session tokens in Revcord services.

## 4. Mobile — iOS and Android

Mobile is a separate engineering workstream. The desktop Vencord injection system is not a mobile app and cannot simply be compiled for phones.

- [ ] Evaluate a mobile companion architecture and supported extension points.
- [ ] Build a distinct iOS app and Android app only around documented, permitted integration points.
- [ ] Reuse the shared configuration schema, theme metadata, and plugin catalog where technically appropriate.
- [ ] Do not distribute modified proprietary Discord app binaries or request users' passwords/session tokens.
- [ ] Validate platform policies, signing, permissions, and distribution requirements before publishing.

## 5. Release quality gates

A feature is not complete until it has:
- a successful CI build,
- a documented installation path,
- platform/version compatibility notes,
- basic tests and error handling,
- license and attribution compliance,
- and a rollback path for regressions.

## Current status

The repository is currently a Vencord source fork with initial Revcord metadata/README changes. The desktop code has not yet been fully rebranded, mobile apps do not exist yet, and no Revcord release build has been verified.
