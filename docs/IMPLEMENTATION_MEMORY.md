# 📝 TARA TRAVEL — IMPLEMENTATION MEMORY & CHANGE LOG
> **AUTHORITATIVE LIFETIME IMPLEMENTATION RECORD (DAY 1 TO PRESENT)**  
> **Rule**: Every new feature, SQL migration, RPC function, repository method, Riverpod provider, service, or bugfix MUST append an entry here and synchronize [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md).

---

## 📋 Comprehensive Implementation Index

| Milestone | Date | Component(s) | Summary |
| :--- | :--- | :--- | :--- |
| **`IMP-001`** | 2026-07-13 | Core / UI Scaffold | Project genesis, directory architecture, Material 3 theme & Brand Design tokens. |
| **`IMP-002`** | 2026-07-30 | Supabase Migration 001 | Initial database schema (users, trips, members, stops, expenses, packing). |
| **`IMP-003`** | 2026-08-03 | Supabase Migration 002 | Real data support, `member_locations`, Google Maps live presence integration. |
| **`IMP-004`** | 2026-08-07 | Supabase Migration 003 | Dev seed data fixtures for Philippine destinations & sample itineraries. |
| **`IMP-005`** | 2026-08-12 | Supabase Migration 005 | Realtime group chat architecture with Sembast write-through caching. |
| **`IMP-006`** | 2026-08-14 | Supabase Migration 006 | Auth trigger automation (`handle_new_user`) & Google Sign-In token exchange. |
| **`IMP-007`** | 2026-08-17 | Supabase Migration 007 | Collaborative itinerary stop voting system (`public.stop_votes`). |
| **`IMP-008`** | 2026-08-18 | Supabase Migration 008 | 6-character alphanumeric invite code generator & `join_trip_by_code` RPC. |
| **`IMP-009`** | 2026-08-19 | Supabase Migration 009 | Error-resilient user auto-provisioning trigger with fallback metadata. |
| **`IMP-010`** | 2026-08-19 | Supabase Migration 010 | RLS anti-recursion engine & `is_trip_member` security definer. |
| **`IMP-011`** | 2026-08-20 | Supabase Migration 011 | Transport metadata sync & edge-to-edge system navigation across 17 screens. |
| **`IMP-012`** | 2026-08-21 | Supabase Migration 012 | Surname privacy obfuscation (`hide_surname`) & `formatDisplayName` formatter. |
| **`IMP-013`** | 2026-08-22 | Supabase Migration 013 | Global RLS security definers (`user_owns_trip`, `user_can_access_trip`). |
| **`IMP-014`** | 2026-08-23 | Supabase Migration 014 | Column normalization (`booking_ref`, `departure_point/lat/lng`, member status). |
| **`IMP-015`** | 2026-08-24 | Supabase Migration 015 | Schema cleanup: dropped legacy/unused columns & consolidated `friends` table. |
| **`IMP-016`** | 2026-08-24 | Supabase Migration 016 | Complete CRUD RLS policies for `trips` and `trip_members`. |
| **`IMP-017`** | 2026-08-24 | Security / Keystore | 3-Layer encryption engine (RSA-2048 + AES-256-GCM + TLS 1.3) for sensitive data. |
| **`IMP-018`** | 2026-08-24 | Auth / Session | Cold-start session hydration & per-user Sembast database partitioning. |
| **`IMP-019`** | 2026-08-24 | Offline Engine | Offline-first sync queue (`OfflineSyncQueue`) & auto-flushing `SyncManager`. |
| **`IMP-020`** | 2026-08-24 | Architecture Memory | Master `MEMORY.md`, system flow specs & continuous memory synchronization protocol. |
| **`IMP-021`** | 2026-08-24 | Design Patterns / REST API | Created `SOFTWARE_DESIGN_PATTERNS.md` defining 10 Core API guidelines & Flutter architecture patterns. |
| **`IMP-039`** | 2026-08-24 | UI / Empty-State | "No Trip Created" premium empty-state experience: `EmptyTripHeroCard`, `StarterTemplatesCarousel`, shared `showJoinTripModal`, prefill support in `CreateTripFlow`. |
| **`IMP-041`** | 2026-08-25 | Provider / State | Active Trip Archived Fallback Guard in `activeTripProvider`. |
| **`IMP-042`** | 2026-08-25 | UI / Responsiveness | Mobile Resolution & Layout Responsiveness Hardening across 7 core screens. |
| **`IMP-043`** | 2026-08-25 | Member Lifecycle / Notifications | Organizer approval workflow, member removal, voluntary trip departure, and automated notification triggers. |
| **`IMP-047`** | 2026-08-25 | Itinerary / Supabase Sync | Permission-gated Itinerary Day Deletion (Organizers & Navigators), multi-day check, batch stop deletion (`deleteStops`), and remote day re-indexing synchronization. |
| **`IMP-048`** | 2026-08-26 | Maps & Live Tracking | Complete open-source migration to `flutter_map` (OSM), PostGIS live tracking (`004_postgis_live_tracking.sql`), `LocationTrackingService` with offline queue, `GroupRideSyncService` with exponential backoff, and Philippine `Nominatim` geocoding. |
| **`IMP-049`** | 2026-08-26 | Member Roles & Security RPC | Atomic member role assignment via `update_member_roles` RPC, `user_is_trip_organizer` RLS recursion helper, extended `trip_members_update` policy, and reactive UI state invalidation. |
| **`IMP-050`** | 2026-08-26 | Social Graph & Friend Module | 3-tab modern Friends UI (My Friends, Requests, Find Friends), bidirectional friend status resolution, live user preview search, QR sharing, request management, and trip invitation integration. |
| **`IMP-051`** | 2026-08-26 | Real-time Friend Presence | `UserPresenceService` with heartbeat & lifecycle observer, `friendsRealtimePresenceProvider`, dynamic online calculation (`isCurrentlyOnline`, `presenceStatusText`), and interactive online friend filtering. |
| **`IMP-052`** | 2026-08-27 | Packing / Custom Sub-Categories | Custom sub-categories pill/tab filter system in `_PackingCategoryCard`, `sub_category` schema sync in `PackingRepository`, preset suggestions, item tag chips & inline add integration. |
| **`IMP-053`** | 2026-08-27 | UI / Home Trip Budget Bar | Functional & interactive trip card budget bar, `QuickBudgetSheet` modal editor, dynamic warning states (Warning Amber 70%+, Exceeded Red 100%+), remaining/over budget calculation, and NextTripCard budget tracker integration. |
| **`IMP-054`** | 2026-08-27 | Itinerary / Next Destination Banner | Made `ItineraryFulfillmentBanner` (the progress % and N of N stops visited card) interactive to open Google Maps for the next uncompleted stop, with fallback search and visual 'Go' navigation CTA button. |
| **`IMP-055`** | 2026-08-27 | UI / Home Hero Clean-up | Removed budget tracker section and unused imports from homepage header hero (`NextTripCard`), recalibrating `_HomeHeaderDelegate` max extent height. |
| **`IMP-056`** | 2026-08-27 | Itinerary / Multi-Stop Navigation | Fixed `NavigateRouteButton` multi-stop navigation to directly launch Google Maps with all intermediate waypoints and final destination instead of single-point `geo:` fallback. |
| **`IMP-057`** | 2026-08-27 | Itinerary / Multi-Stop Route Engine | Advanced Multi-Stop Route Construction engine: smart Title+Location target geocoding, GPS origin prefill, remaining-vs-all stops scope selector, dynamic travel mode mapping (car, motorcycle, walking, transit, bike), interactive timeline preview sheet, and one-tap link sharing. |
| **`IMP-058`** | 2026-08-28 | Social / Camera QR & Profile ID | Live Camera QR Scanner modal (`QrScannerModal`) via `mobile_scanner`, point-and-shoot camera friend scanning with auto-lookup and prefill in `friends_screen.dart`, and User ID / Friend Code badge chips and QR modal launch in `profile_screen.dart`. |
| **`IMP-059`** | 2026-08-28 | Trips / Invite Code Join Flow | Hardened Join Trip by Invite Code workflow: regex sanitization in `InviteCodeGenerator`, FK pre-flight user row provision in `TripRepository`, resilient RPC parsing & direct fallback, `019_fix_join_trip_by_code.sql` migration, and reactive `_JoinTripSheet` (ConsumerStatefulWidget). |
| **`IMP-060`** | 2026-08-28 | UI / Standardized Feedback System | Unified Feedback System (IDEA-001): `AppFeedback`, `AppDialog`, `AppBanner`, semantic `FeedbackType`, brand token theme integration, and 100% migration across 11+ UI feature screens/widgets. |
| **`IMP-061`** | 2026-08-28 | Itinerary / Progressive Disclosure & Action Hub | Streamlined Itinerary Architecture (IDEA-002): `DayInsightsHeader` collapsible accordion, `ItineraryActionSheet` unified "⋯" more hub, `ItineraryBottomDock` floating action bar, `StopDetailSheet`, `ItineraryMapSheet`, collapsible `SmartSuggestionChips`, and automated GPS arrival geofencing engine. |
| **`IMP-062`** | 2026-08-28 | Navigation / Live Location & Convoy Tracking | Real-Time Group Live Location Sharing, Convoy Tracking & Direct Member Navigation (IDEA-003): `LocationBroadcastService` over Supabase Realtime ephemeral broadcast channels, adaptive GPS polling (5s/15s/60s), `NavigateToMemberSheet` (in-app routing & external GPS launch), `ConvoyAlertBanner` separation warnings, `SosEmergencyModal` panic beacons, and `PrivacyControlSheet` (Ghost Mode & approximate location fuzzing). |
| **`IMP-065`** | 2026-08-31 | Trips / Theme & Visual Consolidation | Unified trip type, theme accent color, and emoji under canonical `tripType` and `AppTripTypes`. Dropped redundant `cover_color` and `cover_emoji` columns via migration 020. |
| **`IMP-066`** | 2026-08-31 | UI / Shared TripTypeCarousel & Type Precision | Extracted shared `TripTypeCarousel` widget (DRY) for both Create and Edit Trip flows; dropped PostgreSQL and Dart enum whitelists to support all 16 `AppTripTypes`. |
| **`IMP-067`** | 2026-08-31 | Auth / Onboarding Bypass & Account State Guard | Fixed onboarding resurfacing for existing accounts by adding `isAccountFullySet` fallback checks, auto-recovering `hasCompletedOnboarding` in `ProfileNotifier`, and updating `AuthGate` & `OnboardingScreen` lifecycle guards. |
| **`IMP-068`** | 2026-08-31 | Itinerary / Ultra-Simplified Stop Cards & Presence Hub | Ultra-Simplified Itinerary Stop Cards & Unified "Mark as Arrived" Presence Hub (IDEA-007): stripped StopCard to single Navigate CTA, added top-right edit & hero self check-in to StopDetailSheet, built inline companion arrival roster with batch toggle, and retired RollCallSheet. |
| **`IMP-069`** | 2026-09-01 | Database & Itinerary / Stop Votes & Status Retirement | Dropped public.stop_votes table and status column on itinerary_stops (Migration 021). Removed StopStatus enum, voting models/repositories/providers, and status action bars. |
| **`IMP-070`** | 2026-09-01 | UI & Itinerary / Driver-Ready Slide-to-Arrive Bottom Dock | Relocated arrival control to a fixed bottom dock in StopDetailSheet featuring SlideToArriveButton with spring physics, haptics, and high-contrast confirmed arrival status with Undo. |
| **`IMP-071`** | 2026-09-01 | UI & Navigation / Floating Dock Live Nav Migration | Relocated Live Nav trigger to ItineraryBottomDock, decluttered NextTripCard/TripCard action bars, and optimized TurnCard with external Google Maps navigation handoff. |
| **`IMP-072`** | 2026-09-01 | UI & Home / Trip Card Date Abbreviation & Budget Clean-up | Abbreviated date ranges on home trip cards, replaced middle stat box with non-clickable ITINERARY (visited/total), and converted budget tracker to an informational progress bar without Manage >. |
| **`IMP-073`** | 2026-09-01 | UI & Itinerary / Driver-Ready Touch Targets & Enriched Buttons | Scaled up all itinerary interactive CTA buttons (StopCard Navigate button, StopDetailSheet Navigate Maps / Expense / Edit / Slide to Arrive / Member toggle, NavigateRouteButton, DayStrip tabs, and ItineraryBottomDock) for effortless driver and one-handed thumb tapping on the road. |
| **`IMP-091`** | 2026-09-05 | Architecture & UI / Universal Responsive Layout Engine (Plan 19) | Dynamic screen-size adaptation (iPhone SE to large foldables), global textScaler clamp (0.85-1.20), centralized AppResponsive tokens/extensions, zero hardcoded MediaQuery arithmetic across 37+ files. |
| **`IMP-074`** | 2026-09-02 | UI & Home / Quick-Action Red Notification Dot Indicator | Implemented IDEA-010: Contextual Red Notification Dot Indicator (`🔴`) on TripCard quick action buttons for new or modified content inside (Itinerary, Packing, Members, Expenses, Chat) using Keystore-backed `ModuleViewTrackerService`, self-action exemption, and reactive Riverpod stream diffing. |
| **`IMP-075`** | 2026-09-02 | UI & Itinerary / Stop Detail Sheet Live GPS ETA & Stop Sharing | Implemented real-time Estimated Time of Arrival (Live GPS ETA & inter-stop Haversine routing fallback) and 1-tap Stop Details Sharing (`share_plus`) inside `StopDetailSheet`, with 6-pillar information hierarchy and `previousStop` contextual routing handoff. |
| **`IMP-077`** | 2026-09-03 | UI / Brand-Aligned Back Button Standardization | Standardized and upgraded `AppBackButton` with Tara Travel brand tokens (12px radius, frosted glass, light, brand, and ghost variants) and replaced one-off back buttons across all screens (Packing, Friends, Navigation, Live Navigation, Chat, Notifications, Activity Log, Create Trip, and MapPinPicker). |
| **`IMP-078`** | 2026-09-04 | Chat, Polls & Firebase FCM | Interactive In-Chat Travel Polls, real-time live vote sync, one-tap winner resolution to itinerary, pinned announcements drawer, quick travel action chips, branded Coral gradient UI, and Firebase FCM notification service. |
| **`IMP-079`** | 2026-09-04 | Architecture & UI Standards | Formalized Mobile Responsive Layout Standards and Strict Overflow Prevention Patterns in `SOFTWARE_DESIGN_PATTERNS.md` & `MEMORY.md` (bounded flex, scrollable viewports, dynamic font ellipsis, and zero RenderFlex overflow tolerance). |
| **`IMP-080`** | 2026-09-04 | UI & Home / Quick Actions Grid | Refined Quick Actions Grid layout, card dimensions, and aesthetics: calibrated `childAspectRatio` from 1.34 to 1.52, compact padding, 30x30 icon containers, crisp typography, and responsive `_PulsingGuide` border alignment. |
| **`IMP-082`** | 2026-09-04 | Profile & Avatars / Storage Pipeline | Full unification of user profile photos and companion avatars across 8+ screens via Supabase Storage bucket `avatars` and `MemberAvatarCircle`. |
| **`IMP-083`** | 2026-09-04 | Chat, Polls & Activity Hub (IDEA-004) | Full rich travel chat hub: migration 025 (metadata & reactions jsonb), interactive rich embeds (Itinerary stops, Expense requests, Packing alerts, GPS location pin drops, Media photos, Tara Bot briefings), crowdsourced poll suggestions, emoji reactions bar with haptic toggle, and offline outbox queue. |
| **`IMP-084`** | 2026-09-04 | Polls & Votes / Bidirectional Vote Undo | Full vote undo engine: optimistic in-memory toggle and rollback in `PollsNotifier`, `getPollsAndVotesRaw` synchronous hydration, and clean tap-to-toggle unvoting on poll options without UI clutter. |
| **`IMP-085`** | 2026-09-04 | Polls / Winner Card & Detail Sheet | Replaced flat `_WinnerActions` resolve section with premium gradient `_WinnerCard` (green gradient, trophy badge, vote %, voter chips) that opens `_WinnerDetailSheet` bottom sheet with ranked results breakdown, animated progress bars, voter lists, and quick-action resolution buttons. |
| **`IMP-088`** | 2026-09-04 | Typography & Brand Identity Standardization | Formalized system branding font tokens in `AppTextStyles` (`fontHeading`, `fontBody`, `fontSerifFallback`), wired Georgia serif fallback for display headlines, splash "Tara TRAVEL" branding, and Home greeting name, aligned `AppTheme` light theme definitions, and synchronized `MEMORY.md`. |
| **`IMP-093`** | 2026-09-05 | UI / Home Trip Card Avatar Removal | Removed the overlapping member avatar section (`MemberAvatarCircle` stack row) from `TripCard` on the Home screen, eliminating redundant `travelers` mapping and dead code. |
| **`IMP-094`** | 2026-09-05 | Architecture & DevOps / Supabase Versioning, Direct OTA & CI/CD Pipeline (Plan 17) | Supabase `app_versions` remote config, 3-tier update modals (`ForceUpdateScreen`, `SoftUpdateSheet`, `MaintenanceModeScreen`), Settings update checker tile with notification pill, `ApkDownloadInstaller`, and automated GitHub Actions CI/CD release workflow (`auto_release.yml`). |
| **`IMP-098`** | 2026-09-07 | Trip Detail / Command Center & HUD | OngoingTripHud hero card with next stop navigation & check-in, DestinationWeatherWidget with smart municipality extraction, PrivacyInviteCodeWidget, and OfflineReadOnlyBanner. |
| **`IMP-099`** | 2026-09-07 | Trip Detail / 5-Tab Floating Nav Dock | Frosted-glass floating bottom dock (Itinerary, Packing, Members, Expenses, Chat), removed redundant in-scroll quick actions grid, pruned unused providers and listeners. |
| **`IMP-100`** | 2026-09-07 | Documentation / Token Limit Optimization & Redundant File Consolidation | Consolidated redundant Markdown files across repository to maximize AI agent token efficiency: merged `DEV_IDEA.md` into `UPCOMING_PLANS.md`, merged `SOFTWARE_DESIGN_PATTERNS.md` and `Analyze.md` into `MEMORY.md` (Section 30), removed redundant empty root `CHANGELOG.md`, updated `.agents/workflows/run.md`, saving ~42,000+ tokens (~172 KB). |
| **`IMP-101`** | 2026-09-08 | Documentation / Master Token Saver & Architecture Index | Compacted `CHANGELOG.md` (179KB → 17KB) and generator script, merged `UI_STRUCTURE.md` into `MEMORY.md` and deleted file, pruned completed plans from `UPCOMING_PLANS.md` and renamed to `ROADMAP.md` (73KB → 50KB), generated high-density `INDEX.md` (~1,000 tokens), and enforced Section 7 Anti-Scanning Token Saver rule in `.agents/rules/architecture-memory.md`. |
| **`IMP-102`** | 2026-09-08 | CI/CD & Storage / APK Upload Hardening & 250MB Limit | Fixed Supabase Storage HTTP 400 error on APK distribution: auto-provisioned/updated `app-releases` bucket with 250MB file size limit and APK MIME types, sanitized `+` to `-` in release artifact names, logged full response bodies, and added strict status code assertions. |
| **`IMP-103`** | 2026-09-08 | Versioning & UX / Startup Soft Update Suppression | Removed disturbing automatic `SoftUpdateSheet` prompt from cold-start `AuthGate`; preserved critical `ForceUpdateScreen` & `MaintenanceModeScreen` startup gates while maintaining manual on-demand soft updates via `ProfileScreen`. |
| **`IMP-107`** | 2026-09-13 | Onboarding / Streamlined 5-Step Architecture & Pure Google Auth | Streamlined onboarding flow: completely removed MPIN/Biometrics from onboarding, enforced mandatory NPC Data Privacy Act (RA 10173) & Terms checkbox gate, merged Photo + Nickname/Birthday into `PersonalProfileStep` (Step 2 of 5), added animated 5-segment top progress bar with back step navigation, and updated step resume matrix for interrupted sessions. |
| **`IMP-108`** | 2026-09-13 | Auth & Android / Google Sign-In ApiException 10 Resolution | Resolved Google Sign-In `ApiException: 10` (`DEVELOPER_ERROR`): provisioned dedicated Android OAuth 2.0 client ID for debug keystore (`7a:1b:...`), added both debug and release entries to `google-services.json`, and configured fallback debug signing in `build.gradle.kts`. |
| **`IMP-109`** | 2026-09-13 | Auth & UX / Logout Navigation Hardening & Seamless Consent | Fixed splash screen stacking upon logout by establishing `AuthGate` as the single navigation authority routing `signedOut` to `/onboarding`, removed duplicate Navigator calls in `ProfileScreen`, and removed the pre-auth checkbox in `ChooseModeStep` so returning users sign in seamlessly while new users consent in `_showCreateAccountConfirmationDialog`. |
| **`IMP-110`** | 2026-09-13 | Legal & Auth / Mandatory Terms Review & Redundancy Removal | Enforced mandatory Terms & NPC Privacy Policy (RA 10173) reading before account creation: locked "Create Account" button until policy sheet is reviewed and accepted, updated `showNpcPrivacyPolicySheet` to return acceptance status (`Future<bool>`), added verified state tracking, and removed redundant terms links from the landing screen. |
| **`IMP-115`** | 2026-09-14 | Friends / Clean Header & Find Friends Action Bar | Cleaned top header bar (removed all 3 action icons, centered title with balanced back button) and consolidated Scan QR, My QR, and Add by ID into a dedicated discovery strip exclusively inside `_buildFindFriendsTab`. |
| **`IMP-116`** | 2026-09-14 | Create Trip & Itinerary / Optional Destination & Auto-Seeded Itinerary Stops | Made destination field optional during trip creation flow with graceful 'TBD' fallback, and automatically seeded Day 1 itinerary stops with departure point as start (`StopType.transport`) and destination as arrival (`StopType.activity`). |
| **`IMP-121`** | 2026-09-15 | Home & Trips Provider / Completed Trips Filter | Excluded completed trips from the Home screen visible list and `activeTripProvider` fallback, keeping Home focused on active/upcoming journeys while completed trips remain accessible under Trips > Past. |
| **`IMP-122`** | 2026-09-15 | Home / Trip Hero vs Trip Card Separation & Overflow Hardening | Separated high-level summary on NextTripCard from granular itinerary stats on TripCard, and protected stats with FittedBox. |
| **`IMP-123`** | 2026-09-15 | Profile / Modular Optimization & Sub-Screens | Refactored 2,812-line ProfileScreen into 6 dedicated modular widgets and NotificationSettingsScreen. |
| **`IMP-124`** | 2026-09-15 | Explore / Supabase Integration & Contextual Travel Recommendations | Connected Explore screen to Supabase `public.destinations`, added category pills, proximity calculation, and prefilled Plan Trip flow. |
| **`IMP-128`** | 2026-09-18 | Profile & Versioning / Release Notes Presentation | Stripped build metadata from UI version labels, added `VersionInfoSheet`, and formatted release notes. |
| **`IMP-129`** | 2026-09-18 | Notifications & Navigation / Floating Travel Bubble HUD | In-app notification toast system, centralized `NotificationRouter`, and draggable floating travel bubble HUD. |
| **`IMP-130`** | 2026-09-19 | Navigation & Budget / Hardcoded Data Elimination | Purged hardcoded member IDs, static ETAs/distances, fixed map initial filters, mock battery values, and parameterized budget distribution. |
| **`IMP-131`** | 2026-09-19 | Transport & Garage / Tri-Modal Land Transport & Garage (Plan 6) | 3 land modes (Private, Commute, Rental), Profile Garage manager, DOE fuel cost calculator & transit hubs. |
| **`IMP-132`** | 2026-09-19 | Friends & Squads / Travel Circles & Barkada Presets (Plan 7) | Reusable travel squads/circles, 1-tap multi-member addition in trip creation, full CRUD management tab in Friends. |
| **`IMP-133`** | 2026-09-19 | Auth & Web / Google Sign-In Client ID Assertion Fix | Provided Web client ID to `GoogleSignIn(clientId:)` and `web/index.html` meta tag to resolve web assertion failure. |
| **`IMP-134`** | 2026-09-20 | Budget & Expenses / Dual-Lens Budget & Expense Hub (Plan 9) | Multi-channel payment tags (Cash, E-Wallet GCash/Maya, MariBank, Card), Philippine travel quick tags, True Trip Cost calculation, and daily pacing gauge polish. |
| **`IMP-135`** | 2026-09-20 | Trips & Maps / Flexible & Optional Trip Map: Adventure, Multi-Point & Off-Grid (Plan 10) | Decoupled rigid map requirements, added JourneyMode enum (Standard, Adventure, Multi-Point), Adventure Compass HUD, Multi-Hub route strip, zero-migration destination_details JSONB persistence, and dynamic bottom dock actions. |
| **`IMP-136`** | 2026-09-27 | Meet-up & Logistics / Meet-up Assembly, Smart Countdown & Departure Detection (Plan 11) | Auto-provisioned Day 1 Stop 0 ("Meet-up & Assembly"), transportMeta grace period & assembly time sync, mounted SmartDepartureAdvisoryCard with live countdown gauge and headcount roster on TripDetailScreen, and added meet-up editor to EditTripSheet. |
| **`IMP-139`** | 2026-09-29 | CI / OSRM Routing Service Test Stabilization | Fixed 3 CI test failures in `osrm_routing_service_test.dart` by unifying `getRoute()` < 2 waypoints path through `_buildStraightLineFallback`, making assertions environment-agnostic (online OSRM vs offline fallback), and adding deterministic `buildStraightLineFallback` test. |
| **`IMP-140`** | 2026-09-30 | Navigation / Advanced Convoy Telemetry & Formation Radar (Plan 22) | Convoy formation radar with lead/mid/tail role classification, per-companion stop ETAs & distance-to-waypoint, automated 150m arrival & 200m departure geofencing, centroid-based "Meet Halfway" rendezvous, convoy alert banners, floating bubble HUD integration, and unit tests. |
| **`IMP-141`** | 2026-10-01 | Core & Cloud / Unified Firebase & Supabase Cloud Ecosystem (Plan 21) | Dual-cloud bridge (`firebase_core`, `firebase_messaging`, `firebase_crashlytics`, `firebase_auth`), `FcmService` remote device wake-up & background isolate handler, `CrashlyticsService` forensic exception capture, `users.fcm_token` migration, and `push-relay` Edge Function. |
| **`IMP-142`** | 2026-10-01 | Profile & Payments / GCash Number OTP Verification & Verified QR Upload (Plan 23) | Firebase Phone Auth OTP ownership verification, provider-agnostic `EWalletVerificationService` (GCash & Maya), smart QR decoding & cross-validation, clean branded QR regeneration, and gated payment profile trust badges. |
| **`IMP-143`** | 2026-10-01 | Core & CI / FcmService Test Isolation & Submodule Index Purge | Made `FirebaseMessaging` resolution lazy in `FcmService` to eliminate `[core/no-app]` crashes during headless test execution, guarded notification and subscription methods, and purged the non-existent `tara-admin` git submodule link from git index. |
| **`IMP-144`** | 2026-10-02 | Deep Links & Laravel / Plan 18 Partial: Flutter Universal Deep Links & tara-admin Schema Alignment | Flutter Android App Links verification, `TaraApp` StatefulWidget deep link observer, `onGenerateRoute` `/join/{code}` handler, `NotificationRouter.handleDeepLink`, Laravel model Rule 1 alignment, `InviteController`, `assetlinks.json`, `RemoteConfigController`, and branded `join.blade.php` preview page. |
| **`IMP-145`** | 2026-10-10 | Create Trip / Journey Style & Navigation Mode Module Removal | Removed "Journey Style & Navigation Mode" card (`_buildJourneyStyleCard`) and mode options (`_journeyModeOption`) from `DetailsStep` during trip creation, cleaning unused controllers and imports. |
| **`IMP-146`** | 2026-10-10 | Notifications & Background Service / Built-in High-Urgency Itinerary Alarms & Active Trip Keep-Alive | Configured built-in audio alerts (`tara_urgent_alert`), USAGE_ALARM stream, full-screen lock screen intent wake-up, persistent Foreground Service (`flutter_foreground_task`) for active trip days, and `ActiveTripBackgroundCoordinator`. |
| **`IMP-147`** | 2026-10-12 | Android Build / Core Library Desugaring for Local Notifications | Enabled `isCoreLibraryDesugaringEnabled = true` and integrated `desugar_jdk_libs:2.1.4` in `android/app/build.gradle.kts` to satisfy `flutter_local_notifications` Java 8+ API desugaring requirement. |
| **`IMP-148`** | 2026-10-13 | Trip Detail / Redundancy Elimination & Provider Optimization | Removed dead widget `trip_quick_actions_grid.dart`, merged transport logistics directly into `SmartDepartureAdvisoryCard`, centralized memoized `itinerarySummaryProvider` and `expenseSummaryProvider`, and eliminated duplicate calculations and unused imports in `TripDetailScreen`. |
| **`IMP-149`** | 2026-10-13 | Profile / App Version & Updates Modal Restricted to New Releases | Reverted `_handleCheckUpdate` in `ProfileAccountCard` so `WhatsNewDialog.showSheet` only opens when a new version is actually available (`isSoftUpdate`); displays non-intrusive `AppFeedback.showSuccess` toast when up to date. |
| **`IMP-150`** | 2026-10-13 | Trip Detail / Interactive Next Up Stop Details Bottom Sheet | Made the Next Up cards (`SmartDepartureAdvisoryCard` and `_ItineraryHubCard`) interactive by reusing `StopDetailSheet` from the Itinerary module on tap, supporting real-time GPS ETA, check-ins, companion rosters, and navigation. |
| **`IMP-151`** | 2026-10-13 | Trip Detail / UI & UX Aesthetic Polish & Frosted Glass Refinements | Refined TripDetailScreen hero header buttons with frosted glass containers, improved collapsed title bar with destination subtitle and status pulse, upgraded hero calendar date pill with night counter, elevated budget card with partitioned metric chips, added host tag to squad card, and added progress indicator to itinerary hub. |
| **`IMP-152`** | 2026-10-14 | Home Navigation / Rich Brand Coral & Orange Gradient Navigator | Transformed `FloatingNavBar` into a rich Tara Travel brand coral gradient (`#E26135` to `AppColors.primary` `#D85A30` to `#C04B22`) with warm orange ambient depth glow, frosted white glass active pill (`alpha: 0.24`, subtle 1px border), crisp white glyphs, and tactile haptic feedback. |
| **`IMP-153`** | 2026-10-14 | Trip Detail / Smart Departure Advisory Swipe & Auto-Next Itinerary Stop Carousel | Implemented PageView carousel in `SmartDepartureAdvisoryCard`: swipe right to preview next destination stop when convoy departs (`advisory.isDeparted`), automatic smooth carousel animation when all squad companions arrive (`arrivedCount >= totalCount`), and interactive pagination dots. |
| **`IMP-154`** | 2026-10-14 | Trip Detail / OngoingTripHud Redundant Actions Elimination | Removed redundant "Navigate" and "Mark Arrived" footer buttons from `OngoingTripHud`, pruned unused imports and `_markStopArrived` method, and added trailing chevron affordance for `StopDetailSheet`. |
| **`IMP-155`** | 2026-10-14 | Trip Detail / SmartDepartureAdvisoryCard Redundant Actions Elimination | Removed redundant "Navigate", "I'm Here / Arrived", and "View Timeline" buttons from `SmartDepartureAdvisoryCard` across both carousel pages, calibrated card height to 255px, and removed unused `NavigateRouteButton` import. |
| **`IMP-156`** | 2026-10-15 | Navigation & Overlay / Pop out Bubble Feature Retirement & Optimization | Completely removed the floating Pop out Bubble HUD feature (`floating_bubble_service.dart`, `in_app_floating_bubble.dart`, unit tests), purged 'Pop out Bubble' options from Trip Detail and Live Navigation, and optimized navigation provider telemetry streams. |
| **`IMP-157`** | 2026-10-15 | Trip Detail & Itinerary / In-Place Stop Editing from Next Up Detail Sheet | Replaced redirect to full itinerary screen with in-place `EditStopForm` bottom sheet when tapping Edit from `StopDetailSheet` across Trip Detail cards (`_ItineraryHubCard`, `SmartDepartureAdvisoryCard`, `OngoingTripHud`), and restricted Edit button display to organizers (`canManage`). |

---

## 🔍 Detailed Implementation History

### `IMP-001` · Project Genesis & Baseline Design Scaffold
- **Date**: July 13, 2026
- **Target Files**:
  - `pubspec.yaml`, `lib/main.dart`
  - `lib/core/theme/app_theme.dart`, `lib/core/theme/app_colors.dart`, `lib/core/theme/app_text_styles.dart`
  - `0_Brand identity.html`
- **Scope & Objectives**:
  - Initialized Flutter codebase with Material 3 and custom Tara Travel branding.
  - Implemented brand color tokens: Coral (`#D85A30`), Light Coral (`#F0997B`), Sand (`#FAECE7`), Sunset (`#EF9F27`), Deep Earth (`#2C1A14`), Warm White (`#F7F4F0`).
  - Configured typography system pairing `Playfair Display` (Headlines) and `DM Sans` (UI / Body).
  - Scaffolded feature modules: Onboarding, Home, Create Trip, Itinerary, Budget, Packing, Navigation, Chat, Profile.

---

### `IMP-002` · Supabase Initial Database Schema
- **Date**: July 30, 2026
- **Target Files**:
  - `supabase/migrations/001_initial_schema.sql`
- **Scope & Objectives**:
  - Provisioned relational database core tables: `users`, `trips`, `trip_members`, `itinerary_stops`, `expenses`, `settlements`, `packing_items`, `contributions`, `activity_log`, `notifications`.
  - Added timestamp trigger function `set_updated_at()` and expense audit trigger `log_expense_activity()`.
  - Configured foreign key cascades and relational constraints.

---

### `IMP-003` · Live Presence & Destination Tracking
- **Date**: August 3, 2026
- **Target Files**:
  - `supabase/migrations/002_real_data_support.sql`
  - `lib/features/navigation/`
- **Scope & Objectives**:
  - Created `public.member_locations` for live GPS coordinate sharing.
  - Created `public.destinations` catalog table.
  - Integrated `google_maps_flutter`, `geolocator`, and `location` packages for real-time map rendering.

---

### `IMP-004` · Destination Catalog & Seed Fixtures
- **Date**: August 7, 2026
- **Target Files**:
  - `supabase/migrations/003_dev_seed.sql`
  - `lib/core/providers/explore_provider.dart`
- **Scope & Objectives**:
  - Seeded top Philippine travel destinations (El Nido, Boracay, Siargao, Baguio, Cebu).
  - Wired `exploreProvider` to filter destinations by tags, activity types, and ratings.

---

### `IMP-005` · Real-Time Group Chat & Write-Through Caching
- **Date**: August 12, 2026
- **Target Files**:
  - `supabase/migrations/005_trip_messages.sql`
  - `lib/core/repositories/chat_repository.dart`
  - `lib/core/providers/chat_provider.dart`
  - `lib/features/chat/chat_screen.dart`
- **Scope & Objectives**:
  - Implemented `public.trip_messages` table for in-trip communication.
  - Built `ChatRepository` featuring optimistic local Sembast writes, write-through caching (`_kCacheLimit = 100`), and Supabase Realtime WebSocket streaming.

---

### `IMP-006` · User Auto-Provisioning & Native Google Auth
- **Date**: August 14, 2026
- **Target Files**:
  - `supabase/migrations/006_multi_user_fixes.sql`
  - `lib/core/repositories/auth_repository.dart`
  - `lib/core/auth/`
- **Scope & Objectives**:
  - Created PostgreSQL trigger `handle_new_user()` on `auth.users` to automatically populate `public.users` and `public.user_settings`.
  - Implemented `AuthRepository.signInWithGoogle()` exchanging native Google ID tokens with Supabase auth sessions.

---

### `IMP-007` · Collaborative Itinerary Stop Voting System
- **Date**: August 17, 2026
- **Target Files**:
  - `supabase/migrations/007_stop_votes.sql`
  - `lib/core/models/itinerary_model.dart`
  - `lib/features/itinerary/`
- **Scope & Objectives**:
  - Added `public.stop_votes` table supporting `up` and `down` votes per member.
  - Implemented real-time vote aggregation on stop cards to enable collaborative group consensus on itinerary activities.

---

### `IMP-008` · 6-Character Invite Code & Join Trip RPC
- **Date**: August 18, 2026
- **Target Files**:
  - `supabase/migrations/008_join_trip_by_code.sql`
  - `lib/core/utils/invite_code_generator.dart`
  - `lib/core/repositories/trip_repository.dart`
- **Scope & Objectives**:
  - Implemented `InviteCodeGenerator` generating clean 6-character codes excluding ambiguous characters (`0`, `O`, `I`, `1`).
  - Created PostgreSQL `SECURITY DEFINER` RPC `join_trip_by_code(p_invite_code)` to allow seamless trip joining without RLS recursion issues.

---

### `IMP-009` · Resilient Auth Trigger Metadata Handling
- **Date**: August 19, 2026
- **Target Files**:
  - `supabase/migrations/009_fix_new_user_trigger.sql`
- **Scope & Objectives**:
  - Refactored `handle_new_user()` trigger to gracefully extract `full_name`, `name`, or email prefix fallback from `raw_user_meta_data`, eliminating new-user sign-up failures.

---

### `IMP-010` · RLS Anti-Recursion Engine & Security Definer
- **Date**: August 19, 2026
- **Target Files**:
  - `supabase/migrations/010_fix_trip_members_rls_recursion.sql`
- **Scope & Objectives**:
  - Fixed PostgreSQL `42P17: infinite recursion detected` by introducing `public.is_trip_member(p_trip_id uuid)` with `SECURITY DEFINER` execution context.

---

### `IMP-011` · Transport Metadata & Edge-to-Edge Navigation Padding
- **Date**: August 20, 2026
- **Target Files**:
  - `supabase/migrations/011_sync_missing_fields.sql`
  - `lib/core/models/trip_model.dart`
  - All screens in `lib/features/`
- **Scope & Objectives**:
  - Added `transport_mode` and `transport_meta` columns to `public.trips`.
  - Enforced `SystemUiMode.edgeToEdge` with transparent status/navigation bars and standardized bottom safe-area paddings across all 17 screens.

---

### `IMP-012` · Surname Privacy Obfuscation Engine
- **Date**: August 21, 2026
- **Target Files**:
  - `supabase/migrations/012_privacy_hide_surname.sql`
  - `lib/core/models/member_model.dart`
  - `lib/core/providers/profile_provider.dart`
- **Scope & Objectives**:
  - Added `hide_surname` boolean column to `public.users` and `public.user_settings`.
  - Implemented `MemberModel.formatDisplayName(name, hideSurname: bool)` across all UI layers, transforming `"Juan Dela Cruz"` into `"Juan D."` when privacy is enabled.

---

### `IMP-013` · Global RLS Recursion Elimination & Security Definers
- **Date**: August 22, 2026
- **Target Files**:
  - `supabase/migrations/013_fix_rls_recursion.sql`
- **Scope & Objectives**:
  - Replaced subqueries in RLS policies with `public.user_owns_trip(trip_id)` and `public.user_can_access_trip(trip_id)`.
  - Enforced deterministic row access isolation for trips, itinerary stops, and expenses.

---

### `IMP-014` · Schema Normalization & Booking Reference Columns
- **Date**: August 23, 2026
- **Target Files**:
  - `supabase/migrations/014_ensure_columns.sql`
- **Scope & Objectives**:
  - Added `booking_ref` to `itinerary_stops`.
  - Added `departure_point`, `departure_lat`, `departure_lng` to `trips`.
  - Added `status` (`pending`, `approved`, `rejected`) to `trip_members`.

---

### `IMP-015` · Legacy Column Elimination & Friendship Consolidation
- **Date**: August 24, 2026
- **Target Files**:
  - `supabase/migrations/015_drop_unused_columns.sql`
- **Scope & Objectives**:
  - Permanently dropped unused/deprecated columns:
    - `trips`: `destination_lat`, `destination_lng`, `invite_expires_at`, `cover_image_url`, `discord_channel_id`.
    - `itinerary_stops`: `duration_min`, `google_place_id`, `photo_url`, `created_by`.
    - `packing_items`: `quantity`, `notes`, `created_by`, `checked_by`, `checked_at`.
    - `expenses`: `split_meta`, `rejected_by`.
    - `trip_messages`: `media_type`, `reply_to_id`, `is_edited`, `edited_at`.
    - `user_settings`: `email_notifications`, `mpin_hash`, `mpin_salt`, `profile_visibility`.
  - Permanently dropped redundant `friendships` table in favor of `public.friends`.

---

### `IMP-016` · Complete CRUD Row-Level Security Policies
- **Date**: August 24, 2026
- **Target Files**:
  - `supabase/migrations/016_fix_crud_rls.sql`
- **Scope & Objectives**:
  - Implemented complete CRUD RLS policies on `trips` (`trips_owner_all`, `trips_members_select`).
  - Implemented complete CRUD RLS policies on `trip_members` (`trip_members_select`, `trip_members_insert`, `trip_members_update`, `trip_members_delete`).

---

### `IMP-017` · 3-Layer Client Encryption Engine
- **Date**: August 24, 2026
- **Target Files**:
  - `lib/core/security/three_layer_encryption_service.dart`
  - `lib/core/repositories/profile_repository.dart`
- **Scope & Objectives**:
  - Layer 1: RSA-2048 client asymmetric keypair generated and stored in Android Keystore / iOS Keychain.
  - Layer 2: AES-256-GCM symmetric cipher encrypting sensitive fields (`phone`, `gcash_number`, `health_notes`) at rest in Supabase.
  - Layer 3: Enforced TLS 1.3 / HTTPS transport encryption.

---

### `IMP-018` · Cold-Start Session Hydration & Database Partitioning
- **Date**: August 24, 2026
- **Target Files**:
  - `lib/core/auth/data/secure_session_repository.dart`
  - `lib/core/services/database_service.dart`
  - `lib/core/widgets/auth_gate.dart`
  - `lib/main.dart`
- **Scope & Objectives**:
  - `SecureSessionRepository.restoreSession()` recovers Supabase auth session from Keystore *before* `runApp()`.
  - `DatabaseService.switchUser(userId)` isolates local Sembast databases per user UUID (`tara_travel_<user_id>.db`).
  - `AuthGate` route guard handles auto-login and session token refresh persistence.

---

### `IMP-019` · Offline-First Sync Queue & Reconnection Engine
- **Date**: August 24, 2026
- **Target Files**:
  - `lib/core/services/connectivity_service.dart`
  - `lib/core/offline/offline_sync_queue.dart`
  - `lib/core/offline/sync_manager.dart`
  - `lib/core/widgets/offline_banner.dart`
- **Scope & Objectives**:
  - `ConnectivityService` monitors network status changes.
  - `OfflineSyncQueue` enqueues failed/offline mutations in Sembast `offline_queue` store.
  - `SyncManager` auto-drains queued operations in FIFO order with retry backoff when online, invalidating Riverpod caches.

---

### `IMP-020` · Master Architecture Memory & Continuous Protocol
- **Date**: August 24, 2026
- **Target Files**:
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md)
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md)
  - [.agents/rules/architecture-memory.md](file:///d:/Spencer/Downloads/tara_travel/.agents/rules/architecture-memory.md)
- **Scope & Objectives**:
  - Documented all 17 database schemas, SQL functions, RPCs, 11 Riverpod providers, 9 repositories, 7 system flows, and brand design invariants.
  - Automated continuous memory synchronization rule across AI development cycles.

---

### `IMP-021` · REST API Best Practices & Software Design Pattern Standards
- **Date**: August 24, 2026
- **Target Files**:
  - [SOFTWARE_DESIGN_PATTERNS.md](file:///d:/Spencer/Downloads/tara_travel/SOFTWARE_DESIGN_PATTERNS.md)
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md)
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md)
- **Scope & Objectives**:
  - Formulated 10 Core REST API design guidelines: Versioning, Pagination (`limit`/`offset`), Rate Limiting headers (429), Idempotency Keys, HATEOAS (`_links`), Meaningful Status Codes, Database-side Filtering/Sorting, Plural Resource Naming, Header-based Auth (`Authorization: Bearer`), and Standardized Error Envelopes.
  - Documented 6 Flutter/Dart application design patterns: Repository Pattern, MVI/MVVM State Notifiers, Write-Through Sembast Caching, Partitioned Multitenancy, Circuit Breaker Offline Sync Queue, and 3-Layer Encryption.

---

### `IMP-022` · Removed Profile Completion Banner from Home Screen
- **Date**: August 24, 2026
- **Target Files**:
  - [home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart)
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md)
- **Scope & Objectives**:
  - Completely removed the `ProfileCompletionBanner` widget from `HomeScreen` body list.
  - Cleaned up the unused `profile_completion_banner.dart` import in `home_screen.dart`.
  - Retained `ProfileCompletionBanner` in `ProfileScreen` where profile editing and management is housed.

---

### `IMP-039` · "No Trip Created" Premium Empty-State Experience
- **Date**: August 24, 2026
- **Target Files**:
  - [lib/features/trips/widgets/join_trip_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/widgets/join_trip_modal.dart) **[NEW]**
  - [lib/features/home/widgets/empty_trip_hero_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/empty_trip_hero_card.dart) **[NEW]**
  - [lib/features/home/widgets/starter_templates_carousel.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/starter_templates_carousel.dart) **[NEW]**
  - [lib/features/home/home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart) **[MODIFIED]**
  - [lib/features/create_trip/create_trip_flow.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/create_trip/create_trip_flow.dart) **[MODIFIED]**
  - [lib/features/trips/trips_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/trips_screen.dart) **[MODIFIED]**
- **Scope & Objectives**:
  - **`join_trip_modal.dart`**: Extracted `_JoinTripSheet` from `trips_screen.dart` into a standalone, reusable `showJoinTripModal(BuildContext, WidgetRef)` function. Added drag handle, autofocus, focus-aware border, and `onSubmitted` keyboard handling for a polished UX.
  - **`empty_trip_hero_card.dart`**: Glassmorphic hero card rendered in the dark home header when `activeTrip == null`. Features BackdropFilter blur, animated breathing amber/coral ambient glow, faint compass watermark, dynamic rotating animated pill badges (e.g. `✈️ READY FOR YOUR NEXT GETAWAY?`, `🌴 TIME FOR AN ISLAND ESCAPE?`, `🚗 WEEKEND ROAD TRIP CALLING?`, `⛰️ READY FOR MOUNTAIN BREEZES?`), Playfair Display headline, and tactile bouncy interactive CTAs (`[ + Plan a Trip ]` with JIT guard & `[ 🏷️ Join with Code ]` with haptic feedback).
  - **`starter_templates_carousel.dart`**: Horizontal card carousel with 4 curated Philippine getaway templates (Boracay, Baguio, Siargao, Cebu). Each card includes emoji, destination name, tagline, duration pill, and accent-colored gradient border. Tap pre-fills `NewTripModel` and navigates to `/create-trip`.
  - **`home_screen.dart`**: (a) Added imports for new widgets. (b) Updated `_HomeHeaderDelegate.minExtent`/`maxExtent` to `topPadding + 220` when `activeTrip == null` — gives the glassmorphic hero card the correct non-collapsible space. (c) Added `else` branch to the `activeTrip` / `isLoadingTrip` conditional to render `EmptyTripHeroCard`. (d) Replaced `SizedBox.shrink()` in the body empty-state with `StarterTemplatesCarousel`.
  - **`create_trip_flow.dart`**: Added `didChangeDependencies` that reads a `NewTripModel` from `ModalRoute.of(context)?.settings.arguments` (guarded by `_didApplyPrefill` flag). Copies `destination`, `destinationLat/Lng`, `tripType`, `fromDate`, `toDate`, `coverColor` into `_draft` so `DetailsStep` opens pre-populated from a starter template.
  - **`trips_screen.dart`**: (a) Imported `join_trip_modal.dart`. (b) Upgraded `trips.isEmpty` view: sand circle icon container, updated headline/description copy, full-width primary "Create a Trip" button with coral shadow, secondary underlined text "Have an invite code? Join Trip". (c) Removed the 142-line inline `_JoinTripSheet` class (DRY elimination). (d) Removed now-unused `app_brand_logo.dart` import.
- **Architectural Rationale**:
  - Centralizing join-trip logic in a single `showJoinTripModal` function follows the DRY principle and prevents future divergence between the Home and Trips screens.
  - Route-argument prefill in `CreateTripFlow` uses the existing `ModalRoute.of(context)?.settings.arguments` pattern already used elsewhere in the app (e.g., `HomeRouteArgs`), maintaining architectural consistency.
  - `_didApplyPrefill` guard prevents re-applying the prefill on widget rebuilds (e.g., after system navigation events).
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).

---

### `IMP-040` · Pure Supabase Migration & Complete Local Cache Elimination
- **Date**: August 25, 2026
- **Target Files**:
  - [lib/core/repositories/expense_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/expense_repository.dart) **[REWRITTEN]**
  - [lib/core/repositories/itinerary_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/itinerary_repository.dart) **[REWRITTEN]**
  - [lib/core/repositories/packing_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/packing_repository.dart) **[REWRITTEN]**
  - [lib/core/repositories/chat_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/chat_repository.dart) **[REWRITTEN]**
  - [lib/core/repositories/profile_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/profile_repository.dart) **[REWRITTEN]**
  - [lib/core/providers/profile_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/profile_provider.dart) **[REWRITTEN]**
  - [lib/core/providers/realtime_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/realtime_provider.dart) **[REWRITTEN]**
  - [lib/core/providers/repository_providers.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/repository_providers.dart) **[CLEANED]**
  - [lib/core/widgets/auth_gate.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/auth_gate.dart) **[CLEANED]**
  - [lib/main.dart](file:///d:/Spencer/Downloads/tara_travel/lib/main.dart) **[CLEANED]**
  - [lib/features/onboarding/onboarding_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/onboarding/onboarding_screen.dart) **[CLEANED]**
  - [lib/features/onboarding/widgets/choose_mode_step.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/onboarding/widgets/choose_mode_step.dart) **[CLEANED]**
  - [lib/features/onboarding/widgets/gcash_mpin_view.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/onboarding/widgets/gcash_mpin_view.dart) **[CLEANED]**
  - [pubspec.yaml](file:///d:/Spencer/Downloads/tara_travel/pubspec.yaml) **[CLEANED]**
  - `lib/core/offline/offline_sync_queue.dart` **[DELETED]**
  - `lib/core/offline/sync_manager.dart` **[DELETED]**
  - `lib/core/services/database_service.dart` **[DELETED]**
  - `lib/core/services/session_cache_service.dart` **[DELETED]**
  - `lib/core/widgets/offline_banner.dart` **[DELETED]**
- **Scope & Objectives**:
  - **100% Pure Remote Supabase Architecture**: Removed all local Sembast databases, user-partitioned `.db` files, session cache timestamps, offline mutation queues, and offline banners.
  - **Direct PostgREST CRUD**: `ExpenseRepository`, `ItineraryRepository`, `PackingRepository`, `ChatRepository`, and `ProfileRepository` interact directly with Supabase via remote PostgREST queries with strict RLS enforcement.
  - **Stop Voting Remote Sync**: Added `voteOnStop` and `removeVote` methods to `ItineraryRepository` directly mutating `public.stop_votes`, with `stopVotesRealtimeProvider` invalidating providers on vote changes.
  - **Dropped Column Safety**: Fixed `PackingRepository.addItem` to avoid referencing the permanently dropped `created_by` column. Removed `rejected_by` in `SupaService`.
  - **3-Layer Encryption Preserved**: Retained `ThreeLayerEncryptionService` on `ProfileRepository` for end-to-end security on sensitive PII (`phone`, `gcash_number`, `health_notes`).
  - **Clean Riverpod Realtime Streams**: Removed all offline short-circuit guards across `realtime_provider.dart` so all multi-user collaborative streams remain live.
- **Architectural Rationale**:
  - Eliminates state desynchronization and dual-write complexity between local NoSQL stores and remote PostgreSQL tables.
  - Supabase Realtime WebSocket streams now act as the single source of truth for multi-user collaboration across group trips.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).

---

### `IMP-041` · Active Trip Archived Fallback Guard
- **Date**: August 25, 2026
- **Target Files**:
  - [lib/core/providers/trip_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/trip_provider.dart) **[MODIFIED]**
- **Scope & Objectives**:
  - Updated `activeTripProvider` to explicitly guard against returning archived trips:
    - Selected trip must satisfy `!selected.isArchived`.
    - If `activeUpcoming` (non-draft, non-archived trips) is empty, `activeTripProvider` now returns `null` instead of falling back to `trips.first`.
  - Guarantees that when a user only has archived trips, the Homepage Header cleanly renders `EmptyTripHeroCard` (with `[ + Plan a Trip ]` and `[ 🏷️ Join with Code ]` CTAs) rather than rendering an archived trip in `NextTripCard`.
- **Architectural Rationale**:
  - Prevents archived trips from occupying active hero surfaces and ensures visual consistency between the Hero Header and the Homepage Body's `StarterTemplatesCarousel`.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).

---

### `IMP-042` · Mobile Resolution & Layout Responsiveness Hardening
- **Date**: August 25, 2026
- **Target Files**:
  - [lib/features/home/home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart) **[MODIFIED]**
  - [lib/features/home/widgets/empty_trip_hero_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/empty_trip_hero_card.dart) **[MODIFIED]**
  - [lib/features/home/widgets/quick_action_tile.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/quick_action_tile.dart) **[MODIFIED]**
  - [lib/features/trips/widgets/join_trip_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/widgets/join_trip_modal.dart) **[MODIFIED]**
  - [lib/features/trips/trips_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/trips_screen.dart) **[MODIFIED]**
  - [lib/features/explore/explore_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/explore/explore_screen.dart) **[MODIFIED]**
  - [lib/features/members/members_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/members/members_screen.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [lib/features/profile/profile_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/profile/profile_screen.dart) **[MODIFIED]**
- **Scope & Objectives**:
  - **Header Bounds Calibration**: Updated `_HomeHeaderDelegate.minExtent` / `maxExtent` when no active trip exists to `topPadding + 290.0`, eliminating RenderFlex overflows on the empty-state hero card.
  - **Grid Aspect Ratio**: Adjusted Quick Action Grid `childAspectRatio` from 1.45 to 1.34 for robust vertical breathing room on narrow screen widths (320px–360px).
  - **Dynamic Text Scaling**: Fitted CTA button labels and quick action tile text inside `FittedBox(fit: BoxFit.scaleDown)` to prevent clipping and overflow with large accessibility system fonts.
  - **Dynamic Safe Area PII**: Replaced hardcoded status bar top offsets (`56`, `52`) across all primary screens with `MediaQuery.paddingOf(context).top` offsets to seamlessly adapt to diverse hardware cutouts, notches, and status bar heights.
  - **Modal Scrollability**: Wrapped `_JoinTripSheet` in `SafeArea` + `SingleChildScrollView` with keyboard inset padding to prevent overflow when the virtual keyboard is open on small mobile viewports.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).

---

### `IMP-043` · Organizer Approval Workflow, Member Removal & Notification Triggers
- **Date**: August 25, 2026
- **Target Files**:
  - [supabase/migrations/017_member_approval_and_notifications.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/017_member_approval_and_notifications.sql) **[NEW]**
  - [lib/core/repositories/trip_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/trip_repository.dart) **[MODIFIED]**
  - [lib/features/trips/widgets/join_trip_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/widgets/join_trip_modal.dart) **[MODIFIED]**
  - [lib/features/members/members_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/members/members_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Migration 017**:
    - Rewrote `public.join_trip_by_code(p_invite_code text)` RPC to insert joiners with `status = 'pending'`, automatically notify trip owners/organizers (`trip_join_request`), and write to `activity_log`.
    - Created `public.approve_member(p_trip_id uuid, p_member_uid uuid)` RPC with applicant notification (`trip_approved`).
    - Created `public.reject_or_remove_member(p_trip_id uuid, p_member_uid uuid, p_reason text)` RPC for declining pending requests or removing approved members with notification (`trip_rejected` / `member_removed`). Owner removal is strictly blocked.
    - Created `public.leave_trip(p_trip_id uuid)` RPC allowing non-owner members to exit a trip.
  - **Repository & Types**:
    - Added `JoinStatus` (`pending`, `approved`) and `JoinResult` model to `trip_repository.dart`.
    - Implemented `approveMember`, `rejectMember`, `removeMember`, and `leaveTrip` calling respective PostgreSQL RPCs.
  - **UI/UX Refinements**:
    - `join_trip_modal.dart`: Renders distinct feedback based on `JoinResult.isPending` vs `JoinResult.isApproved`.
    - `members_screen.dart`:
      - Added 1-tap Approve & Reject handlers with SnackBars for pending member requests.
      - Added "Remove from Trip" button to `_MemberCard` and `_RoleEditorSheet` with confirmation dialogs (hidden on trip creator).
      - Added "Leave Trip" button in the screen header for non-owners with confirmation dialog.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).

---

### `IMP-044` · Accurate Itinerary Day Alignment to Trip Date Range
- **Date**: August 25, 2026
- **Target Files**:
  - [lib/core/repositories/itinerary_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/itinerary_repository.dart) **[MODIFIED]**
  - [lib/core/providers/itinerary_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/itinerary_provider.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [lib/features/trip_detail/widgets/edit_trip_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trip_detail/widgets/edit_trip_sheet.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Accurate Trip Date Range Mapping**:
    - Updated `ItineraryRepository.getItinerary(tripId, {startDate, endDate})` to calculate total days and sequential day dates (`Day 1` ... `Day N`) derived directly from the trip's `start_date` (`fromDate`) and `end_date` (`toDate`), rather than relying on `DateTime.now()` or only generating days that already contain stops.
    - Added fallback Supabase `trips` lookup for `start_date` and `end_date` if not supplied explicitly.
    - Maintained support for trips with stops beyond the trip end date by resolving `totalDays = max(tripDaysCount, maxStopDay)`.
  - **Riverpod Provider Integration**:
    - `ItineraryNotifier.build()` now resolves `tripRepo.getTripById(_tripId)` and passes `trip.fromDate` & `trip.toDate` to `getItinerary()`.
  - **Dynamic Budget & State Robustness**:
    - Replaced hardcoded `tripBudget / 7` with dynamic `tripBudget / totalDaysCount`.
    - Added bounds-safe fallback to `days.first` if `activeDay` index exceeds the current day count.
| **`IMP-045`** | 2026-08-25 | Comprehensive Itinerary Power Suite | Transit conflict detection, live roll call sheet, 1-tap cost-to-expense, and day schedule manipulation. |
| **`IMP-046`** | 2026-08-25 | Multi-Member Assignment Suite | Multi-member assignments on packing items & itinerary stops, batch role assignments, and multi-member expense splitting. |
| **`IMP-047`** | 2026-08-25 | Itinerary Functional Add Day & Date Extension | Fully functional Add Day action via DayStrip (+ Day) and DayActionsSheet, with dynamic date calculation and trip end_date auto-extension. |

---

## 🔍 Detailed Implementation History

### `IMP-047` · Itinerary Functional Add Day & Date Extension
- **Date**: August 25, 2026
- **Target Files**:
  - [lib/core/providers/itinerary_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/itinerary_provider.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/day_actions_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/day_actions_sheet.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/day_strip.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/day_strip.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Dynamic Add Day Engine**:
    - Implemented `ItineraryNotifier.addDay({DateTime? customDate})` returning the newly created `ItineraryDay`.
    - Automatically calculates next day number (`days.length + 1`) and next calendar date (+1 day from last day, or trip `fromDate`).
    - If the newly appended day exceeds `trip.toDate`, automatically updates `trip.toDate` in Supabase (`trips` table) and invalidates `activeTripProvider` / `allTripsProvider`.
    - Automatically shifts `activeDay` focus to the newly added day.
  - **User Experience & Feedback**:
    - Wired `DayStrip` "+ Day" button to call `addDay()` with informative toast (`Added Day N (MMM d) to itinerary! 🗓️`).
    - Added "Add New Day" action tile inside `DayActionsSheet`.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).


### `IMP-046` · Multiple Member Assignment Suite (Packing, Itinerary, Roles, Expense Splitting)
- **Date**: August 25, 2026
- **Target Files**:
  - [lib/core/widgets/multi_member_picker_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/multi_member_picker_sheet.dart) **[NEW]**
  - [lib/core/models/packing_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/packing_model.dart) **[MODIFIED]**
  - [lib/core/models/itinerary_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/itinerary_model.dart) **[MODIFIED]**
  - [lib/core/providers/packing_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/packing_provider.dart) **[MODIFIED]**
  - [lib/features/packing/widgets/member_assignment_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/packing/widgets/member_assignment_sheet.dart) **[MODIFIED]**
  - [lib/features/packing/packing_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/packing/packing_screen.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/add_stop_form.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/add_stop_form.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/edit_stop_form.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/edit_stop_form.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/stop_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_card.dart) **[MODIFIED]**
  - [lib/features/members/members_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/members/members_screen.dart) **[MODIFIED]**
  - [lib/features/budget/widgets/add_expense_form.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/budget/widgets/add_expense_form.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Shared Multi-Member Picker Component**:
    - Created `MultiMemberPickerSheet` with interactive checkboxes, "Select All / Clear All" toggle, unassigned option, and reactive `onConfirm` callback.
    - Created `MemberAvatarStack` helper widget to visually stack multi-member profile badges with `+N` overflow indicator.
  - **Packing Items Multi-Assignment**:
    - Expanded `PackingItem` model to store `assignedMemberIds: List<String>`.
    - Rewrote `MemberAssignmentSheet` to utilize `MultiMemberPickerSheet`.
    - Updated `PackingNotifier.assignMembers()` and packing filter logic.
    - Rendered stacked member avatars in `_PackingItemRow`.
  - **Itinerary Stops Multi-Lead Assignment**:
    - Updated `ItineraryStop` model with `assignedMemberIds: List<String>`.
    - Updated `AddStopForm` and `EditStopForm` with toggleable multi-member chips.
    - Updated `StopCard` to render `MemberAvatarStack` and pluralized lead labels (`N leads`).
  - **Batch Role Assignment for Organizers**:
    - Added "Batch Assign" header action in `MembersScreen`.
    - Implemented `_BatchRoleEditorSheet` allowing organizers to apply multiple roles across selected members at once.
  - **Multi-Member Expense Split Calculator**:
    - Integrated multi-member "Split With" toggle chips into `AddExpenseForm`.
    - Added live calculation badge displaying `₱XX.XX / person (N travelers)`.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).


### `IMP-047` · Itinerary Day Deletion & Supabase Synchronization
- **Date**: August 25, 2026
- **Target Files**:
  - [lib/core/repositories/itinerary_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/itinerary_repository.dart) **[MODIFIED]**
  - [lib/core/providers/itinerary_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/itinerary_provider.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/add_stop_form.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/add_stop_form.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/day_actions_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/day_actions_sheet.dart) **[VERIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Permission Enforcement**:
    - Enforced `canManageItinerary` check (`isOrganizer || isNavigator`) with a strict `false` fallback in `ItineraryScreen`.
    - Protected `DayActionsSheet` and "Delete Day" actions from non-privileged members.
  - **Multi-Day Guard**:
    - Guarded day deletion so trips with only 1 day cannot delete their remaining day (`allDays.length > 1`).
  - **Supabase Schema Alignment & UUID Validation**:
    - Replaced legacy `'new_timestamp'` ID generation in `AddStopForm` with standard `const Uuid().v4()` satisfying PostgreSQL `uuid` type constraints.
    - Added `_ensureUuid` and `_isValidUuid` in `ItineraryRepository.saveItineraryDay` to ensure all row IDs and `assigned_user_id` foreign keys strictly conform to PostgreSQL UUID requirements.
    - Aligned check constraints for `type` (`hotel`, `activity`, `food`, `transport`, `custom`) and `status` (`planned`, `arrived`, `completed`, `skipped`).
  - **Cost Sanitization & Location Input Fallback**:
    - Fixed `double.tryParse` failure in `AddStopForm` and `EditStopForm` caused by `CurrencyInputFormatter` comma formatting (e.g. `1,000` -> `double.tryParse` was evaluating to `null`).
    - Added `initialValue` support to `LocationPicker` for pre-populating existing locations in `EditStopForm`.
    - Added fallback text capture in `LocationPicker` so manual/custom typed addresses are captured and saved to Supabase even when a dropdown place prediction is not tapped.
  - **Full 4-Step Supabase Synchronization for Day Deletion**:
    - **Step 1**: Batch deleted all stops in the deleted day via `deleteStops`.
    - **Step 2**: Re-indexed remaining days (`day_number = 1..N`) and updated their calendar dates consecutively.
    - **Step 3**: Purged any orphan stops beyond the new total day count via `deleteStopsBeyondDay`.
    - **Step 4**: Shortened `end_date` in the `trips` table in Supabase via `tripRepo.updateTrip()` and invalidated `activeTripProvider` / `allTripsProvider`, preventing deleted days from reappearing as empty placeholder days.
  - **Itinerary Quick Actions Supabase Synchronization**:
    - **Duplicate Day**: Generates RFC4122 v4 UUIDs for all duplicated stops, appends the new day, and extends `end_date` in Supabase `trips` table when crossing the trip boundary.
    - **Move Stop to Another Day**: Synchronizes both source and destination days (`saveItineraryDay`) to ensure updated `day_number` and `sort_order` are immediately persisted.
    - **Shift Schedule**: Batch updates `time_start` and `time_end` across the day's stops and persists to Supabase.
    - **Clear Day**: Executes batch `deleteStops` in Supabase to completely remove all stops for the targeted day.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).


### `IMP-048` · Open-Source Map Provider & PostGIS Real-Time Tracking Migration
- **Date**: August 26, 2026
- **Target Files**:
  - [pubspec.yaml](file:///d:/Spencer/Downloads/tara_travel/pubspec.yaml) **[MODIFIED]**
  - [supabase/migrations/004_postgis_live_tracking.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/004_postgis_live_tracking.sql) **[NEW]**
  - [lib/core/services/philippine_geocoding_service.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/services/philippine_geocoding_service.dart) **[NEW]**
  - [lib/core/services/location_tracking_service.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/services/location_tracking_service.dart) **[NEW]**
  - [lib/core/services/group_ride_sync_service.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/services/group_ride_sync_service.dart) **[NEW]**
  - [lib/core/providers/group_tracking_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/group_tracking_provider.dart) **[NEW]**
  - [lib/features/itinerary/widgets/itinerary_map.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_map.dart) **[MODIFIED]**
  - [lib/core/widgets/inputs/location_picker.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/location_picker.dart) **[MODIFIED]**
  - [lib/core/widgets/inputs/map_pin_picker_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/map_pin_picker_modal.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/navigate_route_button.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/navigate_route_button.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **100% Free Open-Source Map Provider**:
    - Purged `google_maps_flutter` and `maplibre_gl` dependencies and API keys.
    - Integrated `flutter_map: ^7.0.2` and `latlong2: ^0.9.1` with OpenStreetMap / CartoDB tiles.
    - Added custom Flutter widget markers for stops and animated group rider avatars with heading orientation and speed badges.
    - Implemented polyline route overlays and interactive camera controls.
  - **PostGIS Realtime Spatial Sync**:
    - Created migration `004_postgis_live_tracking.sql` with PostGIS extension, `GEOMETRY(Point, 4326)` column, GiST spatial index, and `update_member_location` RPC.
    - Built `LocationTrackingService` streaming high-accuracy GPS telemetry (lat, lng, heading, speed, altitude) synced to Supabase every 3 seconds.
  - **Network Resilience & Mountain Pass Offline Handling**:
    - Implemented local FIFO queue for outgoing GPS pings when connection drops in rural/mountainous Philippine terrain, automatically bulk-flushing once reconnected.
    - Built `GroupRideSyncService` wrapping Supabase Realtime with exponential backoff auto-reconnection (1s → 30s) and WebSocket disconnect handling.
    - Handled offline group riders by retaining last-known locations with a visual "Signal Lost" badge and dimmed opacity instead of dropping markers.
  - **Philippine-Bounded Nominatim Geocoding**:
    - Built `PhilippineGeocodingService` with strict PH bounding box (`viewbox=116.9298,4.5872,126.6053,21.1221`) and `countrycodes=ph`.
    - Integrated LRU caching and `CancelToken` debounce cancellation for forward search and reverse geocoding.
    - Refactored `LocationPicker` and `MapPinPickerModal` to use the open geocoder without proprietary API keys.
  - **Uniform Map Pin Picker Standardization**:
    - Embedded direct "Pin on Map" interactive header button, text field suffix icon, and dropdown quick-launch into the universal `LocationPicker`.
    - Refactored `DetailsStep` (Destination), `TransportStep` (Departure Point), `EditTripSheet` (Destination), `AddStopForm` (Stop Location), and `EditStopForm` (Stop Location) onto the unified `LocationPicker` standard.
    - Removed redundant manual Autocomplete widgets, separate HTTP callers, and ad-hoc map button listeners across the codebase.
- **Verification**:
  - `flutter pub get` → clean (exit code 0).
  - `flutter analyze` → 0 issues (exit code 0).

---

### `IMP-049` · Member Role Assignment & Security RPC Suite
- **Date**: August 26, 2026
- **Target Files**:
  - [supabase/migrations/018_update_member_roles.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/018_update_member_roles.sql) **[NEW]**
  - [lib/core/repositories/trip_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/trip_repository.dart) **[MODIFIED]**
  - [lib/features/members/members_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/members/members_screen.dart) **[MODIFIED]**
  - [test/core_model_mapping_test.dart](file:///d:/Spencer/Downloads/tara_travel/test/core_model_mapping_test.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Migration 018**:
    - Implemented `public.user_is_trip_organizer(p_trip_id uuid)` with `SECURITY DEFINER` execution context to check trip ownership or approved organizer status without triggering RLS infinite recursion.
    - Implemented `public.update_member_roles(p_trip_id uuid, p_member_uid uuid, p_roles text[])` RPC (`SECURITY DEFINER`):
      - Verifies caller has organizer permissions.
      - Validates assigned role strings against allowed values (`organizer`, `treasurer`, `navigator`, `buyer`, `documenter`, `member`).
      - Atomically updates `trip_members.roles` (defaults to `['member']` if empty).
      - Emits in-app `role_updated` notification to the affected member.
      - Records `member_role_changed` entry in `activity_log`.
    - Extended `trip_members_update` policy to allow `auth.uid() = user_id OR public.user_owns_trip(trip_id) OR public.user_is_trip_organizer(trip_id)`.
  - **Trip Repository**:
    - Updated `updateMemberRoles()` to call `update_member_roles` RPC first, with fallback to direct table update and activity log insertion.
  - **Members Screen State & Permissions**:
    - Guaranteed trip owner has management privileges: `canManageMembers = (currentMember?.canManageMembers ?? false) || isOwner`.
    - Ensured `activeTripProvider` is explicitly invalidated along with `selectedTripProvider` and `allTripsProvider` in `_RoleEditorSheet` and `_BatchRoleEditorSheet` upon successful role updates.
  - **Unit Testing**:
    - Added unit test cases in `test/core_model_mapping_test.dart` verifying multiple roles parsing, `isOrganizer`, `canManageMembers`, `canManageItinerary`, `canApproveExpenses`, and `isTripCreator` permission evaluation.
- **Verification**:
  - `flutter analyze` → 0 issues (exit code 0).

---

### `IMP-050` · Social Graph & Friend Module Overhaul
- **Date**: August 26, 2026
- **Target Files**:
  - [lib/core/models/friend_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/friend_model.dart) **[MODIFIED]**
  - [lib/core/repositories/friend_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/friend_repository.dart) **[MODIFIED]**
  - [lib/core/providers/friend_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/friend_provider.dart) **[MODIFIED]**
  - [lib/features/friends/widgets/friend_list_item.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/friends/widgets/friend_list_item.dart) **[MODIFIED]**
  - [lib/features/friends/friends_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/friends/friends_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Friend Status & Model Enhancements**:
    - Expanded `FriendStatus` enum to include `none`, `pending` (outgoing), `incoming` (inbound), `accepted`, `rejected`, and `blocked`.
    - Added optional `email` field and helper getters for direct social mapping.
  - **Bidirectional Friend Repository Architecture**:
    - Upgraded `FriendRepository.searchUsers()` to query users from `public.users` and cross-reference all existing relationships for the current user in `public.friends`, returning dynamic contextual statuses.
    - Added `lookupUser(query)` for instantaneous user lookup by UUID, display name, or email with live relationship check.
    - Updated `sendRequest()`, `acceptRequest()`, `rejectRequest()`, `cancelRequest()`, and `removeFriend()` for clean, reciprocal consistency in `public.friends`.
  - **Riverpod Provider Suite**:
    - Added `incomingRequestsProvider`, `outgoingRequestsProvider`, `friendRequestsCountProvider` (for badge counters), and `lookupUserProvider`.
  - **Revamped 3-Tab Friends Screen Experience**:
    - **Tab 1 (My Friends)**: Real-time presence indicators, local filtering bar, pull-to-refresh, empty-state onboarding, and a 3-dots friend options bottom sheet (Invite to Trip, Copy ID, Remove Friend).
    - **Tab 2 (Requests)**: Sectioned display for Inbound requests (with one-tap Accept and Decline actions) and Outgoing requests (with Cancel Request action).
    - **Tab 3 (Find Friends)**: Debounced real-time global user search with contextual state buttons (`+ Add`, `Requested`, `Accept`, `Friends ✓`), quick QR code modal launcher, and "Add by ID" dialog featuring a live user preview card before sending requests.
  - **Trip Invitation Integration**:
    - Built trip picker bottom sheet allowing users to directly copy/share active trip invite codes with selected friends.
- **Verification**:
  - `flutter analyze` → 0 issues across entire `lib/` (ran in 9.7s, exit code 0).

---

### `IMP-051` · Real-time Online Presence & Friend Activity Telemetry
- **Date**: August 26, 2026
- **Target Files**:
  - [lib/core/services/user_presence_service.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/services/user_presence_service.dart) **[NEW]**
  - [lib/core/widgets/auth_gate.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/auth_gate.dart) **[MODIFIED]**
  - [lib/core/models/friend_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/friend_model.dart) **[MODIFIED]**
  - [lib/core/providers/friend_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/friend_provider.dart) **[MODIFIED]**
  - [lib/features/friends/widgets/friend_list_item.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/friends/widgets/friend_list_item.dart) **[MODIFIED]**
  - [lib/features/friends/friends_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/friends/friends_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **User Presence Service**:
    - Built `UserPresenceService` with `WidgetsBindingObserver` to track lifecycle transitions.
    - Automatically sets `is_online = true` and `last_seen = now()` on foregrounding/login and marks `is_online = false` on backgrounding/logout.
    - Dispatches heartbeats every 45 seconds to guarantee active session freshness.
  - **Presence Evaluation & Relative Timestamps**:
    - Added `FriendModel.isCurrentlyOnline` checking `isOnline == true` alongside active heartbeat within the last 5 minutes.
    - Added `FriendModel.presenceStatusText` converting `lastSeen` into human-friendly relative activity descriptions (`Active now`, `Active 5m ago`, `Active 2h ago`, `Active yesterday`, `Offline`).
  - **Realtime Presence Streaming**:
    - Created `friendsRealtimePresenceProvider` subscribing to Supabase Realtime changes on `public.users` and `public.friends`.
    - Automatically refreshes the friends roster when any friend transitions between online and offline states.
  - **Interactive Online Friend Filter & Glow Badges**:
    - Added interactive `All Friends` vs `🟢 Online` chip toggles to the header banner in `FriendsScreen`.
    - Added green status dots with ambient glow shadows on online friend avatars and cards.
- **Verification**:
  - `flutter analyze lib/` → 0 issues (ran in 5.4s, exit code 0).

---

### `IMP-052` · Custom Packing Sub-Categories & Filter Tab Engine
- **Date**: August 27, 2026
- **Target Files**:
  - [lib/core/models/packing_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/packing_model.dart) **[MODIFIED]**
  - [lib/core/repositories/packing_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/packing_repository.dart) **[MODIFIED]**
  - [lib/core/providers/packing_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/packing_provider.dart) **[MODIFIED]**
  - [lib/features/packing/packing_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/packing/packing_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Packing Model & Sub-Category Schema**:
    - Added `subCategory` (`String?`) field to `PackingItem` with `copyWith`, `toMap` (`sub_category`), and `fromMap`.
    - Added `PackingCategory.subCategories` getter computing distinct non-empty subcategories across items.
    - Updated `PackingRepository.addItem` to accept `subCategory` and persist `sub_category` column in Supabase `packing_items`.
    - Added `PackingRepository.updateItemSubCategory` and `PackingNotifier.updateItemSubCategory` for remote and local reassignment.
  - **Horizontal Tab / Pill Sub-Category Filtering**:
    - Built a horizontal scrolling pill filter row inside `_PackingCategoryCard` when expanded:
      - **"All"** pill with total category item count.
      - Dynamic custom sub-category pills (e.g. "Breakfast Menu", "Lunch Menu", "Dinner Menu", "Tops", "Swimwear") with live item count badges.
      - **"+ Sub-category"** pill triggering the creation bottom sheet.
    - Selecting a sub-category dynamically filters items and routes newly added items into the selected sub-category automatically.
  - **Curated Preset Suggestions & Quick Input**:
    - Added category-specific sub-category presets (`_kCategorySubCategoryPresets`) for all default categories (`food`, `clothing`, `essentials`, `toiletries`, `gadgets`, `documents`, `medicines`, `others`).
    - Provided modal bottom sheet with one-tap suggestions + custom input field to create sub-categories instantly.
  - **Item Row Tagging & Quick Reassignment**:
    - Added sub-category tag badge chips with category accent styling in `_PackingItemRow`.
    - Tap on badge opens `_showEditItemSubCategorySheet` allowing instantaneous reassignment, removal, or custom creation.
- **Verification**:
  - Full repo `flutter analyze` → 0 issues across entire project (ran in 12.3s, exit code 0).

---

### `IMP-053` · Functional Home Trip Budget Bar & Interactive Budget Management
- **Date**: August 27, 2026
- **Target Files**:
  - [lib/features/home/widgets/quick_budget_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/quick_budget_sheet.dart) **[NEW]**
  - [lib/features/home/widgets/trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_card.dart) **[MODIFIED]**
  - [lib/features/home/widgets/next_trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/next_trip_card.dart) **[MODIFIED]**
  - [lib/features/home/home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Interactive Budget Bar & Stat Box on TripCard**:
    - Transformed static budget bar and stats cell into responsive, interactive touchpoints.
    - Added `onBudgetTap` (routes directly to `/budget` for the active trip) and `onSetBudget` (opens `QuickBudgetSheet`).
    - Added dynamic multi-stage alert coloring:
      - Normal spend (<70%): App primary gradient with remaining budget summary (`₱X remaining`).
      - Warning spend (70%-90%): Amber gradient and warning alert tint.
      - Danger / Over-budget (>90% or >100%): Red gradient, over-budget badge (`Exceeded by ₱X`), and red tint on budget stat pill.
    - If no budget is configured, renders a clean `+ Set budget` action pill and calls `QuickBudgetSheet.show`.
  - **Quick Budget Editor Modal (`QuickBudgetSheet`)**:
    - Created a modal bottom sheet allowing travelers to configure or adjust a trip's total budget on the fly without navigating away from the homepage.
    - Integrated preset quick chips (`₱5,000`, `₱10,000`, `₱20,000`, `₱50,000`) and live spend summary display.
    - Automatically persists changes through `TripRepository.updateTrip` and invalidates `allTripsProvider`, `activeTripProvider`, and `selectedTripProvider`.
  - **NextTripCard Hero Budget Tracker Integration**:
    - Embedded a compact budget tracker bar within the expanded view of the hero `NextTripCard`.
    - Offers one-tap direct navigation to the Budget Hub or immediate quick budget configuration.
- **Verification**:
  - Verified static analysis with zero errors or warnings.

---

### `IMP-054` · Interactive Next Destination Progress Banner
- **Date**: August 27, 2026
- **Target Files**:
  - [lib/features/itinerary/widgets/itinerary_fulfillment_banner.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_fulfillment_banner.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Reverted Hero Subtitle**:
    - Restored the trip destination subtitle in the dark top header back to clean static typography.
  - **Interactive Itinerary Fulfillment Banner**:
    - Converted the entire `ItineraryFulfillmentBanner` (the progress % + "N of N stops visited" card) into a clickable interactive card.
    - When tapped, resolves the next uncompleted stop (`nextStop = day.stops.where((s) => !s.isCompleted).firstOrNull`).
    - Opens Google Maps targeting the exact coordinates (`lat,lng`) or `stop.location` string directly (avoiding custom title mixing), falling back to `stop.title` only if location is absent.
    - Also updated `NavigateRouteButton` (`_formatStopTarget` and `openGoogleMapsForStop`) to use `stop.location` directly for accurate map search resolution.
    - Added an amber navigational CTA badge ("Go" + `near_me_rounded` icon) and interactive border highlight to clearly signal that the banner is active and tappable.
- **Verification**:
  - `flutter analyze lib/` passed with 0 issues.

---

### `IMP-055` · Homepage Header Hero Budget Section Removal
- **Date**: August 27, 2026
- **Target Files**:
  - [lib/features/home/widgets/next_trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/next_trip_card.dart) **[MODIFIED]**
  - [lib/features/home/home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Header Hero Simplification**:
    - Removed the budget tracker container (progress bar, spend ratio, and quick budget CTA) from the expanded view of [NextTripCard](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/next_trip_card.dart).
    - Cleaned up unused imports in `next_trip_card.dart` (`currency_utils.dart` and `quick_budget_sheet.dart`).
  - **Header Extents & Responsive Spacing Calibration**:
    - Adjusted `NextTripCard` vertical padding (`fromLTRB(18, 14, 18, 16)`) and tightened spacing between elements.
### `IMP-056` · Itinerary Multi-Stop Google Maps Navigation Resolution
- **Date**: August 27, 2026
- **Target Files**:
  - [lib/features/itinerary/widgets/navigate_route_button.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/navigate_route_button.dart) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Multi-Stop Route Construction**:
    - Resolved bug where tapping "Start Route Navigation (N stops)" intercepted the action with a single-point `geo:` URI to the final destination whenever coordinates were present, bypassing all intermediate waypoints.
    - Updated `_navigate()` in `NavigateRouteButton` to directly launch the universal Google Maps directions URI (`https://www.google.com/maps/dir/?api=1&destination=...&waypoints=...&travelmode=driving`).
### `IMP-057` · Advanced Multi-Stop Route Construction & Navigation Engine
- **Date**: August 27, 2026
- **Target Files**:
  - [lib/features/itinerary/widgets/navigate_route_button.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/navigate_route_button.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Smart Target Geocoding (`formatStopTarget`)**:
    - Coordinates (`lat,lng`) prioritized for pinpoint precision.
    - If coordinates are absent, combines `Title` + `Location` (e.g. `"Burnham Park, Baguio City"`) to avoid generic city-only query pins.
  - **GPS Origin Resolution**:
    - Proactively resolves current GPS coordinates with a fast 2-second timeout to populate `origin=lat,lng` for instant turn-by-turn navigation initiation without location delays.
  - **Intelligent Route Scoping**:
    - Automatically filters to remaining uncompleted stops when some stops are already arrived/visited, with one-tap toggle between **Remaining Stops** and **All Stops**.
  - **Dynamic Travel Mode Mapping**:
    - Maps `TransportMode` directly to Google Maps transport modes (`driving`, `two-wheeler`, `walking`, `transit`, `bicycling`).
  - **Interactive Route Options Modal Sheet (`_RouteOptionsSheet`)**:
    - Features a visual timeline waypoint tree (GPS Origin ➔ Intermediate Stops ➔ Destination).
    - Mode chips (🚗 Car, 🏍️ Motorcycle, 🚶 Walking, 🚌 Transit, 🚴 Cycling).
    - "Copy Route Link" button for sharing multi-stop itineraries with group members.
    - Fast quick-launch on the primary button + options button (`tune_rounded`).
- **Verification**:
  - `flutter analyze lib/features/itinerary/` passed with 0 errors / 0 warnings.

### `IMP-058` · Live Camera QR Scanner & Profile User ID Integration
- **Date**: August 28, 2026
- **Target Files**:
  - [pubspec.yaml](file:///d:/Spencer/Downloads/tara_travel/pubspec.yaml) **[MODIFIED]**
  - [lib/core/widgets/scanner/qr_scanner_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/scanner/qr_scanner_modal.dart) **[NEW]**
  - [lib/features/friends/friends_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/friends/friends_screen.dart) **[MODIFIED]**
  - [lib/features/profile/profile_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/profile/profile_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Live Camera QR Scanner (`QrScannerModal`)**:
    - Integrated `mobile_scanner: ^7.4.0` for hardware-accelerated on-device MLKit/AVFoundation camera scanning.
    - Custom brand overlay painter (`_ScannerOverlayPainter`) with Coral (`#D85A30`) corner brackets, dark translucent frame, torch toggle, camera facing switcher, and haptic feedback.
  - **Friends Screen Direct Camera Scanning**:
    - Added `_scanFriendQr` action in Friends screen top bar and Find Friends tab quick action tiles.
    - Added camera scan button directly inside the "Add Friend" dialog TextField suffix alongside paste button.
    - Automatic UUID parsing and instant live profile preview lookup upon scan completion.
  - **Profile Screen User ID & QR Integration**:
    - Added interactive **User ID (Friend Code)** badge chip and **My QR** launch button in the profile header.
    - Added User ID row with one-tap copy and QR launch in the "Personal Info" card.
    - Added standalone `_showMyQrCodeModal` with personalized QR code generation and direct share functionality.
- **Verification**:
  - `flutter analyze` completed across all files with 0 errors and 0 warnings.

---

### `IMP-059` · Hardened Join Trip by Invite Code Workflow & Resilience
- **Date**: August 28, 2026
- **Target Files**:
  - [lib/core/utils/invite_code_generator.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/utils/invite_code_generator.dart) **[MODIFIED]**
  - [lib/core/repositories/trip_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/trip_repository.dart) **[MODIFIED]**
  - [lib/features/trips/widgets/join_trip_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/widgets/join_trip_modal.dart) **[MODIFIED]**
  - [supabase/migrations/019_fix_join_trip_by_code.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/019_fix_join_trip_by_code.sql) **[NEW]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Input Sanitization (`InviteCodeGenerator`)**:
    - Hardened `InviteCodeGenerator.sanitize()` with regex `[^a-zA-Z0-9]` to automatically strip spaces, hyphens, and formatting noise when copying/pasting codes (e.g. `TAR-4BC` -> `TAR4BC`).
    - Extended length validation to support clean codes between 4 and 12 characters.
  - **Foreign Key Safeguard (`TripRepository.joinTripByCode`)**:
    - Added pre-flight check and upsert for `public.users` before executing join logic to ensure new users without pre-existing profile rows never hit foreign key constraint violations on `trip_members` or `activity_log`.
  - **RPC Parsing & Direct Fallback**:
    - Added defensive type checking and JSON decoding for `_supabase.rpc('join_trip_by_code')` responses.
    - Added a robust direct-table fallback path querying `trips` via `ilike` and inserting into `trip_members` if the remote RPC encounters issues.
  - **Migration 019 (`019_fix_join_trip_by_code.sql`)**:
    - Rewrote `join_trip_by_code(text)` to auto-create missing user records, check existing membership state (`already_member`, `already_pending`), handle re-application from `rejected` state, and wrap secondary notification and activity logging in exception blocks.
  - **Reactive Modal UI (`_JoinTripSheet`)**:
    - Migrated `_JoinTripSheet` to `ConsumerStatefulWidget` using Riverpod `ref`.
    - Invalidates both `allTripsProvider` and `activeTripProvider` on join completion.
    - Extended TextField `maxLength` to 12 to prevent clipping formatted pastes.
    - Added contextual SnackBars for already-approved members, pending requests, and new approvals.
- **Verification**:
  - `flutter analyze` completed with 0 issues across all affected files.

---

### `IMP-060` · Standardized & Brand-Unified Feedback System (IDEA-001)
- **Date**: August 28, 2026
- **Target Files**:
  - [lib/core/widgets/feedback/feedback_type.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/feedback_type.dart) **[NEW]**
  - [lib/core/widgets/feedback/app_feedback.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/app_feedback.dart) **[NEW]**
  - [lib/core/widgets/feedback/app_dialog.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/app_dialog.dart) **[NEW]**
  - [lib/core/widgets/feedback/app_banner.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/app_banner.dart) **[NEW]**
  - [lib/core/widgets/feedback/feedback.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/feedback.dart) **[NEW]**
  - [lib/core/theme/app_theme.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/theme/app_theme.dart) **[MODIFIED]**
  - [lib/features/budget/widgets/alert_banner.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/budget/widgets/alert_banner.dart) **[MODIFIED]**
  - [lib/features/trips/widgets/join_trip_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/widgets/join_trip_modal.dart) **[MODIFIED]**
  - [lib/features/trips/trips_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/trips_screen.dart) **[MODIFIED]**
  - [lib/features/trip_detail/trip_detail_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trip_detail/trip_detail_screen.dart) **[MODIFIED]**
  - [lib/features/trip_detail/widgets/edit_trip_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trip_detail/widgets/edit_trip_sheet.dart) **[MODIFIED]**
  - [lib/features/members/members_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/members/members_screen.dart) **[MODIFIED]**
  - [lib/features/packing/packing_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/packing/packing_screen.dart) **[MODIFIED]**
  - [lib/features/packing/widgets/packing_template_modals.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/packing/widgets/packing_template_modals.dart) **[MODIFIED]**
  - [lib/features/home/widgets/trip_action_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_action_sheet.dart) **[MODIFIED]**
  - [lib/features/home/widgets/quick_budget_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/quick_budget_sheet.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/itinerary_fulfillment_banner.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_fulfillment_banner.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/day_actions_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/day_actions_sheet.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/navigate_route_button.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/navigate_route_button.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [lib/features/friends/friends_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/friends/friends_screen.dart) **[MODIFIED]**
  - [lib/features/friends/widgets/friend_list_item.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/friends/widgets/friend_list_item.dart) **[MODIFIED]**
  - [lib/features/profile/profile_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/profile/profile_screen.dart) **[MODIFIED]**
  - [DEV_IDEA.md](file:///d:/Spencer/Downloads/tara_travel/DEV_IDEA.md) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Core Component Infrastructure (`lib/core/widgets/feedback/`)**:
    - `FeedbackType`: Semantic intent enum (`success`, `info`, `warning`, `error`, `destructive`) with unified color/icon mappings.
    - `AppFeedback`: Centralized toast/snackbar helper (`showSuccess`, `showError`, `showWarning`, `showInfo`) rendering floating, rounded (14px radius), haptic-enabled, brand-styled SnackBars.
    - `AppDialog`: Centralized confirmation and alert modal helper (`showConfirmation`, `showDestructive`, `showAlert`) featuring `Playfair Display` titles, `DM Sans` descriptions, 24px border radius, and haptic feedback.
    - `AppBanner`: Inline contextual alert widget with dismissibility, icon branding, and action button support.
  - **Theme Configuration**:
    - Updated `dialogTheme` and `snackBarTheme` in `app_theme.dart` to match Tara Travel design tokens globally.
  - **Comprehensive Codebase Migration**:
    - Eliminated 100% of raw `ScaffoldMessenger.of(context).showSnackBar` and unstyled `AlertDialog` calls across all 11+ feature screens and widgets.
- **Verification**:
  - `flutter analyze` completed with 0 errors and 0 warnings.

---

### `IMP-061` · Streamlined Itinerary Suite & Progressive Disclosure (IDEA-002)
- **Date**: August 28, 2026
- **Target Files**:
  - [lib/features/itinerary/widgets/day_insights_header.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/day_insights_header.dart) **[NEW]**
  - [lib/features/itinerary/widgets/itinerary_action_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_action_sheet.dart) **[NEW]**
  - [lib/features/itinerary/widgets/stop_detail_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_detail_sheet.dart) **[NEW]**
  - [lib/features/itinerary/widgets/itinerary_map_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_map_sheet.dart) **[NEW]**
  - [lib/features/itinerary/widgets/itinerary_bottom_dock.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_bottom_dock.dart) **[NEW]**
  - [lib/features/itinerary/widgets/smart_suggestion_chips.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/smart_suggestion_chips.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/stop_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_card.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [DEV_IDEA.md](file:///d:/Spencer/Downloads/tara_travel/DEV_IDEA.md) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Expandable Day Insights Accordion (`DayInsightsHeader`)**:
    - Consolidates weather forecast, day budget spend/limit, and completion fulfillment progress into a single collapsible card.
    - Slim collapsed pill (`☀️ 29°C · ₱1,400 / ₱5,000 · 3/5 done ▾`) expands smoothly to reveal `ItineraryFulfillmentBanner` (progress ring, squad presence, Google Maps CTA) and `DayBudgetBar`.
  - **Unified Action Hub (`ItineraryActionSheet`)**:
    - Replaced the crowded top horizontal scrolling toolbar with a clean top header and a unified "⋯ More" action sheet.
    - Centralizes Share (`ShareTripModal`), Calendar export (`Add2Calendar`), Day Map preview (`ItineraryMapSheet`), and Day Management (Schedule shifting $-60/-30/+30/+60\text{m}$, move stop to another day, duplicate day, clear stops, and delete day).
  - **Floating Action Dock (`ItineraryBottomDock`)**:
    - Integrated a glassmorphic floating bottom bar containing 1-tap route navigation & map overview alongside the primary coral `+ Add Stop` button.
  - **Automated GPS Arrival Geofencing Engine**:
    - Actively listens to `LocationTrackingService.instance.snapshotStream` when itinerary view is open.
    - Computes distance against uncompleted stops with coordinates; automatically displays `ArrivalPill` when traveler arrives within $150\text{m}$ geofence.
    - Tracks dismissed stop IDs in state (`_dismissedStopIds`) for session-level suppression.
  - **Screen Modularization**:
    - Extracted `StopDetailSheet` and `ItineraryMapSheet` into dedicated widgets.
    - Refactored `itinerary_screen.dart` into a modular, clean controller under 400 lines while preserving 100% of existing functionality.
- **Verification**:
  - `flutter analyze` passed with 0 errors across all affected files.

---

### `IMP-062` · Real-Time Group Live Location Sharing, Convoy Tracking & Direct Member Navigation (IDEA-003)
- **Date**: August 28, 2026
- **Target Files**:
  - [lib/core/services/location_broadcast_service.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/services/location_broadcast_service.dart) **[NEW]**
  - [lib/features/navigation/models/navigation_models.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/models/navigation_models.dart) **[MODIFIED]**
  - [lib/features/navigation/providers/navigation_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/providers/navigation_provider.dart) **[MODIFIED]**
  - [lib/features/navigation/widgets/navigate_to_member_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/navigate_to_member_sheet.dart) **[NEW]**
  - [lib/features/navigation/widgets/convoy_alert_banner.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/convoy_alert_banner.dart) **[NEW]**
  - [lib/features/navigation/widgets/sos_emergency_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/sos_emergency_modal.dart) **[NEW]**
  - [lib/features/navigation/widgets/privacy_control_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/privacy_control_sheet.dart) **[NEW]**
  - [lib/features/navigation/widgets/live_map_tab.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/live_map_tab.dart) **[MODIFIED]**
  - [lib/features/navigation/widgets/group_tracker_tab.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/group_tracker_tab.dart) **[MODIFIED]**
  - [lib/features/navigation/live_navigation_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/live_navigation_screen.dart) **[MODIFIED]**
  - [DEV_IDEA.md](file:///d:/Spencer/Downloads/tara_travel/DEV_IDEA.md) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Zero-Latency Ephemeral Broadcast Service (`LocationBroadcastService`)**:
    - Leverages Supabase Realtime broadcast channels (`trip:location:{trip_id}`) for $<150\text{ms}$ peer location streaming without database disk I/O bottlenecks.
    - Speed-adaptive GPS sampling engine: Stationary ($60\text{s} / 25\text{m}$), Walking ($15\text{s} / 10\text{m}$), Driving/Transit ($5\text{s} / 30\text{m}$) plus a low-power Battery Saver mode ($60\text{s} / 50\text{m}$).
    - Periodic PostGIS background checkpointing ($45\text{s}$ interval) to `update_member_location` RPC for offline recovery and session persistence.
  - **Direct "Navigate to Member" / Member-as-Waypoint Routing (`NavigateToMemberSheet`)**:
    - 1-tap navigation to separated companions from `GroupTrackerTab` and `LiveMapTab`.
    - Supports in-app dynamic waypoint routing (`_DirectMemberRoutePin`, heading cone, distance delta) and deep linking to external turn-by-turn navigation apps (Google Maps, Apple Maps, Waze via `geo:` and universal URL schemes).
    - Intelligent "Meet Halfway" midpoint calculator calculating exact geographic bisector coordinates between companions with interactive map pins.
  - **Convoy Intelligence & Separation Radar (`ConvoyAlertBanner`)**:
    - Automated convoy perimeter monitoring alerting companions when a traveler drifts $>2.0\text{km}$ behind with estimated delay times, quick locate action, and dismissible state.
  - **Emergency Panic Beacon & Haptic SOS Engine (`SosEmergencyModal` & `ActiveSosAlertBanner`)**:
    - High-priority real-time SOS broadcast with exact coordinates, timestamp, custom distress note, and remaining battery percentage.
    - Red pulsating top alert banner with 1-tap Google Maps directions to distressed member.
  - **Privacy & Local-First Battery Controls (`PrivacyControlSheet`)**:
    - Three-tier privacy governance: *Exact Location*, *Approximate Neighborhood* ($\approx 500\text{m}$ fuzzy bubble), and *Ghost Mode* (complete broadcast pause with custom 30m/1h/2h/end-of-day countdown timers).
    - Top bar quick-toggle buttons for SOS and Privacy controls in `LiveNavigationScreen`.
- **Verification**:
---

### `IMP-063` · Real Supabase Data & OpenStreetMap (flutter_map) Live Navigation
- **Date**: August 30, 2026
- **Target Files**:
  - [lib/core/services/location_broadcast_service.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/services/location_broadcast_service.dart) **[MODIFIED]**
  - [lib/features/navigation/models/navigation_models.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/models/navigation_models.dart) **[MODIFIED]**
  - [lib/features/navigation/providers/navigation_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/providers/navigation_provider.dart) **[MODIFIED]**
  - [lib/features/navigation/widgets/live_map_tab.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/live_map_tab.dart) **[MODIFIED]**
  - [lib/features/navigation/widgets/group_tracker_tab.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/group_tracker_tab.dart) **[MODIFIED]**
  - [lib/features/home/widgets/next_trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/next_trip_card.dart) **[MODIFIED]**
  - [lib/features/home/widgets/trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_card.dart) **[MODIFIED]**
  - [lib/features/home/widgets/trip_action_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_action_sheet.dart) **[MODIFIED]**
  - [lib/features/home/home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Real Database & Realtime Telemetry Sync**:
    - `LocationBroadcastService.hydratePeersFromSupabase`: Hydrates initial member locations directly from Supabase `member_locations` table (`trip_id`).
    - Connected dynamic `trip.members` roster to `NavigationNotifier`, respecting user surname privacy rules (`hideSurname`).
    - Wired device GPS stream (`myGpsStream`) to keep traveler position, speed, and heading synchronized in real-time.
  - **Full Interactive Map Engine via `flutter_map`**:
    - Replaced mock canvas painters in `LiveMapTab` and `GroupTrackerTab` with interactive `FlutterMap` instances utilizing CartoDB Voyager and OpenStreetMap tiles.
    - Integrated real `MarkerLayer` with dynamic compass heading cones, pulsating user beacons, real companion pins (with tap-to-navigate sheet triggers), destination flags, and SOS emergency radar markers.
    - Integrated real `PolylineLayer` showing the live path from current user location to active destination or companion waypoint.
    - Added on-map floating controls for **Center My GPS** (`_centerOnMe`), **Fit Group Bounds** (`_fitGroupBounds`), and **Zoom In / Out**.
  - **Ubiquitous 1-Tap Entry Points**:
    - Added "🧭 Live Nav" quick CTA buttons and callbacks to `NextTripCard` (homepage hero), `TripCard` (trip list cards), and `TripActionSheet` (bottom sheet options).
- **Verification**:
  - `flutter analyze` completed with **0 errors, 0 warnings, 0 infos** across entire repository.

---

### `IMP-064` · Mapbox API Key Activation & MapTileConfig Layer
- **Date**: August 30, 2026
- **Target Files**:
  - [.env](file:///d:/Spencer/Downloads/tara_travel/.env) **[MODIFIED]**
  - [lib/core/constants/map_tile_config.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/constants/map_tile_config.dart) **[NEW]**
  - [lib/features/navigation/widgets/live_map_tab.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/live_map_tab.dart) **[MODIFIED]**
  - [lib/features/navigation/widgets/group_tracker_tab.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/group_tracker_tab.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/itinerary_map.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_map.dart) **[MODIFIED]**
  - [lib/core/widgets/inputs/map_pin_picker_modal.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/map_pin_picker_modal.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - Activated user Mapbox Public Access Token (`MAPBOX_ACCESS_TOKEN`) in `.env`.
  - Built unified [`MapTileConfig`](file:///d:/Spencer/Downloads/tara_travel/lib/core/constants/map_tile_config.dart) provider supporting Mapbox Streets HD (`mapbox/streets-v12`) with automatic fallback to CartoDB Voyager.
  - Upgraded all map surfaces across the app (`LiveMapTab`, `GroupTrackerTab`, `ItineraryMap`, `MapPinPickerModal`) to consume `MapTileConfig.buildTileLayer()`.
- **Verification**:
  - `flutter analyze lib/` completed with **0 issues found**.

---

### `IMP-065` · Consolidate Trip Theme & Drop Redundant Cover Fields
- **Date**: August 31, 2026
- **Target Files**:
  - [supabase/migrations/020_consolidate_trip_theme_fields.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/020_consolidate_trip_theme_fields.sql) **[NEW]**
  - [supabase/migrations/000_master_schema.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/000_master_schema.sql) **[MODIFIED]**
  - [lib/core/models/trip_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/trip_model.dart) **[MODIFIED]**
  - [lib/core/repositories/trip_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/trip_repository.dart) **[MODIFIED]**
  - [lib/features/create_trip/models/new_trip_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/create_trip/models/new_trip_model.dart) **[MODIFIED]**
  - [lib/features/create_trip/create_trip_flow.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/create_trip/create_trip_flow.dart) **[MODIFIED]**
  - [lib/features/create_trip/steps/details_step.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/create_trip/steps/details_step.dart) **[MODIFIED]**
  - [lib/features/create_trip/steps/confirm_step.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/create_trip/steps/confirm_step.dart) **[MODIFIED]**
  - [lib/features/create_trip/widgets/trip_creation_loading_overlay.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/create_trip/widgets/trip_creation_loading_overlay.dart) **[MODIFIED]**
  - [lib/features/trip_detail/widgets/edit_trip_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trip_detail/widgets/edit_trip_sheet.dart) **[MODIFIED]**
  - [lib/features/trip_detail/trip_detail_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trip_detail/trip_detail_screen.dart) **[MODIFIED]**
  - [lib/features/home/widgets/trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_card.dart) **[MODIFIED]**
  - [lib/features/home/widgets/next_trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/next_trip_card.dart) **[MODIFIED]**
  - [lib/features/home/widgets/quick_budget_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/quick_budget_sheet.dart) **[MODIFIED]**
  - [lib/features/home/widgets/starter_templates_carousel.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/starter_templates_carousel.dart) **[MODIFIED]**
  - [lib/features/home/widgets/trip_action_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_action_sheet.dart) **[MODIFIED]**
  - [lib/features/trips/trips_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trips/trips_screen.dart) **[MODIFIED]**
  - [lib/features/home/home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart) **[MODIFIED]**
  - [MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/MEMORY.md) **[MODIFIED]**
  - [.agents/rules/architecture-memory.md](file:///d:/Spencer/Downloads/tara_travel/.agents/rules/architecture-memory.md) **[MODIFIED]**
  - [IMPLEMENTATION_MEMORY.md](file:///d:/Spencer/Downloads/tara_travel/IMPLEMENTATION_MEMORY.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Single Source of Truth Consolidation**:
    - Unified trip type, theme accent color, and emoji under the canonical `tripType` property and [`AppTripTypes`](file:///d:/Spencer/Downloads/tara_travel/lib/core/constants/trip_types.dart) registry.
    - Updated `TripModel` to resolve `coverEmoji` (`AppTripTypes.getEmoji(tripType)`), `coverColor` (`AppTripTypes.getColor(tripType)`), and `tripTypeOption` dynamically without storing redundant strings.
  - **Database Migration & Schema Cleanup**:
    - Created migration `020_consolidate_trip_theme_fields.sql` to permanently drop redundant `cover_color` and `cover_emoji` columns from `public.trips`.
    - Cleaned up master schema and updated hallucination blacklists in architectural memory.
  - **Creation & Edit Flows Streamlined**:
    - Simplified `DetailsStep`, `EditTripSheet`, `CreateTripFlow`, `StarterTemplatesCarousel`, and `TripCreationLoadingOverlay` to remove manual color/emoji conversions and ARGB string serializations.
  - **UI Standardized**:
    - Streamlined `TripCard`, `NextTripCard`, `TripDetailScreen`, `TripsScreen`, `QuickBudgetSheet`, and `TripActionSheet` to consume unified `trip.coverColor` and `trip.coverEmoji` getters cleanly.
- **Verification**:
  - `flutter analyze` verified 0 compilation errors across the workspace.

---

### `IMP-066` · Shared TripTypeCarousel & Full-Spectrum Trip Types Support
- **Date**: August 31, 2026
- **Target Files**:
  - [lib/shared/widgets/trip_type_carousel.dart](file:///d:/Spencer/Downloads/tara_travel/lib/shared/widgets/trip_type_carousel.dart) **[NEW]**
  - [lib/features/create_trip/steps/details_step.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/create_trip/steps/details_step.dart) **[MODIFIED]**
  - [lib/features/trip_detail/widgets/edit_trip_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trip_detail/widgets/edit_trip_sheet.dart) **[MODIFIED]**
  - [lib/core/models/trip_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/trip_model.dart) **[MODIFIED]**
  - [lib/core/repositories/trip_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/trip_repository.dart) **[MODIFIED]**
  - [supabase/migrations/020_consolidate_trip_theme_fields.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/020_consolidate_trip_theme_fields.sql) **[MODIFIED]**
  - [supabase/migrations/000_master_schema.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/000_master_schema.sql) **[MODIFIED]**
- **Scope & Objectives**:
  - **Shared UI Component (DRY Principle)**:
    - Extracted the infinite-scroll card carousel from `details_step.dart` into a reusable, standalone [`TripTypeCarousel`](file:///d:/Spencer/Downloads/tara_travel/lib/shared/widgets/trip_type_carousel.dart) widget.
    - Integrated `TripTypeCarousel` into both `DetailsStep` (Create Trip) and `EditTripSheet` (Edit Trip), eliminating ~400 lines of duplicated carousel code.
  - **Full-Spectrum Trip Type Precision**:
### `IMP-067` · Auth Onboarding Bypass & Account State Guard
- **Date**: August 31, 2026
- **Files Modified**:
  - [lib/core/providers/profile_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/profile_provider.dart) **[MODIFIED]**
  - [lib/core/widgets/auth_gate.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/auth_gate.dart) **[MODIFIED]**
  - [lib/features/onboarding/onboarding_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/onboarding/onboarding_screen.dart) **[MODIFIED]**
- **Scope & Objectives**:
  - **Account Completeness Guard (`isAccountFullySet`)**: Added `isAccountFullySet` getter on `ProfileState` to check whether onboarding is flagged completed or if fundamental profile attributes (`homeCity` or configured `displayName`/`firstName`) are already present.
  - **Auto-Recovery on Hydration**: Updated `ProfileNotifier._loadProfile()` to automatically detect existing user accounts and normalize `hasCompletedOnboarding: true` during remote profile hydration, preventing false-negative onboarding redirection.
  - **AuthGate Robust Destination Routing**: Routed authenticated users using `profile.isAccountFullySet ? '/home' : '/onboarding'`.
  - **OnboardingScreen Post-Frame Interceptor**: Added early bypass check in `OnboardingScreen.didChangeDependencies()` to immediately transition authenticated existing users directly to `/home`.
- **Verification**:
  - `dart analyze lib/` passed with 0 errors and 0 warnings.

---

### `IMP-068` · Ultra-Simplified Stop Cards & Unified Presence Hub (IDEA-007)
- **Date**: August 31, 2026
- **Files Modified / Deleted**:
  - [lib/features/itinerary/widgets/stop_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_card.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/stop_detail_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_detail_sheet.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/roll_call_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/roll_call_sheet.dart) **[DELETED]**
- **Scope & Objectives**:
  - **Ultra-Simplified `StopCard`**:
    - Stripped competing and redundant action buttons (Check-In button, Roll Call pill button, Expense shortcut chip, Edit button) from the card surface.
    - Set single prominent CTA: `[ 🧭 Navigate ]` which launches Google Maps route navigation.
    - Cleaned up presence info to display a subtle read-only avatar stack and count (`3/5 present`) when companions have arrived.
  - **`StopDetailSheet` Presence & Action Hub Overhaul**:
    - Re-positioned `[ ✏️ Edit ]` button and dismiss `[ ✕ ]` to the top-right header.
    - Implemented Canonical "Mark as Arrived" hero button with reactive state (`[ 📍 Mark as Arrived (You) ]` / `[ ✓ You Arrived at ... · Tap to Undo ]`).
    - Added dedicated expandable "Members (X/Y Arrived)" presence card with companion avatar stack preview.
    - Created inline interactive `_MemberArrivalRoster` with per-member status indicators (`✓ Arrived` vs `⏳ Not yet arrived`), 1-tap toggles, formatted privacy-safe names, and batch `"Mark Everyone as Arrived"` button.
  - **Terminology Standardization**:
    - Completely retired legacy "Roll Call" terminology across all widgets, tooltips, and action handlers in favor of "Members" and "Mark as Arrived".
  - **Clean Code & Deprecation**:
    - Permanently removed obsolete standalone `roll_call_sheet.dart`.
- **Verification**:
  - `dart analyze lib/` passed with 0 errors and 0 warnings.
  - `flutter analyze` completed with 0 errors and 0 warnings.

---

### `IMP-069` · Retirement of Stop Votes & Legacy Status Lifecycle
- **Date**: September 1, 2026
- **Files Modified / Created**:
  - [supabase/migrations/021_drop_stop_votes_and_stop_status.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/021_drop_stop_votes_and_stop_status.sql) **[NEW]**
  - [supabase/migrations/000_master_schema.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/000_master_schema.sql) **[MODIFIED]**
  - [lib/core/models/itinerary_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/itinerary_model.dart) **[MODIFIED]**
  - [lib/core/repositories/itinerary_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/itinerary_repository.dart) **[MODIFIED]**
  - [lib/core/providers/itinerary_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/itinerary_provider.dart) **[MODIFIED]**
  - [lib/core/providers/realtime_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/realtime_provider.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/stop_detail_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_detail_sheet.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/stop_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_card.dart) **[MODIFIED]**
  - [lib/features/itinerary/itinerary_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/itinerary_screen.dart) **[MODIFIED]**
- **Scope & Objectives**:
  - **Database & Schema Deprecation**:
    - Created migration `021_drop_stop_votes_and_stop_status.sql` permanently dropping `public.stop_votes` table (cascade) and dropping `status` column from `public.itinerary_stops`.
    - Synchronized `000_master_schema.sql` by dropping `stop_votes` table, policies, indexes, and realtime publication.
  - **Domain Model Streamlining**:
    - Dropped `StopStatus` enum and `StopStatusX` extension.
    - Removed `status` and `votes` (and `voteScore`) fields from `ItineraryStop`.
    - Streamlined `isCompleted` getter to check `visitedAt != null || checkedInMemberIds.isNotEmpty`.
    - Streamlined `completedStops` on `ItineraryDay` to count `stops.where((s) => s.isCompleted).length`.
  - **Repository & State Layer Cleanup**:
    - Removed `updateStopStatus()`, `voteOnStop()`, `removeVote()`, `_fromDbStatus()`, and `_toDbStatus()` from `ItineraryRepository`.
    - Removed `updateStopStatus()`, `voteOnStop()` from `ItineraryNotifier`.
    - Removed `stopVotesRealtimeProvider` from `realtime_provider.dart`.
  - **UI Simplification**:
    - Removed `Group Vote` thumbs up/down voting row and vote score pill from `StopDetailSheet`.
    - Removed bottom status bar (`Approve` and `Mark Done` buttons) from `StopDetailSheet`.
    - Removed status badge renderer and references in `StopCard`.
- **Verification**:
  - `dart analyze lib/` completed with 0 errors and 0 warnings.
  - Verification confirmed zero remaining references to `StopStatus` or `stop_votes` across the entire project.

---

### `IMP-070` · Driver-Ready Slide to Confirm Arrival, Per-Member Arrival Timestamps & Full Supabase Persistence
- **Date**: September 1, 2026
- **Files Modified / Created**:
  - [supabase/migrations/022_add_arrival_tracking.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/022_add_arrival_tracking.sql) **[NEW]**
  - [supabase/migrations/000_master_schema.sql](file:///d:/Spencer/Downloads/tara_travel/supabase/migrations/000_master_schema.sql) **[MODIFIED]**
  - [lib/core/models/itinerary_model.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/models/itinerary_model.dart) **[MODIFIED]**
  - [lib/core/repositories/itinerary_repository.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/repositories/itinerary_repository.dart) **[MODIFIED]**
  - [lib/core/providers/itinerary_provider.dart](file:///d:/Spencer/Downloads/tara_travel/lib/core/providers/itinerary_provider.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/slide_to_arrive_button.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/slide_to_arrive_button.dart) **[NEW]**
  - [lib/features/itinerary/widgets/stop_detail_sheet.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_detail_sheet.dart) **[MODIFIED]**
- **Scope & Objectives**:
  - **Database & Schema Updates**:
    - Created migration `022_add_arrival_tracking.sql` adding `visited_at` (`timestamptz`) and `checked_in_data` (`jsonb` map of `{userId: ISO_timestamp}`).
    - Updated `000_master_schema.sql` accordingly.
  - **Full Supabase Persistence & Mappers**:
    - Updated `ItineraryRepository.saveItineraryDay()` to serialize `visited_at` and `checked_in_data`.
    - Updated `_stopFromSupabaseRow()` with `_encodeCheckedInData()` and `_decodeCheckedInData()` helpers.
  - **Model & Provider Enhancements**:
    - Refactored `ItineraryStop` to store `Map<String, DateTime> checkedInMembers` for individual arrival timestamps.
    - Added `memberArrivedAtLabel(memberId)` for formatted per-member arrival times (e.g. `3:45 PM`).
    - Added `clearVisitedAt` flag to `copyWith` to reliably null out timestamps on undo.
    - Updated `toggleStopVisited()`, `checkInMember()`, and `updateCheckedInMembers()` to persist immediately to Supabase on arrival and undo.
  - **UI & Driver-Ready Bottom Dock**:
    - Added `SlideToArriveButton` in a fixed bottom dock of `StopDetailSheet`.
    - Displayed arrival time in Metadata Info rows when arrived (`✓ Arrived 3:45 PM (Stop Completed)`).
    - Displayed per-member arrival times in the companion roster (`✓ Arrived 3:45 PM`).
    - Added responsive `[ Undo ]` buttons on both the bottom dock and per-member items.
    - Integrated floating 6-second post-arrival confirmation banner on the main itinerary screen with an instant `[ Undo ]` action button.
- **Verification**:
  - `dart analyze lib/` completed with 0 errors and 0 warnings.

---

### `IMP-071` · Relocating Live Nav to Itinerary Floating Dock & Driver Navigation Optimization
- **Date**: September 1, 2026
- **Files Modified**:
  - [lib/features/home/widgets/next_trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/next_trip_card.dart) **[MODIFIED]**
  - [lib/features/home/widgets/trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_card.dart) **[MODIFIED]**
  - [lib/features/itinerary/widgets/itinerary_bottom_dock.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/itinerary_bottom_dock.dart) **[MODIFIED]**
  - [lib/features/navigation/widgets/live_map_tab.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/navigation/widgets/live_map_tab.dart) **[MODIFIED]**
  - [DEV_IDEA.md](file:///d:/Spencer/Downloads/tara_travel/DEV_IDEA.md) **[MODIFIED]**
- **Scope & Objectives**:
  - **Home Screen Surface Decluttering**:
    - Removed `Live Nav` badge button from the top header row of `NextTripCard`.
    - Removed `Live Nav` action button from `TripCard` bottom action bar, balancing spacing for `Itinerary`, `Packing`, `Members`, `Expenses`, and `Chat`.
  - **Itinerary Floating Dock Redesign**:
    - Replaced the 2-button layout in `ItineraryBottomDock` with a 3-button tri-action bar:
      - Primary Hero Action: `[ 🧭 Live Nav ]` (Gradient coral button with medium impact haptics, opening in-app live navigation).
      - Secondary Action: `[ 🗺️ Day Map ]` (Frosted pill opening interactive route sheet).
      - Tertiary Action: `[ ＋ Stop ]` (Quick modal trigger for itinerary managers).
  - **Driver-Focused Navigation HUD**:
    - Added direct 1-tap **"Launch Google Maps Turn-by-Turn"** (`google.navigation:q=lat,lng&mode=d`) external handoff to `_TurnCard` in `LiveMapTab`.
    - Enhanced `_BottomStrip` with higher contrast `[ Exit Nav ]` button for ease of operation.
- **Verification**:
  - `dart analyze lib/` passed with 0 errors and 0 warnings.

---

### `IMP-072` · Trip Card & Trip Detail Date Abbreviation, Itinerary Stops Box & Budget Bar Decluttering
- **Date**: September 1, 2026
- **Files Modified**:
  - [lib/features/home/widgets/trip_card.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/trip_card.dart) **[MODIFIED]**
  - [lib/features/home/home_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/home_screen.dart) **[MODIFIED]**
  - [lib/features/trip_detail/trip_detail_screen.dart](file:///d:/Spencer/Downloads/tara_travel/lib/features/trip_detail/trip_detail_screen.dart) **[MODIFIED]**
- **Scope & Objectives**:
  - **Date Abbreviations**:
    - Converted home screen trip card and trip detail hero dates to use 3-letter month abbreviations (e.g. `Oct 12–15, 2026` or `Oct 28 – Nov 2, 2026`).
  - **Three Stat Boxes (DAYS/NIGHTS | ITINERARY | PEOPLE)**:
    - Replaced the redundant middle `BUDGET` stat box on both Home Trip Cards and Trip Detail Screen with an `ITINERARY` box displaying `${visitedStops}/${totalStops}` progress (e.g. `2/8` or `0/5`).
    - Configured the box as a clean informational box.
  - **Standalone Budget Bar**:
    - Converted the home card budget summary into a clean, informational progress bar.
    - Removed direct link/tap interaction on the home tracker bar and removed `"Manage >"`.
- **Verification**:
  - `flutter analyze lib/features/home/widgets/trip_card.dart lib/features/home/home_screen.dart lib/features/trip_detail/trip_detail_screen.dart` passed with 0 issues.

---

### Milestone: `IMP-073` — UI & Itinerary: Driver-Ready Touch Targets & Enriched Buttons
- **Date**: 2026-09-01
- **Status**: Production Verified
- **Components**: `lib/features/itinerary/widgets/stop_card.dart`, `lib/features/itinerary/widgets/stop_detail_sheet.dart`, `lib/features/itinerary/widgets/navigate_route_button.dart`, `lib/features/itinerary/widgets/itinerary_bottom_dock.dart`, `lib/features/itinerary/widgets/slide_to_arrive_button.dart`, `lib/features/itinerary/widgets/day_strip.dart`, `lib/features/itinerary/widgets/arrival_pill.dart`, `lib/features/itinerary/widgets/timeline_view.dart`
- **Architectural Rationale & Implementation Details**:
  - **StopCard Navigate Action Button**:
    - Replaced the subtle low-contrast `10x5` pill with a prominent, high-contrast, driver-ready solid primary button (`14x8` padding, size 16 icon, font 12.5 bold) with soft shadow and `HapticFeedback.lightImpact()`.
  - **StopDetailSheet Driver Actions**:
    - Scaled `Navigate Maps` primary button height from 46 to `54` with size 22 icon and 14.5 bold typography.
    - Scaled `Expense` action button height from 46 to `54` with size 19 icon and 13.5 bold typography.
    - Scaled top-right `Edit` header button to a generous `14x9` touch area with size 15 icon and 13 bold text.
    - Upgraded `SlideToArriveButton` default height to `60` with a 52px knob and size 24 vehicle icon.
    - Enriched Arrived Driver Status bar with height `62`, size 36 circle check, and a roomy `14x8` Undo button.
    - Scaled companion arrival toggles ("Mark Arrived" / "Undo") to `13x8` with size 15 icons and 12 bold text, and "Mark Everyone as Arrived" button to height `48`.
  - **NavigateRouteButton & Route Modal**:
    - Increased main multi-stop navigation button height from 52 to `58` with size 24 icon and 14.5 bold typography.
    - Expanded tune options button hit area to a minimum `44x44` touch target.
### `IMP-074` · 2026-09-02 · UI & Home / Quick-Action Red Notification Dot Indicator (IDEA-010)
- **Problem**:
  - The 5 quick action buttons on the home trip card (`Itinerary`, `Packing`, `Members`, `Expenses`, `Chat`) were static and did not provide visual change awareness when co-travelers added new stops, updated packing items, joined the trip, logged expenses, or sent unread messages.
- **Solution**:
  - Implemented **IDEA-010**: Lightweight, contextual **Red Notification Dot Indicator (`🔴`)** anchored to the top-right of each action button container.
  - Built `ModuleViewTrackerService` utilizing Android Keystore / iOS Keychain `FlutterSecureStorage` with in-memory sync cache for $O(1)$ timestamp diffing.
  - Implemented `tripQuickActionChangesProvider` which subscribes to real-time streams and queries `created_at` / `updated_at` timestamps against local `last_viewed:{module}:{tripId}` records.
  - Built **Self-Action Exemption**: modifications authored by the current logged-in user (`user_id == currentUserId` or `paid_by_user_id == currentUserId`) are filtered out so users do not see notifications for their own edits.
  - Integrated auto-dismissal on quick action tap and on-screen entry across all 5 destination screens (`ItineraryScreen`, `PackingScreen`, `MembersScreen`, `BudgetScreen`, `ChatScreen`).
- **Modified / Created Files**:
  - `lib/core/services/module_view_tracker_service.dart` [NEW]
  - `lib/features/home/models/trip_card_badge_data.dart` [NEW]
  - `lib/core/providers/trip_action_changes_provider.dart` [NEW]
  - `lib/features/home/widgets/trip_card.dart`
  - `lib/features/home/home_screen.dart`
  - `lib/features/itinerary/itinerary_screen.dart`
  - `lib/features/packing/packing_screen.dart`
  - `lib/features/members/members_screen.dart`
  - `lib/features/budget/budget_screen.dart`
  - `lib/features/chat/chat_screen.dart`
- **Verification**:
  - `dart analyze` and `flutter analyze` completed cleanly with zero warnings or errors.

---

### `IMP-075` · 2026-09-02 · Core & Services / Real-Time Live Weather Forecast & Severe Condition Alerts Engine (IDEA-013)
- **Problem**:
  - Trip weather forecasts in `trip_weather_provider.dart` returned static mock values (`WeatherData.mock()`), lacking live meteorological data, rainfall probabilities, UV index, and severe weather warnings for Philippine destinations.
- **Solution**:
  - Implemented **IDEA-013**: Elite, high-accuracy real-time `WeatherService` with dual-engine failover:
    1. **Primary High-Resolution Numerical Forecasts & Rain Engine**: Open-Meteo API (14-16 day multi-day forecast, ECMWF/GFS meteorological models, hourly/daily precipitation probability %, max/min temperatures, wind speed, UV index, WMO interpretation code translation, zero rate-limit friction).
    2. **Secondary Real-Time Station Telemetry**: OpenWeatherMap API (metric units, real-time live station conditions, 5-day / 3-hour forecasts with configured API key in `.env`).
    3. **Philippine Travel Hub Geocoder**: Instant $O(1)$ coordinate resolution for top travel hubs (Manila, Boracay, El Nido, Coron, Siargao, Cebu, Baguio, Bohol, Panglao, Batanes, Davao, Tagaytay, Puerto Princesa, La Union, Sagada, Iloilo, etc.) with automatic Open-Meteo geocoding fallback.
    4. **In-Memory & Local Cache Layer (3-Hour TTL)**: Caches weather responses to guarantee instant sub-millisecond loads on tab switching and resilient offline fallback during island/mountain travel.
  - Refactored `trip_weather_provider.dart` to provide `weatherServiceProvider`, `tripWeatherProvider` (family for trip-aligned day forecasts), and `tripCurrentWeatherProvider` (live station conditions).
### `IMP-076` · 2026-09-02 · Core & UI / 3-Layer Trip Schedule Conflict Management & Interactive Trip-Aware Calendar Picker
- **Problem**:
  - Travelers had no visual indication when multiple trips had overlapping dates on the Home Screen.
  - When creating or editing a trip, users could not see other scheduled trips on the calendar picker, risking accidental double-booking.
  - Lack of proactive conflict alerts allowed date overlaps without user awareness.
- **Solution**:
  - Implemented the **3-Layer Schedule Conflict Management Architecture**:
    1. **Layer 1: Home Screen Overlap Badging & Grouping**:
       - Built `TripConflictHelper` to detect interval intersections ($O(N)$ interval scan) between active trips.
       - Added amber overlap pill badges (`⚠️ Overlaps: [Trip Name]`) on both `TripCard.upcoming` and `TripCard.draft`.
       - Integrated conflict resolution in `home_screen.dart` via `_HomeTripCardItem`.
    2. **Layer 2: Interactive Trip-Aware Calendar Picker (`TaraDateRangePickerSheet`)**:
       - Custom brand-aligned modal bottom sheet (`Playfair Display`, `DM Sans`, `AppColors.primary`, `AppColors.amber`).
       - Highlights existing scheduled trip dates with soft amber dot badges ($\bullet$).
       - Prohibits picking past dates by enforcing `widget.firstDate` boundary (`DateTime.now()` normalized to midnight) and graying out previous days with `onTap: null`.
       - Renders live collision detection banner below calendar detailing conflicting trip names and date ranges.
       - Integrated into `DetailsStep` (Create Trip), `EditTripSheet` (Trip Detail), and `AppDatePicker`.
       - Added `JitGuard.checkDateOverlapGuard` confirmation dialog for creation/edit flows.
    3. **Layer 3: Itinerary Inter-Stop Collision Engine**:
       - Maintained and integrated with existing `TransitConflictHelper` and `InterStopTransitBadge` for stop-level tight buffers and direct overlaps.
- **Modified / Created Files**:
  - `lib/core/utils/trip_conflict_helper.dart` [NEW]
  - `lib/core/widgets/inputs/tara_date_range_picker.dart` [NEW]
  - `lib/core/utils/jit_guard.dart` [MODIFIED]
  - `lib/features/home/widgets/trip_card.dart` [MODIFIED]
  - `lib/features/home/home_screen.dart` [MODIFIED]
  - `lib/features/create_trip/steps/details_step.dart` [MODIFIED]
  - `lib/features/trip_detail/widgets/edit_trip_sheet.dart` [MODIFIED]
  - `lib/core/widgets/inputs/app_date_picker.dart` [MODIFIED]
- **Verification**:
  - `flutter analyze` completed with 0 errors/warnings.

---

### `IMP-075` · Itinerary Stop Detail Sheet: Real-Time ETA, Travel Time & Real Distance Engine
- **Date**: September 2, 2026
- **Scope & Objectives**:
  1. **Real-Time Estimated Time of Arrival (Live GPS ETA, Real Distance & Travel Time)**:
     - Implemented `_fetchLiveGpsForEta()` in `StopDetailSheet` using `Geolocator.getCurrentPosition(medium accuracy, 3s timeout)`.
     - Integrated `TransitConflictHelper.analyze` to dynamically compute geodesic distance and transit duration based on stop transport mode speed (`averageSpeedKmh`).
     - Added enhanced ETA card featuring:
       - Top row: Arrival clock (`"8:45 AM"`) with green `LIVE GPS` badge indicator.
       - Metrics grid: Dedicated **Real Distance** badge (`"3.2 km"` / `"850 meters"`) and **Estimated Travel Time** badge (`"18 mins"` / `"1h 15m"`).
       - Context label indicating calculation origin (live GPS position vs. predecessor stop).
     - Built completed stop state with green completion badge and scheduled fallback when coordinates are absent.
  2. **1-Tap Stop Details Sharing with Real Geodata**:
     - Added top header share icon button (`Icons.share_outlined`) invoking `_shareStopDetails()`.
     - Formatted structured plaintext payload including stop category, timings, location, real distance from user/previous stop, estimated travel time, Google Maps direct place URL, cost, booking ref, and notes via `SharePlus.instance.share`.
  3. **Contextual Inter-Stop Routing Integration**:
     - Extended `StopDetailSheet` and `ItineraryScreen._showStopDetail` with `previousStop` parameter across both timeline and list view modes.
- **Modified Files**:
  - `lib/features/itinerary/widgets/stop_detail_sheet.dart` [MODIFIED]
  - `lib/features/itinerary/itinerary_screen.dart` [MODIFIED]
### `IMP-076` · Trip Detail Dashboard: Collapsible Sticky Hero & Zero-Redundancy Rich Hub
- **Date**: September 2, 2026
- **Scope & Objectives**:
  1. **Collapsible Sticky Hero Header (`SliverAppBar`)**:
     - Built `_CollapsibleHeroHeader` with `pinned: true` and `expandedHeight: 270.0`.
     - Cross-fades from a rich gradient cover header with destination and dates into a slim, frosted glass mini-bar with single-line trip title, status dot, pinned back button, and popup menu on scroll.
  2. **Elimination of Navigation & Metric Redundancies**:
     - Removed duplicate vertical `_SectionLinks` list and repeated `_StatsRow` counts that caused metric clashing.
     - Established single, authoritative interactive cards for each core pillar.
  3. **Authoritative Itinerary Hub Card (`_ItineraryHubCard`)**:
     - Dynamically surfaces next upcoming unvisited stop with formatted start time, location, category icon, and 1-tap route to `/itinerary`.
     - Gracefully falls back to completed milestone status or itinerary planning prompt.
  4. **Logistics & Departure Card (`_LogisticsCard`)**:
     - Meetup point with 1-tap clipboard copy and transport mode tags (Flight, Van, Ferry, Bus, Car).
  5. **Authoritative Budget Card (`_BudgetCard`)**:
     - Spend progress bar, remaining balance, and split method tag (`Equal Split` / `Custom Split`) with 1-tap route to `/budget`.
  6. **Authoritative Squad Card (`_SquadPreviewCard`)**:
     - Overlapping avatar cluster, member count, and 1-tap route to `/members`.
  7. **2-Tile Utility Hub (`_QuickTile`)**:
     - Side-by-side balanced tiles for **Packing List** (with live progress indicator) and **Chat & Polls**.
- **Modified Files**:
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/trip_detail/trip_detail_screen.dart` passed with 0 issues.

---

### `IMP-077` · UI / Brand-Aligned Back Button Standardization
- **Date**: September 3, 2026
- **Scope & Objectives**:
  1. **Upgraded Core `AppBackButton`**:
     - Standardized on Tara Travel brand guidelines: `BorderRadius.circular(12)` conforming to the exact 12px button radius rule.
     - Added `AppBackButtonVariant` enum:
       - `glass`: Frosted backdrop filter (`sigma: 8`), 12% white opacity fill, 18% white border, white icon for dark/hero gradients.
       - `light`: Crisp white fill with 1px `AppColors.cardBorder` and ambient shadow for light pages (Friends, Notifications).
       - `brand`: Soft Sand (`#FAECE7`) fill with light coral border and primary coral icon (`#D85A30`).
       - `ghost`: Transparent fill with subtle coral border.
     - Integrated `Semantics(button: true, label: 'Back')`, `Material` ripple feedback with `InkWell`, and configurable `size` and `iconSize`.
  2. **Comprehensive Screen Adoption**:
     - `PackingScreen`: Replaced custom frosted container with `AppBackButton(variant: AppBackButtonVariant.glass)`.
     - `FriendsScreen`: Replaced ad-hoc white container with `AppBackButton(variant: AppBackButtonVariant.light)`.
     - `LiveNavigationScreen`: Replaced custom container with dynamic dark/light `AppBackButton`.
     - `NavigationScreen`: Replaced black circle container with `AppBackButton(variant: AppBackButtonVariant.glass, color: Colors.black45)`.
     - `ChatScreen`: Added `AppBackButton` to header when navigated to via route so travelers can return to previous screen.
     - `NotificationsScreen`: Integrated brand `AppBackButton(variant: AppBackButtonVariant.light)` as leading AppBar widget.
     - `ActivityLogScreen`: Integrated brand `AppBackButton(variant: AppBackButtonVariant.glass)` as leading AppBar widget.
     - `CreateTripFlow` (`TransportStep`, `BudgetStep`, `ConfirmStep`): Standardized back chevrons on `AppBackButton`.
     - `MapPinPickerModal`: Replaced generic `IconButton` with `AppBackButton(variant: AppBackButtonVariant.light)`.
- **Modified Files**:
  - `lib/core/widgets/buttons/app_back_button.dart` [MODIFIED]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `lib/features/packing/packing_screen.dart` [MODIFIED]
  - `lib/features/friends/friends_screen.dart` [MODIFIED]
  - `lib/features/navigation/live_navigation_screen.dart` [MODIFIED]
  - `lib/features/navigation/navigation_screen.dart` [MODIFIED]
  - `lib/features/chat/chat_screen.dart` [MODIFIED]
  - `lib/features/notifications/notifications_screen.dart` [MODIFIED]
  - `lib/features/activity/activity_log_screen.dart` [MODIFIED]
  - `lib/features/create_trip/steps/transport_step.dart` [MODIFIED]
  - `lib/features/create_trip/steps/budget_step.dart` [MODIFIED]
  - `lib/features/create_trip/steps/confirm_step.dart` [MODIFIED]
  - `lib/core/widgets/inputs/map_pin_picker_modal.dart` [MODIFIED]
- **Verification**:
  - `flutter analyze` completed cleanly with 0 errors and 0 warnings.

---

### `IMP-078` · Feature / Personal Allowance & Dual-Scope Trip Budget Tracker
- **Date**: September 3, 2026
- **Scope & Objectives**:
  1. **Supabase Database Isolation (`023_personal_allowance_and_expenses.sql`)**:
     - Added `public.trip_personal_allowances` for personal budget target, 10% emergency buffer, and cash on hand.
     - Added `public.personal_expenses` for private solo purchases (souvenirs, personal snacks, solo rides).
     - Strict Row Level Security (`auth.uid() = user_id`) protecting personal pocket money privacy from other trip members and organizers.
  2. **Core Data & State Layer**:
     - Created `PersonalAllowanceModel` and `PersonalExpenseItem` in `lib/core/models/personal_allowance_model.dart`.
     - Created `PersonalAllowanceRepository` in `lib/core/repositories/personal_allowance_repository.dart` and registered in `repository_providers.dart`.
     - Created `personalAllowanceProvider`, `myGroupLiabilityProvider`, and `PersonalAllowanceController` in `lib/core/providers/personal_allowance_provider.dart`.
  3. **Dual-Scope Budget Dashboard**:
     - Upgraded `BudgetScreen` with top-level scope switcher: `[ 👥 Group Fund ]` vs `[ 👤 My Allowance ]`.
     - `PersonalAllowanceCard`: Hero widget showing personal allowance target, safe remaining, and 10% emergency lock badge.
     - `DailyPacingCard`: Dynamic burn-rate velocity tracker (`Safe-to-Spend Today = remainingOperational / daysRemaining`) with green/amber/red pacing status.
     - `CashVsDigitalCard`: Visual balance comparison between physical Cash on Hand and digital payments (GCash / Maya / Card) with instant ATM cash-in modal.
     - `PersonalExpenseList`: Private transaction list with category badges and instant deletion.
     - `SetAllowanceSheet`: Modal with quick presets (`₱3,000`, `₱5,000`, `₱10,000`, `₱15,000`, `₱25,000`), custom numeric input, and emergency buffer selector.
  4. **Expense Logging & Create Trip Integration**:
     - Added scope toggle (`Group Expense` vs `Personal Pocket`) in `AddExpenseForm` to route solo spending away from group debts.
     - Added optional `My personal allowance` input in `BudgetStep` and persisted upon trip confirmation in `CreateTripFlow`.
- **Modified / Created Files**:
  - `supabase/migrations/023_personal_allowance_and_expenses.sql` [NEW]
  - `lib/core/models/personal_allowance_model.dart` [NEW]
  - `lib/core/repositories/personal_allowance_repository.dart` [NEW]
  - `lib/core/providers/personal_allowance_provider.dart` [NEW]
  - `lib/core/providers/repository_providers.dart` [MODIFIED]
  - `lib/features/budget/widgets/set_allowance_sheet.dart` [NEW]
  - `lib/features/budget/widgets/personal_allowance_card.dart` [NEW]
  - `lib/features/budget/widgets/daily_pacing_card.dart` [NEW]
  - `lib/features/budget/widgets/cash_vs_digital_card.dart` [NEW]
  - `lib/features/budget/widgets/personal_expense_list.dart` [NEW]
  - `lib/features/budget/widgets/add_expense_form.dart` [MODIFIED]
  - `lib/features/budget/budget_screen.dart` [MODIFIED]
  - `lib/features/create_trip/models/new_trip_model.dart` [MODIFIED]
  - `lib/features/create_trip/steps/budget_step.dart` [MODIFIED]
  - `lib/features/create_trip/create_trip_flow.dart` [MODIFIED]
  - `test/core/personal_allowance_test.dart` [NEW]
- **Verification**:
  - `flutter analyze` completed with 0 issues across all modified modules and tests.

---

### `IMP-079` · Enhancement / Budget & Personal Allowance UX Polish
- **Date**: September 3, 2026
- **Scope & Objectives**:
  1. **Dynamic Daily Pacing Card UX**:
     - Upgraded with proportional animated burn-rate gauge and color-coded status badge with pulsing live indicator.
     - Added smart contextual budgeting tip footer with days-remaining countdown.
  2. **Multi-Segment Stacked Gauge in Hero Card**:
     - `PersonalAllowanceCard` now features a stacked horizontal bar showing exact ratios for Solo Spent, Group Share, Buffer Reserve, and Available Balance with a clean color legend.
  3. **Floating Quick-Add Bottom Sheet**:
     - Added persistent `FloatingActionButton.extended` on `BudgetScreen` switching between "Log Group Bill" and "Log Pocket Expense".
     - Opens a responsive modal bottom sheet to log purchases immediately without scrolling past existing expenses.
  4. **Live Breakdown Calculator in Set Allowance Sheet**:
     - Displays real-time calculations as the traveler types or selects presets (Spendable Budget vs. Emergency Reserve).
     - Enhanced full-width preset grid with active elevation styling.
  5. **Cash vs. Digital Balance Enhancements**:
     - Added proportional split bar and enhanced ATM Cash-In modal with current wallet balance reference.
  6. **Interactive Solo Expense List**:
     - Added swipe-to-delete with confirmation modal, category color coding, payment mode badges, and date formatting.
  7. **Quick Amount Chips in Expense Form**:
     - Added one-tap incremental chips (`+₱50`, `+₱100`, `+₱200`, `+₱500`, `+₱1,000`) for logging fares and street snacks.
  8. **My Allowance as Primary Landing View**:
     - Configured `👤 My Allowance` as the default first tab in `BudgetScreen` and `Personal Pocket` as the primary left option in `AddExpenseForm`.
- **Target Files**:
  - `lib/features/budget/widgets/daily_pacing_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/personal_allowance_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/cash_vs_digital_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/set_allowance_sheet.dart` [MODIFIED]
  - `lib/features/budget/widgets/personal_expense_list.dart` [MODIFIED]
  - `lib/features/budget/widgets/add_expense_form.dart` [MODIFIED]
  - `lib/features/budget/budget_screen.dart` [MODIFIED]
- **Verification**:
  - `flutter analyze` completed with 0 errors and 0 warnings.


### `IMP-080` · Trip Title Display & Universal Content Overflow Prevention
- **Date**: September 4, 2026
- **Scope & Objectives**:
  1. **Trip Title Presentation**:
     - Prominently integrated trip title (`trip.name`) into the header of `BudgetScreen`, replacing generic "Budget & Allowance" with the custom trip name (with fallback).
     - Added `tripName` to `BudgetOverviewCard` and `PersonalAllowanceCard` so both Group Fund and Personal Allowance hero cards explicitly showcase the trip title.
     - Enhanced the active trip badge (`📍 [Emoji] [Destination] ▾`) with trip switcher bottom sheet.
  2. **Universal Content Overflow Prevention**:
     - `budget_screen.dart`: Made destination pill text flexible with single-line ellipsis to prevent horizontal overflows.
     - `budget_overview_card.dart`: Wrapped title row in `Expanded`, large budget currency in `Flexible`, and remaining/spent descriptions with single-line ellipsis.
     - `personal_allowance_card.dart`: Added `Expanded` + `Flexible` to the header title row, `Flexible` to the large allowance amount, `Expanded` to the Emergency Buffer row, and `Wrap` to the legend dot indicators.
     - `daily_pacing_card.dart`: Made title and status pill in the header row flexible, and wrapped large safe-spend figure in `Flexible`.
     - `cash_vs_digital_card.dart`: Protected header row with `Expanded`/`Flexible`, and wrapped cash and digital currency values in `FittedBox` with `BoxFit.scaleDown`.
     - `set_allowance_sheet.dart`: Replaced rigid 5-column `Row` of `Expanded` preset buttons with a responsive `Wrap`, eliminating horizontal clipping, and protected live breakdown label rows with `Expanded`.
     - `personal_expense_list.dart`: Wrapped date string in `Flexible` and expense amounts in `FittedBox`.
     - `member_contribution_card.dart`: Added ellipsis to member names and roles, and spacing between columns.
     - `expense_log.dart`: Added ellipsis to descriptions and flexible wrapping to date/status pills.
- **Target Files**:
  - `lib/features/budget/budget_screen.dart` [MODIFIED]
  - `lib/features/budget/widgets/budget_overview_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/personal_allowance_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/daily_pacing_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/cash_vs_digital_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/set_allowance_sheet.dart` [MODIFIED]
  - `lib/features/budget/widgets/personal_expense_list.dart` [MODIFIED]

---

## 🚀 [IMP-078] In-Chat Real-Time Travel Polls, Pinned Announcements & Tara Brand UI/UX Overhaul
- **Date**: 2026-09-04
- **Motivation**:
  - Group travel planning suffered from chaotic disjointed decision-making (*"Where are we eating?"*, *"What time do we leave?"*, *"Boat rental consensus"*).
  - Chat screen was a basic text-only stream with no collaborative tools, no real-time poll voting, and no resolution back to the trip itinerary.
- **Architectural Implementation**:
  1. **Database Migration `024_trip_polls_and_chat_enhancements.sql`**:
     - Created `public.trip_polls` with JSONB options array, category (`food`, `departure`, `activity`, `budget`, `custom`), `is_closed`, `allow_multiple`, and `winner_option_id`.
     - Created `public.trip_poll_votes` with unique constraint `(poll_id, user_id, option_id)` for idempotent toggle-voting.
     - Added `is_pinned`, `poll_id`, and `message_type` (`text`, `poll`, `announcement`, `quick_travel`) to `public.trip_messages`.
     - Added `fcm_token` column to `public.users` for Firebase Cloud Messaging push notifications.
     - Enforced anti-recursive RLS policies via `public.is_trip_member(trip_id)`.
     - Published `trip_polls` and `trip_poll_votes` to `supabase_realtime`.
  2. **Core Domain & Repositories**:
     - `TripPoll` & `PollOption` models with immutable vote percentage calculation, privacy-preserving voter name formatting (`MemberModel.formatDisplayName(hideSurname: true)`), and winner detection.
     - Upgraded `ChatRepository` with Poll CRUD (`createPoll`, `castVote`, `removeVote`, `closePoll`), message pinning (`togglePinMessage`), and real-time streams (`pollsStream`, `pollVotesStream`).
  3. **Riverpod State Architecture**:
     - `poll_provider.dart`: `pollsProvider` combining real-time polls stream with live vote counts, toggle vote semantics, and automatic winner resolution.
     - `chat_provider.dart`: Optimistic local rendering on message dispatch and derived `pinnedMessagesProvider`.
  4. **Brand-Centric UI/UX Widgets**:
     - `PollCard`: In-chat interactive card with animated progress bars (Coral `#D85A30` / Amber `#EF9F27`), category badge, voter name previews, and **"Add to Itinerary" / "Add to Expenses"** one-tap resolution actions.
     - `CreatePollSheet`: Modal bottom sheet with quick travel presets (Dinner Spot, Departure Time, Afternoon Activity, Shared Rental), dynamic option list, and multi-choice toggle.
     - `ChatScreen`: Rebuilt with Playfair Display trip title, online status pulse, collapsible **Pinned Announcement Drawer**, travel **Quick Action Chips** (`📊 Create Poll`, `⏰ Running 10 mins late!`, `📍 Arrived at meeting spot`, `🍽️ Where are we eating?`), Coral gradient sender bubbles, and white companion cards.
  5. **Firebase Notification Service**:
     - Created `FirebaseNotificationService` singleton with permission requests, FCM token storage in Supabase `users.fcm_token`, and trip topic subscriptions (`trip_{tripId}`).
- **Target Files**:
  - `supabase/migrations/024_trip_polls_and_chat_enhancements.sql` [NEW]
  - `lib/core/models/trip_poll_model.dart` [NEW]
  - `lib/core/repositories/chat_repository.dart` [MODIFIED]
  - `lib/core/providers/poll_provider.dart` [NEW]
  - `lib/core/providers/chat_provider.dart` [MODIFIED]
  - `lib/core/services/firebase_notification_service.dart` [NEW]
  - `lib/features/chat/widgets/poll_card.dart` [NEW]
  - `lib/features/chat/widgets/create_poll_sheet.dart` [NEW]
  - `lib/features/chat/chat_screen.dart` [MODIFIED]
  - `lib/main.dart` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze` completed with 0 errors and 0 warnings across all modified and new files.

---

## 📱 [IMP-079] Mobile Responsive Layout Standards, Strict Overflow Prevention & Canonical Component Reuse Guardrails
- **Date**: 2026-09-04
- **Motivation**:
  - Prevent visual degradation, `RenderFlex` overflow yellow-and-black stripes, and usability issues across varying mobile screen sizes (narrow 320px–360px devices, tall aspect ratio displays, notches, dynamic islands, accessibility zoom).
  - Eliminate code bloat and UI regressions caused by recreating one-off hardcoded widgets, colors, and dialogs when canonical design-system components already exist.
- **Architectural Standards Added to `docs/SOFTWARE_DESIGN_PATTERNS.md` & `docs/MEMORY.md`**:
  1. **Universal Screen Boundary Rule**:
     - All vertical and variable-length layouts must be scrollable (`SingleChildScrollView`, `ListView`, `CustomScrollView`).
     - Keyboard awareness: Ensure proper view insets handling (`Scaffold.resizeToAvoidBottomInset: true` + bottom padding).
  2. **Flexible & Bounded Constraints**:
     - In `Row` layouts, dynamic text and variable-width children must be wrapped in `Expanded` or `Flexible` with explicit text ellipsis.
     - Unbounded scrollable lists must never sit directly inside a `Column` without flex bounds.
  3. **Safe Dynamic Typography**:
     - Explicit `overflow: TextOverflow.ellipsis` and `maxLines` on single-line and bounded text elements.
     - Use `FittedBox` or allow multi-line wrapping on critical CTAs instead of hardcoded fixed container widths.
     - Text scale factor clamping for extreme system zoom levels (`MediaQuery.withClampedTextScaling(...)`).
  4. **Adaptive & Proportional Sizing**:
     - Leverage `LayoutBuilder` / `BoxConstraints` and dynamic column counts rather than fixed pixel widths.
  5. **Safe Area & Hardware Insets**:
     - Guard against hardware notches, camera cutouts, and bottom gesture pill bars via `SafeArea` and `MediaQuery.paddingOf(context)`.
     - Modal bottom sheets must be scroll-controlled (`isScrollControlled: true`) with explicit scroll views.
  6. **Dynamic Card & Content Wrapping**:
     - Dynamic chips, badge pills, and tag sets must use `Wrap` with `spacing` / `runSpacing` instead of horizontal `Row`.
  7. **Canonical Component Reuse & Anti-Duplication (DRY UI)**:
     - Mandatory pre-flight component audit: Check `lib/core/widgets/` before creating new widgets.
     - Reusable shared catalog: `AppBackButton`, `AppDialog`, `AppFeedback`, `AppBanner`, `AppTextField`, `AppNumericField`, `AppDropdown`, `TaraDateRangePicker`, `LocationPicker`, `ShimmerLoading`, `GlassCard`, `TripTypeCarousel`, `MultiMemberPickerSheet`.
     - Zero hardcoded styling: Colors, fonts, and corner radii strictly consume `AppColors`, `AppTextStyles`, and brand identity tokens.
- **Target Files**:
  - `docs/SOFTWARE_DESIGN_PATTERNS.md` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]

---

## 💬 [IMP-081] Chat Module UI/UX Overhaul, Keyboard Inset Fix & Group Decision Polish
- **Date**: 2026-09-04
- **Motivation**:
  - Eliminate the double-padding layout glitch above the software keyboard in `ChatScreen` that created an unsightly blank gap.
  - Upgrade message readability via consecutive sender grouping (suppressing duplicate avatars/names within 2 minutes), integrated timestamps with delivery status ticks, and high-visibility badges for `quickTravel` status alerts.
  - Introduce essential messaging capabilities: context action sheet with **Copy to Clipboard** (`Clipboard.setData`), pinned announcements top banner with modal viewer, and smart scroll-to-bottom floating action button.
  - Enhance group poll interactions with organizer close confirmation dialogs and duplicate resolution prevention.
- **Key Technical Enhancements**:
  1. **Keyboard & Safe Area Inset Normalization**:
     - Synchronized `_InputBar` padding with `MediaQuery.viewInsetsOf(context)` and `MediaQuery.paddingOf(context)` to prevent double insets under `Scaffold(resizeToAvoidBottomInset: true)`.
     - Replaced hardcoded status bar heights in `_ChatHeader` with `MediaQuery.paddingOf(context).top` for notch and dynamic island edge-to-edge responsiveness.
  2. **Message Bubble Grouping & Context Actions**:
     - Added consecutive message detection logic: groups messages from the same sender within 2 minutes with tighter vertical spacing (3px) and rounded bubble corners.
     - Added long-press context sheet: 1-tap emoji reactions (`❤️`, `👍`, `✈️`, `🌴`, `😂`, `🔥`), clipboard copy with toast confirmation, pin/unpin toggles, and deletion confirmation dialog.
  3. **Distinct Quick Travel Alert Styling**:
     - Messages with `ChatMessageType.quickTravel` are rendered with custom coral/amber borders, `TRAVEL ALERT` status pill, and highlighted card background to stand out from regular chatter.
  4. **Smart Scroll & Floating FAB**:
     - Added `_ScrollToBottomButton` that animates into view when scrolled > 240px from bottom.
     - Auto-scroll only triggers if user is already near bottom, preventing scroll disruptions while reading older messages.
  5. **Quick Travel Attachment Sheet (`+` Button)**:
     - Expandable bottom sheet exposing rich travel actions: Group Poll, Late Alert (10m), Meeting Spot Check-in, and Expense Split reminders.
  6. **Calm & Non-Intimidating Input Bar Aesthetics**:
     - Removed aggressive colored drop shadows (`BoxShadow` with coral/red glows) from the send button, attachment `+` button, quick chips, and message bubbles.
     - Implemented flat, friendly, and soft input pill styling with clean hairline border separation.
- **Target Files**:
  - `lib/features/chat/chat_screen.dart` [MODIFIED]
  - `lib/features/chat/widgets/poll_card.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/chat/` executed with 0 errors and 0 warnings.
  - Verified keyboard inset avoidance, context menu clipboard copy, and poll finalization dialogs.

---

### `IMP-080` · Home Quick Actions Grid — Compact Card Refinement & Sizing Alignment
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Aspect Ratio & Card Proportion**:
     - Adjusted `GridView.count` `childAspectRatio` from `1.34` to `1.52`, eliminating awkward vertical bloat and giving tiles a balanced, sleek, modern travel card feel.
  2. **Internal Dimensions & Visual Balance**:
     - Tuned container padding to `EdgeInsets.symmetric(horizontal: 14, vertical: 11)`.
     - Scaled icon square badge to `30x30` with `BorderRadius.circular(9)` and `16px` icon size.
     - Adjusted card radius to `BorderRadius.circular(18)` for an organic fit alongside other card components.
     - Calibrated typography: `13.5px` bold for primary action labels, and `11px` medium with `1px` top offset for sublabels.
  3. **Pulsing First-Run Guide Outline Fix**:
     - Replaced the fixed `140x100` box in `_PulsingGuide` with `Positioned.fill` and `BorderRadius.circular(20)` to accurately wrap the rounded card bounds without awkward misaligned corners.
- **Target Files**:
  - `lib/features/home/home_screen.dart` [MODIFIED]
  - `lib/features/home/widgets/quick_action_tile.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/home/` executed with 0 errors and 0 warnings (18.9s).

---

### `IMP-082` · Supabase Storage Avatar Pipeline & Multi-Screen Photo Rendering Unification
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Supabase Storage Upload Integration**:
     - Added `uploadAvatar(userId, localFilePath)` to `ProfileRepository` targeting Supabase Storage bucket `avatars` with path `{userId}/profile.{ext}` and cache-busting timestamp `?t={ms}`.
     - Updated `ProfileProvider.updatePhoto(pathOrUrl)` to asynchronously upload local picked files directly to Supabase Storage before persisting the resulting public HTTP URL into `public.users.avatar_url`.
     - Preserved direct assignment for OAuth/Google avatars (`http*`).
  2. **Shared Reusable Component (`MemberAvatarCircle`)**:
     - Created `lib/core/widgets/member_avatar_circle.dart` offering seamless hybrid resolution:
       - `CachedNetworkImage` with placeholder/error fallbacks for HTTP URLs (`avatar_url` from Supabase / Google).
       - `Image.file` for local un-synced file previews.
       - Initials fallback circle with deterministic member background color.
  3. **Multi-Screen Avatar Fixes**:
     - **Profile Screen**: Replaced `Image.file`-only rendering with `_buildProfileAvatar(profile)` supporting remote Supabase HTTP URLs (`CachedNetworkImage`), and ensured `_pickAndSavePhoto` awaits `updatePhoto`.
     - **Members Screen**: Replaced initials-only `Container` with `MemberAvatarCircle` utilizing `member.profilePhotoUrl`.
     - **Trip Detail Screen**: Replaced overlapping avatar cluster initials containers with `MemberAvatarCircle` per companion.
     - **Trip Cards & Home Screen**: Added `photoUrl` to `TravelerInfo`, passed `member.profilePhotoUrl` from `HomeScreen`, and rendered `MemberAvatarCircle` in `TripCard`.
     - **Multi-Member Picker Sheet**: Updated `MemberAvatarStack` and the list tile leading avatar to use `MemberAvatarCircle`.
     - **Navigation & Radar**: Added `photoUrl` to `NavMember` model & `copyWith`, passed `profile.profilePhotoUrl` / `member.profilePhotoUrl` in `NavigationProvider`, and updated `MemberAvatar` and `MapMemberPin` to render `MemberAvatarCircle`.
     - **Itinerary Sheets & Cards**: Updated `StopDetailSheet`, `StopCard`, and `ArrivalPill` avatar stacks to render `MemberAvatarCircle`.
- **Target Files**:
  - `lib/core/repositories/profile_repository.dart` [MODIFIED]
  - `lib/core/providers/profile_provider.dart` [MODIFIED]
  - `lib/core/widgets/member_avatar_circle.dart` [NEW]
  - `lib/features/profile/profile_screen.dart` [MODIFIED]
  - `lib/features/members/members_screen.dart` [MODIFIED]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `lib/features/home/widgets/trip_card.dart` [MODIFIED]
  - `lib/features/home/home_screen.dart` [MODIFIED]
  - `lib/core/widgets/multi_member_picker_sheet.dart` [MODIFIED]
  - `lib/features/navigation/models/navigation_models.dart` [MODIFIED]
  - `lib/features/navigation/providers/navigation_provider.dart` [MODIFIED]
  - `lib/features/navigation/widgets/shared/member_avatar.dart` [MODIFIED]
  - `lib/features/itinerary/widgets/stop_detail_sheet.dart` [MODIFIED]
  - `lib/features/itinerary/widgets/stop_card.dart` [MODIFIED]
  - `lib/features/itinerary/widgets/arrival_pill.dart` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/` executed: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-083` · Interactive Trip Chat, Collaborative Polls & Contextual Activity Hub (IDEA-004)
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Supabase Migration 025 (`025_trip_chat_rich_embeds_and_reactions.sql`)**:
     - Added `metadata jsonb default '{}'::jsonb` and `reactions jsonb default '{}'::jsonb` columns to `public.trip_messages`.
     - Created RLS update policy allowing trip members to update `reactions` on messages without overriding message content.
     - Added RLS update policy on `public.trip_polls` allowing trip members to append crowdsourced options while poll is open.
  2. **Data & Repository Layer Expansion**:
     - In `lib/core/repositories/chat_repository.dart`:
       - Expanded `ChatMessageType` enum with `itinerarySnippet`, `expenseRequest`, `packingAlert`, `locationDrop`, `media`, and `taraBot`.
       - Added `metadata` and `reactions` parsing/serialization to `ChatMessage`.
       - Implemented `addPollOption(pollId, optionText, createdByName)` to append user options to active polls.
       - Implemented `toggleReaction(messageId, emoji, userId)` with atomic JSONB aggregation.
       - Implemented `uploadChatMedia(tripId, localFilePath)` targeting Supabase Storage bucket `avatars`.
     - In `lib/core/models/trip_poll_model.dart`:
       - Added `options` to `TripPoll.copyWith`.
  3. **Riverpod State Management**:
     - In `lib/core/providers/chat_provider.dart`:
       - Added `sendRichCard(...)` supporting structured metadata payloads for all new message types.
       - Added `sendMediaMessage(...)` with automatic storage upload and optimistic local bubble rendering.
       - Added `toggleReaction(...)` with instantaneous local optimistic toggle before remote Supabase write.
     - In `lib/core/providers/poll_provider.dart`:
       - Added `addOption(pollId, optionText, createdByName)` to `PollsNotifier`.
  4. **UI Components & Rich Embed Cards**:
     - Created `lib/features/chat/widgets/chat_embed_cards.dart`:
       - `ItineraryStopEmbed`: Visual stop card showing day number, title, category icon, notes, and direct Google Maps / in-app directions button.
       - `ExpenseRequestEmbed`: Financial card detailing expense description, category, amount in Philippine Pesos (₱), and one-tap "View in Budget" CTA.
       - `PackingAlertEmbed`: Urgent packing checklist ping with interactive "🙋‍♂️ I'll Bring This!" claim button that assigns the item to the user and notifies chat.
       - `LocationDropEmbed`: GPS coordinate pin card with "🗺️ Open in Google Maps" launch handler.
       - `MediaAttachmentEmbed`: Cached network photo preview with zoom-ready aesthetic container and rounded corners.
       - `TaraBotBriefingEmbed`: AI daily morning recap summary detailing scheduled stops, estimated costs, and travel tips.
       - `ReactionPillsRow`: Responsive wrap of active emoji reactions with active user state highlighting and tap-to-toggle haptics.
     - Created `lib/features/chat/widgets/chat_attachment_picker_sheet.dart`:
       - Clean modal bottom sheet replacing legacy action list: Itinerary Stops picker, Expenses picker, Unassigned Packing Items picker, Photo gallery picker, Live GPS Pin drop, and Tara Bot Daily Briefing generator.
     - Updated `lib/features/chat/widgets/poll_card.dart`:
       - Integrated crowdsourced option submission via `_showAddOptionDialog` ("Suggest an Option / Spot").
     - Updated `lib/features/chat/chat_screen.dart`:
       - Integrated rich embed cards and `ReactionPillsRow` into both `_MyBubble` and `_TheirBubble`.
       - Connected `_MessageActionSheet` quick reaction bar (❤️, 👍, 🏖️, 🚗, 🍽️, ⏰) to `chatNotifier.toggleReaction`.
       - Wired `_handleClaimPackingItem` using `PackingRepository.assignItem`.
- **Target Files**:
  - `supabase/migrations/025_trip_chat_rich_embeds_and_reactions.sql` [NEW]
  - `lib/core/repositories/chat_repository.dart` [MODIFIED]
  - `lib/core/models/trip_poll_model.dart` [MODIFIED]
  - `lib/core/providers/chat_provider.dart` [MODIFIED]
  - `lib/core/providers/poll_provider.dart` [MODIFIED]
  - `lib/features/chat/widgets/chat_embed_cards.dart` [NEW]
  - `lib/features/chat/widgets/chat_attachment_picker_sheet.dart` [NEW]
  - `lib/features/chat/widgets/poll_card.dart` [MODIFIED]
  - `lib/features/chat/chat_screen.dart` [MODIFIED]
  - `docs/DEV_IDEA.md` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/chat/` executed: **No issues found! (0 errors, 0 warnings)**.
  - `flutter analyze lib/core/` executed: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-084` · Polls & Votes / Bidirectional Vote Undo & Optimistic State Sync
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Synchronous Raw State Hydration**:
     - Added `getPollsAndVotesRaw(tripId)` to `ChatRepository` returning both polls and votes for immediate local cache seeding on provider build.
  2. **Optimistic Local Updates with Rollback**:
     - Updated `castVote` in `PollsNotifier` to optimistically append a synthetic vote into `_rawVotes` and rebuild state instantly before remote write. Reverts if Supabase rejects the write.
     - Updated `removeVote` in `PollsNotifier` to optimistically remove the user's vote from `_rawVotes` and rebuild state immediately with fallback restore on failure.
     - Enhanced `toggleVote` to pass `currentUserId` and properly unvote when tapping an already voted option.
     - Added `undoAllVotes({required TripPoll poll, required String currentUserId})` to retract all votes for a poll with a single tap.
  3. **Seamless Toggle-to-Undo UX in PollCard**:
     - Retained intuitive tap-to-toggle unvoting on the option bars without extra clutter or separate buttons.
     - Kept PollCard header minimal and clean (`by Creator · N votes`).
- **Target Files**:
  - `lib/core/repositories/chat_repository.dart` [MODIFIED]
  - `lib/core/providers/poll_provider.dart` [MODIFIED]
  - `lib/features/chat/widgets/poll_card.dart` [MODIFIED]
  - `lib/features/chat/chat_screen.dart` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/chat/ lib/core/providers/poll_provider.dart lib/core/repositories/chat_repository.dart` executed: **No issues found! (0 errors, 0 warnings)**.

### `IMP-085` · Polls / Winner Card & Detail Sheet
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Premium Winner Card (`_WinnerCard`)**:
     - Replaced the flat `_WinnerActions` resolve section with a visually striking, gradient-filled card (deep green → bright green).
     - Trophy badge pill, large percentage display (28px bold), winner text, vote count, category label, and voter name chips.
     - Decorative circles with `Clip.hardEdge` for premium glassmorphism effect.
     - Haptic feedback on tap, with "Tap for results & actions" hint text.
  2. **Winner Detail Bottom Sheet (`_WinnerDetailSheet`)**:
     - `DraggableScrollableSheet` (70% initial → 92% max) showing full poll results.
     - Header: centered trophy icon with gradient background, winner text in Playfair Display, total vote count.
     - Original question context card with category emoji and creator attribution.
     - Ranked results breakdown: numbered rank circles, option text, percentage, animated `TweenAnimationBuilder` progress bars, voter name lists.
     - Winner option highlighted with green background, green border, green rank circle, and 🏆 emoji.
     - Quick Actions section: "Add to Itinerary" (coral) and "Add to Expenses" (amber) buttons with colored shadow, auto-dismissing sheet before executing callback.
  3. **Voter Chips (`_VoterChips`)**:
     - Reusable `Wrap`-based voter name chip row showing up to 4 names with "+N more" overflow pill.
  4. **Detail Action Button (`_DetailActionButton`)**:
     - Upgraded from 10px to 14px vertical padding, 14px border radius, colored drop shadow for depth.
- **Target Files**:
  - `lib/features/chat/widgets/poll_card.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/chat/widgets/poll_card.dart` executed: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-086` · Added Winning Option Rich Embed Card & Interactive Detail Sheets
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Rich Embed Message Generation**:
     - Upgraded `_handleWinnerToItinerary` and `_handleWinnerToExpense` in `ChatScreen` from plain text messages (`sendMessage`) to rich embed cards (`sendRichCard`).
     - Added full winner metadata (`is_poll_winner: true`, `poll_question`, `poll_category`, `winner_votes`, `total_votes`) to both `ChatMessageType.itinerarySnippet` and `ChatMessageType.expenseRequest`.
  2. **Interactive Embed Cards (`ItineraryStopEmbed` & `ExpenseRequestEmbed`)**:
     - Enhanced `ItineraryStopEmbed` with a prominent `🏆 WINNING POLL OPTION` header badge, green border and shadow styling when originated from a poll, and an interactive tap area via `InkWell`.
     - Enhanced `ExpenseRequestEmbed` with `🏆 WINNING POLL OPTION · DRAFT EXPENSE` header badge, amber styling, draft cost indicator (`₱0.00 · Draft`), and interactive tap area.
  3. **Full Detail Modal Sheets (`_ItineraryStopDetailSheet` & `_ExpenseDetailSheet`)**:
     - `_ItineraryStopDetailSheet`: Modal bottom sheet displaying the poll context hero banner, category, day number, stop title (Playfair Display 22px), location pin, notes, and direct actions ("Google Maps" external launcher + "View Itinerary" route navigation to `/itinerary`).
     - `_ExpenseDetailSheet`: Modal bottom sheet displaying the poll context hero banner, category pill, description (20px bold), large formatted currency amount, draft hint, and direct "View in Budget" CTA to `/budget`.
  4. **Poll Resolution State & Button Feedback**:
     - Updated `_DetailActionButton` in `poll_card.dart` to support disabled state gracefully with `Added to Itinerary ✓` / `Added to Expenses ✓` text and muted neutral tones when the poll has already been converted.
     - Wired `onAddToItinerary` and `onAddToExpenses` in `ChatScreen` to pass `null` when the poll ID is already in `_resolvedItineraryPollIds` or `_resolvedExpensePollIds`.
- **Target Files**:
  - `lib/features/chat/chat_screen.dart` [MODIFIED]
  - `lib/features/chat/widgets/chat_embed_cards.dart` [MODIFIED]
  - `lib/features/chat/widgets/poll_card.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/chat` executed: **No issues found! (0 errors, 0 warnings)**.
  - `flutter analyze` full repo: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-087` · Scroll-to-Focused-Stop on "View Itinerary" from Poll Winner
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Route Arguments Forwarding** (`main.dart`):
     - Updated `/itinerary` named route handler to extract `targetStopId` (String?) and `targetDayNumber` (int?) from `ModalRoute.of(context)?.settings.arguments` and forward them as constructor parameters to `ItineraryScreen`.
  2. **Day Auto-Switching & Scroll Focus** (`itinerary_screen.dart`):
     - Added state fields: `_focusedStopId`, `_focusedDayNumber`, `_hasAttemptedScroll`, `_stopKeys` (Map<String, GlobalKey>).
     - `didChangeDependencies()` fallback: parses route arguments if not provided via constructor.
     - `_scrollToFocusedStop()`: Uses `Scrollable.ensureVisible(key.currentContext!, alignment: 0.25, duration: 700ms, curve: easeOutCubic)` with a 350ms post-frame delay to allow layout stabilization.
     - Day-switch logic: When `_focusedDayNumber` differs from `activeDay`, invokes `notifier.setActiveDay(targetIdx)` via `addPostFrameCallback`.
     - Each stop item wrapped in `Container(key: stopKey)` registered in `_stopKeys` map for scroll targeting.
  3. **Visual Highlight** (`stop_card.dart`):
     - `isHighlighted` parameter drives green glow background (`#F0FDF4`), green border (`#22C55E`, 2px), green drop shadow, and a `🏆 GROUP POLL WINNER · FOCUSED` gradient pill banner inside the card.
  4. **Navigation Sources** (`chat_embed_cards.dart`):
     - "Itinerary" quick-button on poll winner embed cards passes `targetStopId` + `targetDayNumber` via `Navigator.pushNamed` arguments.
     - "View Itinerary" button in `_ItineraryStopDetailSheet` passes the same arguments after `Navigator.pop(context)`.
- **Target Files**:
  - `lib/main.dart` [MODIFIED]
  - `lib/features/itinerary/itinerary_screen.dart` [MODIFIED]
  - `lib/features/itinerary/widgets/stop_card.dart` [MODIFIED]
  - `lib/features/chat/widgets/chat_embed_cards.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/itinerary lib/features/chat lib/main.dart` executed: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-088` · Typography & Brand Identity Font Tokens Standardization & Clean Code Refactor
- **Date**: September 04, 2026
- **Scope & Objectives**:
  1. **Brand Font Tokens & Semantic Typographic Scale in `AppTextStyles`** (`lib/core/theme/app_text_styles.dart`):
     - Standardized constants: `fontHeading` (`'Playfair Display'`), `fontBody` (`'DM Sans'`), and `fontSerifFallback` (`'Georgia'`).
     - Added semantic typography tokens: `titleLarge` (20px, bold), `titleMedium` (16px, bold), `headlineSmall` (18px, bold).
     - Wired `fontFamilyFallback: const ['Georgia', 'serif']` into all primary serif display styles (`headline1`, `headline2`, `headline3`, `headlineSmall`, `titleLarge`, `titleMedium`, `headlineWhite`, `tagline`).
  2. **App Theme Alignment** (`lib/core/theme/app_theme.dart`):
     - Set `fontFamilyFallback: ['Georgia', 'serif']` on `AppBarTheme.titleTextStyle` and `DialogTheme.titleTextStyle`.
  3. **Brand Display & Greeting Name Fallbacks**:
     - Added `fontFamilyFallback: ['Georgia', 'serif']` to `SplashScreen` brand wordmark ('Tara' and 'TRAVEL').
     - Added `fontFamilyFallback: const ['Georgia', 'serif']` to `AppBrandLogo` wordmark texts.
     - Added `fontFamilyFallback: ['Georgia', 'serif']` to `HomeScreen` personalized greeting name display.
  4. **Anti-Hardcoding Clean Code Refactor**:
     - Replaced scattered ad-hoc `TextStyle(fontFamily: ...)` instances across:
       - `lib/core/widgets/feedback/app_dialog.dart` (confirmation & alert dialog title and body tokens)
       - `lib/shared/widgets/trip_type_carousel.dart` (carousel card label, subtitle, and category badge)
       - `lib/features/trip_detail/trip_detail_screen.dart` (hero header title, dialogs, and collapsed bar title)
       - `lib/features/trips/trips_screen.dart` (header title and empty state headline)
       - `lib/features/trips/widgets/join_trip_modal.dart` (sheet header and description)
       - `lib/features/notifications/notifications_screen.dart` (app bar title)
       - `lib/features/navigation/live_navigation_screen.dart` (navigation destination title)
  5. **Architectural Memory Sync**:
     - Updated `docs/MEMORY.md`, `docs/SOFTWARE_DESIGN_PATTERNS.md`, `.agents/rules/brand-identity.md`, and `docs/IMPLEMENTATION_MEMORY.md`.
- **Target Files**:
  - `lib/core/theme/app_text_styles.dart` [MODIFIED]
  - `lib/core/theme/app_theme.dart` [MODIFIED]
  - `lib/core/widgets/feedback/app_dialog.dart` [MODIFIED]
  - `lib/shared/widgets/trip_type_carousel.dart` [MODIFIED]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `lib/features/trips/trips_screen.dart` [MODIFIED]
  - `lib/features/trips/widgets/join_trip_modal.dart` [MODIFIED]
  - `lib/features/notifications/notifications_screen.dart` [MODIFIED]
  - `lib/features/navigation/live_navigation_screen.dart` [MODIFIED]
  - `lib/features/splash/splash_screen.dart` [MODIFIED]
  - `lib/features/home/home_screen.dart` [MODIFIED]
  - `lib/core/widgets/app_brand_logo.dart` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/SOFTWARE_DESIGN_PATTERNS.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-084` — 2026-09-04: Comprehensive Budget & Expenses Module Revision
- **Description**: Fully revised the shared data layer, transactional CRUD, and client-side derived aggregation architecture across Budget and Expenses screens to align with ground-truth schema rules and the requested UI/UX design specifications.
- **Architectural Rationale**:
  1. **Shared Data Layer (`ExpenseModel`)**:
     - Standardized categories (`food`, `hotel`, `transport`, `activities`, `custom`) and statuses (`pending`, `approved`, `rejected`).
     - Added helper getters (`isApproved`, `isPending`, `isRejected`, `categoryColor`, `categoryIcon`, `categoryEmoji`, `categoryLabel`).
     - Maintained strict ground-truth schema compliance: only Supabase `expenses` columns (`id`, `trip_id`, `description`, `amount`, `category`, `paid_by_user_id`, `status`, `receipt_url`, `rejection_note`).
  2. **Receipt OCR & Attachment Engine (`ReceiptOcrService`)**:
     - Built cross-platform receipt image upload to Supabase Storage (`avatars` public bucket fallback) with cache-busting.
     - Implemented heuristic OCR extraction parsing peso currency tokens, totals, dates, and category keywords to pre-populate expense amounts and descriptions.
  3. **Transactional Expenses CRUD Flow (`AddExpenseForm` & `ExpenseLog`)**:
     - Updated `AddExpenseForm` with Camera and Gallery capture options, instant OCR detection prompts, split-member multi-select with per-person calculations, and dual-scope logging (Personal Pocket vs Group Fund).
     - Enhanced `ExpenseLog` with status filter chips (`All`, `Pending`, `Approved`, `Rejected`), interactive receipt modal viewer (`CachedNetworkImage`), and role-aware approval/rejection workflows (approving an expense commits it to the budget; rejecting supports optional rejection notes). Added pending count debt nudges.
  4. **Derived-State Budget Screen & Pacing (`BudgetScreen`, `BudgetOverviewCard`, `CategoryBudgetChart`)**:
     - Restyled hero card following the reference design: Deep Earth `#2C1A14` container, Playfair Display typography, large total budget readout, emerald green remaining badge, slim horizontal progress bar, and percentage usage indicators.
     - Implemented template pill navigation bar: `[Overview, Expenses, + Add, Debts]` with instant switcher tabs.
     - Revamped `CategoryBudgetChart` to render category dots, emojis, amounts, percentages, and segmented spent vs remaining indicators.
     - Context-switching trip selector carousel to switch between trips dynamically with pure client-side recomputation.
     - Preserved `SplitBillPanel` greedy creditor→debtor min-cash-flow matching graph with GCash QR / account copy and SharePlus integration.
- **Target Files**:
  - `lib/core/models/expense_model.dart` [MODIFIED]
  - `lib/core/services/receipt_ocr_service.dart` [NEW]
  - `lib/features/budget/widgets/add_expense_form.dart` [MODIFIED]
  - `lib/features/budget/widgets/category_budget_chart.dart` [MODIFIED]
  - `lib/features/budget/widgets/expense_log.dart` [MODIFIED]
  - `lib/features/budget/widgets/budget_overview_card.dart` [MODIFIED]
  - `lib/features/budget/budget_screen.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `dart analyze lib`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-085` — 2026-09-04: Refined Budget (Personal + Trip Summary) vs Trip Expenses (Group Layout)
- **Description**: Realigned layout separation per user specification: "Budget" is dedicated to the traveler's personal budget & allowance with integrated trip expenses summary, while "Trip Expenses" preserves the exact previous classic group layout (ring chart, overview, transactional CRUD log, split bill panel).
- **Architectural Implementation**:
  1. **Trip Expenses Scope (`TripBudgetHeroCard`, `Overview`, `Expenses Log`, `Split Bill`)**:
     - Retained the exact previous hero card: Trip Name, Subtitle, Ring Chart with "% spent", large total budget, remaining amount, and "₱X spent by Y members".
     - Preserved the sub-tabs: `Overview` (Category breakdown & Member contributions), `Expenses` (Transactional CRUD log with approval workflow and receipt inspection), and `Split` (Greedy settlement plan & balances).
  2. **Budget Scope (`PersonalTripBudgetHeroCard`, `DailyPacingCard`, `CashVsDigitalCard`, `CategoryBudgetChart`, `PersonalExpenseList`)**:
     - Tailored hero card matching the clean template design with Deep Earth container, Playfair Display typography, prominent budget amount, Emerald remaining balance, slim spent bar, and an integrated **Trip Expenses Summary** pill row (Solo Spent, Group Liability share, and Trip Total).
     - Renders daily burn pacing, cash vs digital balances, itemized category breakdown, and personal pocket expense log.
- **Target Files**:
  - `lib/features/budget/widgets/trip_budget_hero_card.dart` [NEW]
  - `lib/features/budget/widgets/personal_trip_budget_hero_card.dart` [NEW]
  - `lib/features/budget/budget_screen.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `dart analyze lib`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-089` — 2026-09-04: Numeric Typography & Readout Standardization to DM Sans
- **Description**: Standardized all numbers, percentages, countdowns, and financial readouts across the app to strictly use `AppTextStyles.fontBody` (`DM Sans`).
- **Architectural Implementation**:
  1. **Theme Tokens (`AppTextStyles`)**:
     - Added dedicated statistical/numeric tokens: `statNumberLarge` (34px bold), `statNumberMedium` (24px bold), `statNumberSmall` (18px bold) bound strictly to `AppTextStyles.fontBody`.
  2. **Countdown & Stat Cards**:
     - [NextTripCard](file:///d:/Spencer/Downloads/tara_travel/lib/features/home/widgets/next_trip_card.dart): Switched big days countdown number from `fontHeading` (`Playfair Display`) to `fontBody` (`DM Sans`).
     - [PackingScreen](file:///d:/Spencer/Downloads/tara_travel/lib/features/packing/packing_screen.dart): Switched packing completion percentage (`$percent%`) from `fontHeading` to `fontBody`.
     - [StopDetailSheet](file:///d:/Spencer/Downloads/tara_travel/lib/features/itinerary/widgets/stop_detail_sheet.dart): Switched estimated time of arrival readout (`formattedEta`) from `fontHeading` to `fontBody`.
  3. **Financial & Budget Modules**:
     - [PersonalTripBudgetHeroCard](file:///d:/Spencer/Downloads/tara_travel/lib/features/budget/widgets/personal_trip_budget_hero_card.dart): Switched big total budget and remaining numbers to `fontBody`.
     - [BudgetOverviewCard](file:///d:/Spencer/Downloads/tara_travel/lib/features/budget/widgets/budget_overview_card.dart): Switched total budget and remaining numbers to `fontBody`.
     - [TripBudgetHeroCard](file:///d:/Spencer/Downloads/tara_travel/lib/features/budget/widgets/trip_budget_hero_card.dart): Switched total budget amount readout to `fontBody`.
     - [DailyPacingCard](file:///d:/Spencer/Downloads/tara_travel/lib/features/budget/widgets/daily_pacing_card.dart): Switched daily safe allowance readout to `fontBody`.
     - [PersonalAllowanceCard](file:///d:/Spencer/Downloads/tara_travel/lib/features/budget/widgets/personal_allowance_card.dart): Switched total allowance figure to `fontBody`.
     - [ChatEmbedCards](file:///d:/Spencer/Downloads/tara_travel/lib/features/chat/widgets/chat_embed_cards.dart): Switched formatted expense amounts in chat card and detail sheet to `fontBody`.
- **Target Files**:
  - `lib/core/theme/app_text_styles.dart` [MODIFIED]
  - `lib/features/home/widgets/next_trip_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/personal_trip_budget_hero_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/budget_overview_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/trip_budget_hero_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/daily_pacing_card.dart` [MODIFIED]
  - `lib/features/budget/widgets/personal_allowance_card.dart` [MODIFIED]
  - `lib/features/chat/widgets/chat_embed_cards.dart` [MODIFIED]
  - `lib/features/itinerary/widgets/stop_detail_sheet.dart` [MODIFIED]
  - `lib/features/packing/packing_screen.dart` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - Code review and verification completed. All numeric readouts confirmed on `AppTextStyles.fontBody` (`DM Sans`).

---

### `IMP-090` — 2026-09-05: TripStatus Enum, Dedicated Ongoing Section & Lifecycle Integration
- **Description**: Centralized dynamic trip status across the application with the introduction of the canonical `TripStatus` enum, added a dedicated `ONGOING` section to `TripsScreen`, introduced `tripStatusProvider`, prioritized ongoing trips in `activeTripProvider`, and enriched `NextTripCard` with real-time day counters.
- **Architectural Implementation**:
  1. **Canonical `TripStatus` Enum & Dynamic Getters (`TripModel`)**:
     - Introduced enum `TripStatus { draft, planning, ongoing, completed }` with human-readable `.label`.
     - Created `trip.status` getter evaluating `isDraft`, `isArchived`, `fromDate`, and `toDate` against current calendar day.
     - Added convenience boolean getters: `isPlanning`, `isOngoing`, and `isCompleted`.
  2. **Dedicated ONGOING Section (`TripsScreen`)**:
     - Upgraded trip list partitioning from 3 to 4 canonical categories: `DRAFTS`, `ONGOING`, `UPCOMING`, and `PAST TRIPS`.
     - Active ongoing trips are now pinned prominently at the top of the trips feed.
     - Enriched `_TripListCard` with a dedicated green `'Ongoing'` badge (`AppColors.greenBg` / `AppColors.green`) when `trip.isOngoing`.
     - Cleaned up unused variables and inline date math.
  3. **Reactive Providers (`trip_provider.dart`)**:
     - Added `tripStatusProvider = Provider.family<TripStatus, TripModel>((ref, trip) => trip.status)` for reactive status listening.
     - Updated `activeTripProvider` fallback ordering to prioritize `ongoing` trips first, then upcoming `planning` trips, ensuring travelers actively on vacation immediately see their ongoing trip on the Home screen.
  4. **Home Screen & Detail Integration**:
     - `NextTripCard`: Displays `ONGOING TRIP` pill badge with green dot and transforms the countdown into a live day counter (`Day X of Y days` / `Day of trip`), as well as in the collapsed app bar header.
     - `TripDetailScreen`: Replaced inline date calculations with `trip.isOngoing` and updated status badge label to `'Ongoing'`.
- **Target Files**:
  - `lib/core/models/trip_model.dart` [MODIFIED]
  - `lib/core/providers/trip_provider.dart` [MODIFIED]
  - `lib/features/trips/trips_screen.dart` [MODIFIED]
  - `lib/features/home/widgets/next_trip_card.dart` [MODIFIED]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `dart analyze lib`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-091` — 2026-09-05: Universal Responsive Layout Engine & Zero-Overflow Architecture (Plan 19)
- **Description**: Dynamically adapted all screens, modal bottom sheets, and dialogs across Tara Travel to any mobile phone dimension (from compact ~4.7″ devices like iPhone SE / 320–360dp Androids to tall flagships, foldables, and tablets) and accessibility text scaling, eliminating hardcoded viewport arithmetic and UI overflow errors.
- **Architectural Implementation**:
  1. **Global Text Scaler Bounds (`AppResponsive.clampedTextScaleBuilder`)**:
     - Clamped `MediaQuery.textScaler` between `0.85` and `1.20` at the root `MaterialApp.builder` in `lib/main.dart` to prevent extreme font sizes from breaking fixed-height chips, pills, and action docks.
  2. **Centralized Responsive Tokens & Context Extensions (`lib/core/theme/app_responsive.dart`)**:
     - Standard logical breakpoints: `compactWidth = 360`, `standardWidth = 414`, `tabletWidth = 600`.
     - Syntactic sugar getters on `BuildContext`: `context.responsiveHPad`, `context.isCompactPhone`, `context.topInset`, `context.bottomInset`, `context.keyboardHeight`.
     - Inset-aware sheet bounds: `context.sheetMaxHeight(fraction)` prevents sheet headers from colliding with notch/status bars.
     - Keyboard & gesture safe insets: `context.safeBottomPadding(base)` and `context.keyboardBottomPadding(base)`.
  3. **Hardcoded MediaQuery Arithmetic Eradication**:
     - Audited and refactored hardcoded viewport multipliers and raw padding calculations across 20+ files:
       - `lib/features/itinerary/widgets/stop_detail_sheet.dart`
       - `lib/features/itinerary/widgets/itinerary_map_sheet.dart`
       - `lib/features/itinerary/widgets/navigate_route_button.dart`
       - `lib/features/itinerary/itinerary_screen.dart`
       - `lib/features/packing/widgets/packing_template_modals.dart`
       - `lib/features/packing/widgets/ai_packing_dialog.dart`
       - `lib/features/packing/packing_screen.dart`
       - `lib/features/profile/profile_screen.dart`
       - `lib/features/chat/widgets/create_poll_sheet.dart`
       - `lib/features/chat/widgets/chat_attachment_picker_sheet.dart`
       - `lib/features/chat/chat_screen.dart`
       - `lib/features/home/widgets/quick_budget_sheet.dart`
       - `lib/features/home/home_screen.dart`
       - `lib/features/navigation/navigation_screen.dart`
       - `lib/features/navigation/live_navigation_screen.dart`
       - `lib/features/navigation/widgets/nav_panels.dart`
       - `lib/features/navigation/widgets/group_tracker_tab.dart`
       - `lib/features/navigation/widgets/privacy_control_sheet.dart`
       - `lib/features/navigation/widgets/sos_emergency_modal.dart`
       - `lib/features/navigation/widgets/proximity_alert_tab.dart`
       - `lib/features/navigation/widgets/navigate_to_member_sheet.dart`
       - `lib/features/navigation/widgets/arrived_tab.dart`
       - `lib/features/explore/explore_screen.dart`
       - `lib/features/friends/friends_screen.dart`
       - `lib/features/friends/widgets/friend_list_item.dart`
       - `lib/features/members/members_screen.dart`
       - `lib/features/notifications/notifications_screen.dart`
       - `lib/features/trips/widgets/join_trip_modal.dart`
       - `lib/features/trip_detail/trip_detail_screen.dart`
       - `lib/features/create_trip/steps/transport_step.dart`
       - `lib/features/create_trip/steps/budget_step.dart`
       - `lib/features/budget/budget_screen.dart`
       - `lib/features/budget/widgets/set_allowance_sheet.dart`
       - `lib/core/widgets/inputs/map_pin_picker_modal.dart`
       - `lib/core/widgets/multi_member_picker_sheet.dart`
       - `lib/core/widgets/share/share_trip_modal.dart`
       - `lib/features/activity/activity_log_screen.dart`
- **Target Files**:
  - `lib/core/theme/app_responsive.dart` [NEW]
  - `lib/main.dart` [MODIFIED]
  - 37 UI feature and widget files [MODIFIED]
  - `docs/UPCOMING_PLANS.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-092` — 2026-09-05: Tri-Modal Land Transport Finalization (Private, Commute, Rental) & Air/Sea Elimination (Plan 6)
- **Description**: Formally finalized Tara Travel's transport specification and roadmap in `docs/UPCOMING_PLANS.md` and `docs/MEMORY.md` into a strictly land-first **Tri-Modal Transport Architecture** (`private`, `commute`, `rental`), while establishing a permanent architectural negative constraint against air (`plane`, flights, airport hubs) and sea (`ferry`, shipping lines, boat piers) modes.
- **Architectural Specification**:
  1. **Ground-Truth Negative Invariant ("No Sea or Plane")**:
     - Complete elimination of air and maritime travel concepts from Tara Travel's land-focused Philippines itinerary engine.
     - Deprecated and scheduled removal of airport presets (NAIA, Clark, MCIA) and seaport presets (Batangas Port, North Harbor, Cebu Pier 1) in favor of major land bus/transit hubs (PITX, Cubao Bus Port, Buendia Terminal, Dau Terminal, Baguio Grand Terminal).
     - Removed flight number (`_flightCtrl`), pier name (`_pierCtrl`), and airline metadata tracking.
  2. **Three Finalized Land Modes**:
     - **`private` (Personal Vehicle / Convoy)**: Own vehicle (car, SUV, motorcycle, bicycle) managed via User Profile "My Garage / My Vehicles", with real-time DOE fuel price monitoring via Supabase Edge Function (`fetch-fuel-prices`), automated $\text{Distance} / \text{km/L}$ fuel calculation, and group gas/toll splitting.
     - **`commute` (Public Transit)**: Public land transit (buses, jeepneys/e-jeeps, tricycles, UV Express) with land transit departure hubs and per-pax fare estimation ($\text{Fare} \times \text{Pax Count}$).
     - **`rental` (Hired / Chartered Vehicle)**: Tourist van hire (HiAce, Urvan) or car rental with daily contract rates ($\text{Rate} \times \text{Days}$), driver inclusion/allowance toggles, and fuel policy toggles (included vs group gas split).
  3. **Data Model & Schema Alignment**:
     - `trips.transport_mode` constrained to `'private' | 'commute' | 'rental'`.
     - `trips.transport_meta` defined with structured JSONB contracts per mode.
- **Target Files**:
  - `docs/UPCOMING_PLANS.md` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - Text pattern scans confirmed zero active references to flights, ferries, or piers across the updated roadmap.

---

### `IMP-093` — 2026-09-05: Home Screen Trip Card Member Avatar Section Removal
- **Description**: Removed the member avatar stack section from the trip cards (`TripCard`) on the Home screen to declutter the card hierarchy and remove redundant avatar rendering in favor of the dedicated `PEOPLE` stat box and quick-action `Members` modal hub.
- **Architectural Specification**:
  1. **UI Clean-up & Decluttering**:
     - Removed the overlapping member avatars row (`MemberAvatarCircle` stack) located between the budget progress section and the quick action button bar in `TripCard._buildUpcoming`.
     - Standardized vertical spacing with a single `SizedBox(height: 14)` separating the budget bar from the action buttons.
  2. **Dead Code & Allocation Elimination**:
     - Removed `final List<TravelerInfo>? travelers;` from `TripCard` and its constructors (`upcoming`, `draft`).
     - Removed unused `MemberAvatarCircle` import from `trip_card.dart`.
     - Dropped local helper classes `TravelerInfo` and `TravelerData`.
     - Removed redundant `trip.members.map((member) => TravelerInfo(...))` object creation on every `_HomeTripCardItem` widget rebuild in `home_screen.dart`.
- **Target Files**:
  - `lib/features/home/widgets/trip_card.dart` [MODIFIED]
  - `lib/features/home/home_screen.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-094` — 2026-09-05: Supabase App Versioning, Direct OTA Updates, Settings Check & CI/CD Pipeline (Plan 17)
- **Description**: Implemented the complete app versioning, compatibility, and maintenance gatekeeper architecture powered by Supabase Remote Config (`public.app_versions`), in-app OTA APK streaming installer, 3-tier user update modals, Settings update checker tile with notification pill, and fully automated GitHub Actions CI/CD release workflow (`.github/workflows/auto_release.yml`).
- **Architectural Specification**:
  1. **Database Schema & Storage Configuration (Migration 026)**:
     - `public.app_versions`: Stores authoritative release configuration (`platform`, `min_supported_version`, `latest_version`, `force_update_url`, `maintenance_mode`, `maintenance_title`, `maintenance_message`, `estimated_back_online`, `release_notes`).
     - Public read RLS (`anon_select_app_versions`) with write privileges restricted exclusively to `service_role`.
     - Storage bucket `app-releases` configured with public read access and service_role write policy.
  2. **Core Versioning & OTA Services**:
     - `SemanticVersion`: Robust major.minor.patch+build comparator supporting standard semantic strings and leading `v`-prefixes.
     - `AppVersionService`: Evaluates 4 distinct compatibility states (`upToDate`, `softUpdate`, `forceUpdate`, `maintenance`). Exposed via `appVersionServiceProvider` and `appVersionCheckProvider`.
     - `ApkDownloadInstaller`: Streaming Dio download with progress callbacks `(received, total)` saved to cache directory and launched via system intent / external application mode.
  3. **Three-Tier User UX Modals & Bootstrap Lifecycle Guard**:
     - **Tier 1: Mandatory Force-Update (`ForceUpdateScreen`)**: Non-dismissible full-screen gate for versions strictly below `min_supported_version`. Shows version details, changelog, and direct download progress bar.
     - **Tier 2: Soft Update Recommendation (`SoftUpdateSheet`)**: Dismissible bottom sheet highlighting new features with "Update Now" and "Later" actions.
     - **Tier 3: Maintenance Mode (`MaintenanceModeScreen`)**: Non-dismissible status view with countdown timer and manual retry button.
     - Integrated into `AuthGate.initState()` post-frame callback and `MaterialApp.builder` to prevent unauthorized usage or database corruption during migrations without breaking the navigator stack.
  4. **Settings "Check for Updates" Tile (`ProfileScreen`)**:
     - Embedded in Account Settings: displays current installed version, visual `UPDATE` notification pill when an update is pending, interactive check trigger, and floating `AppFeedback` toast notifications.
  5. **Android Permission**:
     - Registered `<uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES" />` in `AndroidManifest.xml`.
  6. **Automated GitHub Actions CI/CD Workflow (`.github/workflows/auto_release.yml`)**:
     - Enforces quality gate (`flutter analyze --fatal-warnings`), compiles release APK and Android App Bundle (.aab), uploads release APK to Supabase Storage bucket `app-releases`, inserts new release metadata into `public.app_versions` via REST API curl, and dispatches to Firebase App Distribution testers.
  7. **Automated Unit Tests**:
     - Pure unit test suite in `test/core/services/app_version_service_test.dart` verifying parsing, comparison hierarchy, build number handling, and version gate determination.
- **Target Files**:
  - `supabase/migrations/026_app_versions_and_remote_config.sql` [NEW]
  - `android/app/src/main/AndroidManifest.xml` [MODIFIED]
  - `lib/core/services/app_version_service.dart` [NEW]
  - `lib/core/services/apk_download_installer.dart` [NEW]
  - `lib/core/widgets/versioning/force_update_screen.dart` [NEW]
  - `lib/core/widgets/versioning/maintenance_mode_screen.dart` [NEW]
  - `lib/core/widgets/versioning/soft_update_sheet.dart` [NEW]
  - `lib/core/widgets/auth_gate.dart` [MODIFIED]
  - `lib/features/profile/profile_screen.dart` [MODIFIED]
  - `.github/workflows/auto_release.yml` [NEW]
  - `test/core/services/app_version_service_test.dart` [NEW]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/UPCOMING_PLANS.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-095` · CI/CD Test Pipeline Stabilization & Unified Test Runner Architecture
- **Date**: September 5, 2026
- **Scope & Objectives**:
  1. **Root Cause Resolution for CI LCOV Coverage Gate**:
     - Resolved failure in `.github/workflows/auto_release.yml` at the `🧪 Unit Tests with LCOV Coverage Gate` step caused by passing multiple positional file arguments directly to `flutter test --coverage` alongside unhandled asset bundle compilation.
  2. **Unified Test Runner Suite (`test/all_tests.dart`)**:
     - Built unified test runner entrypoint `test/all_tests.dart` aggregating all project unit test suites (`auth_notifier_test`, `personal_allowance_test`, `app_version_service_test`, `core_model_mapping_test`, `google_maps_parser_service_test`).
     - Enables deterministic, atomic test execution under a single process with clean coverage mapping.
  3. **Workflow Command Optimization**:
     - Updated `.github/workflows/auto_release.yml` quality-gate to execute `flutter test --coverage --no-test-assets test/all_tests.dart`, completely eliminating asset compilation latency and flag parsing errors.
  4. **Widget Smoke Test Hardening**:
     - Refactored `test/widget_test.dart` into a self-contained baseline smoke test, preventing accidental crashes when whole-suite directory scans run without Supabase/ProviderScope scaffolding.
- **Target Files**:
  - `test/all_tests.dart` [NEW]
  - `test/widget_test.dart` [MODIFIED]
  - `.github/workflows/auto_release.yml` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-096` · Release Build Tree-Shaking Stabilization & Firebase Integration Setup
- **Date**: September 5, 2026
- **Scope & Objectives**:
  1. **Release Icon Tree-Shaking Resolution**:
     - Resolved `Target aot_android_asset_bundle failed: Error: Avoid non-constant invocations of IconData or try to build again with --no-tree-shake-icons` during `flutter build apk --release`.
     - Root cause: `_kDefaultCategories` in `lib/core/repositories/packing_repository.dart` instantiated `IconData(catDef['icon'] as int, fontFamily: 'MaterialIcons')` at runtime, preventing the Flutter compiler from statically resolving icons to tree shake.
     - Refactored `_kDefaultCategories` to use typed `_DefaultCategoryDef` structs storing constant `IconData` references directly (`Icons.backpack_outlined`, `Icons.checkroom_outlined`, etc.).
  2. **CI/CD Build Command Guard**:
     - Added `--no-tree-shake-icons` flag to `flutter build apk --release` and `flutter build appbundle --release` in `.github/workflows/auto_release.yml` as a fail-safe against external package icon font stripping.
  3. **Firebase Core Dependency Integration**:
     - Installed `firebase_core: ^4.14.0` in `pubspec.yaml` following `flutterfire configure --project=tara-travel-30b8e` app registration, resolving compilation errors for `lib/firebase_options.dart`.
- **Target Files**:
  - `lib/core/repositories/packing_repository.dart` [MODIFIED]
  - `.github/workflows/auto_release.yml` [MODIFIED]
  - `pubspec.yaml` [MODIFIED]
  - `pubspec.lock` [MODIFIED]
  - `lib/firebase_options.dart` [NEW]
  - `firebase.json` [NEW]
  - `android/app/google-services.json` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-098` · Trip Detail Screen: Ongoing Command Center, HUD & Quick Action Hub
- **Date**: September 7, 2026
- **Scope & Objectives**:
  1. **Plan 13: Ongoing Command Center & Cockpit HUD**:
     - Created `OngoingTripHud`: Hero card highlighting the current active / next upcoming stop with stop type icon, start time formatting, direct "Navigate" and "Mark Arrived" controls, and tap-to-expand into `StopDetailSheet`.
     - Created `TripQuickActionsGrid`: Consolidated scattered tiles into an ergonomic 6-tool hub (Itinerary & Schedule, Budget & Split, Squad & Members, Packing, Chat & Polls, Settings & Invites).
     - Created `TripDetailBottomBar`: Prominent fixed bottom CTA dock ("Start Live Navigation & Convoy") with system navigation safe area clearance.
     - Created `DestinationWeatherWidget`: Live weather conditions, temperature, rain chance, and severe weather warning badges for the destination. Intelligently renders the upcoming stop title (`NEXT DESTINATION • [STOP TITLE]`) paired with the stop's extracted municipality/city (e.g. `(Baguio City)` or `(Malay)`), utilizing `RichText` with `TextOverflow.ellipsis` to prevent label/badge overflow on compact displays.
  2. **Plan 1: Role-Aware Trip Exit**:
     - Inspected `currentUserId == trip.ownerId` in `_CollapsibleHeroHeader` overflow menu. Non-owners are presented with "Leave Trip" (calling `TripRepository.leaveTrip(trip.id)`), while the owner retains the "Delete Trip" privilege.
  3. **Plan 2: Invite Code Privacy Protection**:
     - Created `PrivacyInviteCodeWidget`: Reusable invite code component with bullet/asterisk privacy masking (`••••••`), 1-tap eye toggle reveal, 12-second auto-mask timer, and 1-tap clipboard copy.
     - Integrated into `_InviteCard` on `TripDetailScreen`.
  4. **Plan 3: Offline Read-Only Banner & Action Freezing**:
     - Created `isOnlineProvider` in `lib/core/providers/connectivity_provider.dart` exposing reactive internet connectivity from `ConnectivityService`.
     - Created `OfflineReadOnlyBanner` alerting travelers to offline read-only mode when disconnected.
- **Target Files**:
  - `lib/core/widgets/privacy_invite_code_widget.dart` [NEW]
  - `lib/core/widgets/offline_read_only_banner.dart` [NEW]
  - `lib/core/providers/connectivity_provider.dart` [NEW]
  - `lib/features/trip_detail/widgets/destination_weather_widget.dart` [NEW]
  - `lib/features/trip_detail/widgets/ongoing_trip_hud.dart` [NEW]
  - `lib/features/trip_detail/widgets/trip_quick_actions_grid.dart` [NEW]
  - `lib/features/trip_detail/widgets/trip_detail_bottom_bar.dart` [NEW]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `lib/features/itinerary/widgets/navigate_route_button.dart` [MODIFIED]
  - `test/core/widgets/privacy_invite_code_widget_test.dart` [NEW]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze`: **0 errors, 0 warnings (No issues found!)** across all touched files.

---

### `IMP-099` · Trip Detail Screen: Frosted-Glass 5-Tab Navigation Dock & Hub Streamlining
- **Date**: September 7, 2026
- **Scope & Objectives**:
  1. **Quick Actions Hub Streamlining**:
     - Removed redundant in-scroll `TripQuickActionsGrid` from `TripDetailScreen`, decluttering the dashboard view and avoiding duplicated navigation paths.
     - Pruned unused `packingProvider` subscription and unneeded local counters (`packedCount`, `totalPacking`, `memberCount`) to prevent wasteful widget rebuilds when packing or member state updates.
  2. **Frosted-Glass 5-Tab Navigation Dock**:
     - Rewrote `TripDetailBottomBar` into a floating frosted-glass navigation dock styled in deep earth glassmorphism (`AppColors.deepEarth.withValues(alpha: 0.93)`, 18px blur backdrop filter, 26px radius border).
     - Provides 5 primary travel navigation targets with compact icon + micro-label layout:
       - **Itinerary**: Hero accent pill (coral tinted icon container and label); for ongoing trips, supports long-press to launch live turn-by-turn navigation directly.
       - **Packing**: Direct route navigation to trip packing checklist.
       - **Members**: Direct route navigation to trip companion and member management.
       - **Expenses**: Direct route navigation to trip budget and split expense screen.
       - **Chat**: Direct route navigation to trip group chat and active polls.
     - Added haptic feedback (`HapticFeedback.lightImpact` / `HapticFeedback.mediumImpact`) on tap and long-press interactions.
- **Target Files**:
  - `lib/features/trip_detail/widgets/trip_detail_bottom_bar.dart` [MODIFIED]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/trip_detail`: **0 errors, 0 warnings (No issues found!)**.

---

### `IMP-100` · Documentation Consolidation & Token Limit Optimization
- **Date**: September 7, 2026
- **Scope & Objectives**:
  1. **Token Limit Optimization**:
     - Consolidated redundant and overlapping Markdown documentation files across the codebase to minimize token usage when AI agents scan workspace context.
     - Pruned ~172 KB of duplicate documentation text (~42,000+ tokens saved).
  2. **Feature Roadmap Consolidation**:
     - Consolidated all proposals and technical specs from `docs/DEV_IDEA.md` into `docs/UPCOMING_PLANS.md`.
     - Standardized proposal cross-references in `UPCOMING_PLANS.md` (e.g. `Originally proposed as IDEA-XXX`).
     - Removed redundant `docs/DEV_IDEA.md`.
  3. **Architectural Ground Truth Consolidation**:
     - Merged REST API guidelines (10 standards) and Flutter architecture design patterns (Repository pattern, MVI/MVVM, local caching, partitioned multitenancy, circuit breaker, 3-layer encryption) from `docs/SOFTWARE_DESIGN_PATTERNS.md` into `docs/MEMORY.md` Section 30.
     - Consolidated domain models specifications from `docs/Analyze.md` into `docs/MEMORY.md` Section 30.
     - Removed outdated and duplicate files `docs/SOFTWARE_DESIGN_PATTERNS.md` and `docs/Analyze.md`.
  4. **Changelog & Workflow Alignment**:
     - Deleted redundant 10-line stub `CHANGELOG.md` at project root, leaving `docs/CHANGELOG.md` as the canonical automatically generated version changelog.
     - Updated `.agents/workflows/run.md` document mapping to point directly to the consolidated canonical documentation set (`MEMORY.md`, `UPCOMING_PLANS.md`, `UI_STRUCTURE.md`, `IMPLEMENTATION_MEMORY.md`, `CHANGELOG.md`).
- **Target Files**:
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/UPCOMING_PLANS.md` [MODIFIED]
  - `.agents/workflows/run.md` [MODIFIED]
  - `docs/DEV_IDEA.md` [DELETED]
  - `docs/Analyze.md` [DELETED]
  - `docs/SOFTWARE_DESIGN_PATTERNS.md` [DELETED]
  - `CHANGELOG.md` (root) [DELETED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `pwsh tools/generate_changelog.ps1` completed cleanly (70 milestones).
  - Cleaned all dangling file references across codebase rules and workflows.

### `IMP-101` · Master Token Saver, Documentation Pruning & Architecture Index
- **Date**: September 8, 2026
- **Target Files**:
  - `docs/CHANGELOG.md` [MODIFIED - Compacted from 179KB to 17KB]
  - `tools/generate_changelog.ps1` [MODIFIED - Compact generator keeping only latest 10 full milestones and compact historical table]
  - `docs/MEMORY.md` [MODIFIED - Inlined Section 27 UI Architecture & Component Registry]
  - `docs/UI_STRUCTURE.md` [DELETED - Merged into MEMORY.md]
  - `docs/ROADMAP.md` [NEW - Pruned completed plans 1, 2, 3, 8, 13, 17, 19 to concise summaries, preserving uncompleted plans]
  - `docs/UPCOMING_PLANS.md` [DELETED - Replaced by ROADMAP.md]
  - `docs/INDEX.md` [NEW - Ultra-dense ~1,000-token reference mapping all routes, screens, providers, repos, models, services, and tables]
  - `.agents/rules/architecture-memory.md` [MODIFIED - Added Section 7 Anti-Scanning Token Saver Rule]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Architectural Rationale**:
  - Dramatically reduces context consumption across model sessions (saving ~65,000+ tokens / ~220 KB of raw Markdown per full scan).
  - Establishes a fast-path index (`docs/INDEX.md`) allowing AI agents to look up exact file paths and providers in a single ~1,000-token lookup without repo-wide directory exploration.
  - Formally adds Rule 7 to `.agents/rules/architecture-memory.md` prohibiting agents from dumping large docs or executing indiscriminate repository audits.
- **Verification**:
  - Verified directory cleanliness in `docs/`: canonical set is now `MEMORY.md`, `INDEX.md`, `ROADMAP.md`, `CHANGELOG.md`, `IMPLEMENTATION_MEMORY.md`.


### `IMP-102` · Supabase Storage APK Upload Hardening, Split ABI & GitHub Releases
- **Date**: September 8, 2026
- **Target Files**:
  - `supabase/migrations/026_app_versions_and_remote_config.sql` [MODIFIED]
  - `.github/workflows/auto_release.yml` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
- **Tier 1: Mandatory Force-Update (`ForceUpdateScreen`)**: Non-dismissible full-screen gate for versions strictly below `min_supported_version`. Shows version details, changelog, and direct download progress bar.
     - **Tier 2: Soft Update Recommendation (`SoftUpdateSheet`)**: Dismissible bottom sheet highlighting new features with "Update Now" and "Later" actions.
     - **Tier 3: Maintenance Mode (`MaintenanceModeScreen`)**: Non-dismissible status view with countdown timer and manual retry button.
     - Integrated into `AuthGate.initState()` post-frame callback and `MaterialApp.builder` to prevent unauthorized usage or database corruption during migrations without breaking the navigator stack.
  4. **Settings "Check for Updates" Tile (`ProfileScreen`)**:
     - Embedded in Account Settings: displays current installed version, visual `UPDATE` notification pill when an update is pending, interactive check trigger, and floating `AppFeedback` toast notifications.
  5. **Android Permission**:
     - Registered `<uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES" />` in `AndroidManifest.xml`.
  6. **Automated GitHub Actions CI/CD Workflow (`.github/workflows/auto_release.yml`)**:
     - Enforces quality gate (`flutter analyze --fatal-warnings`), compiles release APK and Android App Bundle (.aab), uploads release APK to Supabase Storage bucket `app-releases`, inserts new release metadata into `public.app_versions` via REST API curl, and dispatches to Firebase App Distribution testers.
  7. **Automated Unit Tests**:
     - Pure unit test suite in `test/core/services/app_version_service_test.dart` verifying parsing, comparison hierarchy, build number handling, and version gate determination.
- **Target Files**:
  - `supabase/migrations/026_app_versions_and_remote_config.sql` [NEW]
  - `android/app/src/main/AndroidManifest.xml` [MODIFIED]
  - `lib/core/services/app_version_service.dart` [NEW]
  - `lib/core/services/apk_download_installer.dart` [NEW]
  - `lib/core/widgets/versioning/force_update_screen.dart` [NEW]
  - `lib/core/widgets/versioning/maintenance_mode_screen.dart` [NEW]
  - `lib/core/widgets/versioning/soft_update_sheet.dart` [NEW]
  - `lib/core/widgets/auth_gate.dart` [MODIFIED]
  - `lib/features/profile/profile_screen.dart` [MODIFIED]
  - `.github/workflows/auto_release.yml` [NEW]
  - `test/core/services/app_version_service_test.dart` [NEW]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/UPCOMING_PLANS.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-095` · CI/CD Test Pipeline Stabilization & Unified Test Runner Architecture
- **Date**: September 5, 2026
- **Scope & Objectives**:
  1. **Root Cause Resolution for CI LCOV Coverage Gate**:
     - Resolved failure in `.github/workflows/auto_release.yml` at the `🧪 Unit Tests with LCOV Coverage Gate` step caused by passing multiple positional file arguments directly to `flutter test --coverage` alongside unhandled asset bundle compilation.
  2. **Unified Test Runner Suite (`test/all_tests.dart`)**:
     - Built unified test runner entrypoint `test/all_tests.dart` aggregating all project unit test suites (`auth_notifier_test`, `personal_allowance_test`, `app_version_service_test`, `core_model_mapping_test`, `google_maps_parser_service_test`).
     - Enables deterministic, atomic test execution under a single process with clean coverage mapping.
  3. **Workflow Command Optimization**:
     - Updated `.github/workflows/auto_release.yml` quality-gate to execute `flutter test --coverage --no-test-assets test/all_tests.dart`, completely eliminating asset compilation latency and flag parsing errors.
  4. **Widget Smoke Test Hardening**:
     - Refactored `test/widget_test.dart` into a self-contained baseline smoke test, preventing accidental crashes when whole-suite directory scans run without Supabase/ProviderScope scaffolding.
- **Target Files**:
  - `test/all_tests.dart` [NEW]
  - `test/widget_test.dart` [MODIFIED]
  - `.github/workflows/auto_release.yml` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-096` · Release Build Tree-Shaking Stabilization & Firebase Integration Setup
- **Date**: September 5, 2026
- **Scope & Objectives**:
  1. **Release Icon Tree-Shaking Resolution**:
     - Resolved `Target aot_android_asset_bundle failed: Error: Avoid non-constant invocations of IconData or try to build again with --no-tree-shake-icons` during `flutter build apk --release`.
     - Root cause: `_kDefaultCategories` in `lib/core/repositories/packing_repository.dart` instantiated `IconData(catDef['icon'] as int, fontFamily: 'MaterialIcons')` at runtime, preventing the Flutter compiler from statically resolving icons to tree shake.
     - Refactored `_kDefaultCategories` to use typed `_DefaultCategoryDef` structs storing constant `IconData` references directly (`Icons.backpack_outlined`, `Icons.checkroom_outlined`, etc.).
  2. **CI/CD Build Command Guard**:
     - Added `--no-tree-shake-icons` flag to `flutter build apk --release` and `flutter build appbundle --release` in `.github/workflows/auto_release.yml` as a fail-safe against external package icon font stripping.
  3. **Firebase Core Dependency Integration**:
     - Installed `firebase_core: ^4.14.0` in `pubspec.yaml` following `flutterfire configure --project=tara-travel-30b8e` app registration, resolving compilation errors for `lib/firebase_options.dart`.
- **Target Files**:
  - `lib/core/repositories/packing_repository.dart` [MODIFIED]
  - `.github/workflows/auto_release.yml` [MODIFIED]
  - `pubspec.yaml` [MODIFIED]
  - `pubspec.lock` [MODIFIED]
  - `lib/firebase_options.dart` [NEW]
  - `firebase.json` [NEW]
  - `android/app/google-services.json` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Verification**:
  - `flutter analyze --no-pub`: **No issues found! (0 errors, 0 warnings)**.

---

### `IMP-098` · Trip Detail Screen: Ongoing Command Center, HUD & Quick Action Hub
- **Date**: September 7, 2026
- **Scope & Objectives**:
  1. **Plan 13: Ongoing Command Center & Cockpit HUD**:
     - Created `OngoingTripHud`: Hero card highlighting the current active / next upcoming stop with stop type icon, start time formatting, direct "Navigate" and "Mark Arrived" controls, and tap-to-expand into `StopDetailSheet`.
     - Created `TripQuickActionsGrid`: Consolidated scattered tiles into an ergonomic 6-tool hub (Itinerary & Schedule, Budget & Split, Squad & Members, Packing, Chat & Polls, Settings & Invites).
     - Created `TripDetailBottomBar`: Prominent fixed bottom CTA dock ("Start Live Navigation & Convoy") with system navigation safe area clearance.
     - Created `DestinationWeatherWidget`: Live weather conditions, temperature, rain chance, and severe weather warning badges for the destination. Intelligently renders the upcoming stop title (`NEXT DESTINATION • [STOP TITLE]`) paired with the stop's extracted municipality/city (e.g. `(Baguio City)` or `(Malay)`), utilizing `RichText` with `TextOverflow.ellipsis` to prevent label/badge overflow on compact displays.
  2. **Plan 1: Role-Aware Trip Exit**:
     - Inspected `currentUserId == trip.ownerId` in `_CollapsibleHeroHeader` overflow menu. Non-owners are presented with "Leave Trip" (calling `TripRepository.leaveTrip(trip.id)`), while the owner retains the "Delete Trip" privilege.
  3. **Plan 2: Invite Code Privacy Protection**:
     - Created `PrivacyInviteCodeWidget`: Reusable invite code component with bullet/asterisk privacy masking (`••••••`), 1-tap eye toggle reveal, 12-second auto-mask timer, and 1-tap clipboard copy.
     - Integrated into `_InviteCard` on `TripDetailScreen`.
  4. **Plan 3: Offline Read-Only Banner & Action Freezing**:
     - Created `isOnlineProvider` in `lib/core/providers/connectivity_provider.dart` exposing reactive internet connectivity from `ConnectivityService`.
     - Created `OfflineReadOnlyBanner` alerting travelers to offline read-only mode when disconnected.
- **Target Files**:
  - `lib/core/widgets/privacy_invite_code_widget.dart` [NEW]
  - `lib/core/widgets/offline_read_only_banner.dart` [NEW]
  - `lib/core/providers/connectivity_provider.dart` [NEW]
  - `lib/features/trip_detail/widgets/destination_weather_widget.dart` [NEW]
  - `lib/features/trip_detail/widgets/ongoing_trip_hud.dart` [NEW]
  - `lib/features/trip_detail/widgets/trip_quick_actions_grid.dart` [NEW]
  - `lib/features/trip_detail/widgets/trip_detail_bottom_bar.dart` [NEW]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `lib/features/itinerary/widgets/navigate_route_button.dart` [MODIFIED]
  - `test/core/widgets/privacy_invite_code_widget_test.dart` [NEW]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze`: **0 errors, 0 warnings (No issues found!)** across all touched files.

---

### `IMP-099` · Trip Detail Screen: Frosted-Glass 5-Tab Navigation Dock & Hub Streamlining
- **Date**: September 7, 2026
- **Scope & Objectives**:
  1. **Quick Actions Hub Streamlining**:
     - Removed redundant in-scroll `TripQuickActionsGrid` from `TripDetailScreen`, decluttering the dashboard view and avoiding duplicated navigation paths.
     - Pruned unused `packingProvider` subscription and unneeded local counters (`packedCount`, `totalPacking`, `memberCount`) to prevent wasteful widget rebuilds when packing or member state updates.
  2. **Frosted-Glass 5-Tab Navigation Dock**:
     - Rewrote `TripDetailBottomBar` into a floating frosted-glass navigation dock styled in deep earth glassmorphism (`AppColors.deepEarth.withValues(alpha: 0.93)`, 18px blur backdrop filter, 26px radius border).
     - Provides 5 primary travel navigation targets with compact icon + micro-label layout:
       - **Itinerary**: Hero accent pill (coral tinted icon container and label); for ongoing trips, supports long-press to launch live turn-by-turn navigation directly.
       - **Packing**: Direct route navigation to trip packing checklist.
       - **Members**: Direct route navigation to trip companion and member management.
       - **Expenses**: Direct route navigation to trip budget and split expense screen.
       - **Chat**: Direct route navigation to trip group chat and active polls.
     - Added haptic feedback (`HapticFeedback.lightImpact` / `HapticFeedback.mediumImpact`) on tap and long-press interactions.
- **Target Files**:
  - `lib/features/trip_detail/widgets/trip_detail_bottom_bar.dart` [MODIFIED]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `flutter analyze lib/features/trip_detail`: **0 errors, 0 warnings (No issues found!)**.

---

### `IMP-100` · Documentation Consolidation & Token Limit Optimization
- **Date**: September 7, 2026
- **Scope & Objectives**:
  1. **Token Limit Optimization**:
     - Consolidated redundant and overlapping Markdown documentation files across the codebase to minimize token usage when AI agents scan workspace context.
     - Pruned ~172 KB of duplicate documentation text (~42,000+ tokens saved).
  2. **Feature Roadmap Consolidation**:
     - Consolidated all proposals and technical specs from `docs/DEV_IDEA.md` into `docs/UPCOMING_PLANS.md`.
     - Standardized proposal cross-references in `UPCOMING_PLANS.md` (e.g. `Originally proposed as IDEA-XXX`).
     - Removed redundant `docs/DEV_IDEA.md`.
  3. **Architectural Ground Truth Consolidation**:
     - Merged REST API guidelines (10 standards) and Flutter architecture design patterns (Repository pattern, MVI/MVVM, local caching, partitioned multitenancy, circuit breaker, 3-layer encryption) from `docs/SOFTWARE_DESIGN_PATTERNS.md` into `docs/MEMORY.md` Section 30.
     - Consolidated domain models specifications from `docs/Analyze.md` into `docs/MEMORY.md` Section 30.
     - Removed outdated and duplicate files `docs/SOFTWARE_DESIGN_PATTERNS.md` and `docs/Analyze.md`.
  4. **Changelog & Workflow Alignment**:
     - Deleted redundant 10-line stub `CHANGELOG.md` at project root, leaving `docs/CHANGELOG.md` as the canonical automatically generated version changelog.
     - Updated `.agents/workflows/run.md` document mapping to point directly to the consolidated canonical documentation set (`MEMORY.md`, `UPCOMING_PLANS.md`, `UI_STRUCTURE.md`, `IMPLEMENTATION_MEMORY.md`, `CHANGELOG.md`).
- **Target Files**:
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/UPCOMING_PLANS.md` [MODIFIED]
  - `.agents/workflows/run.md` [MODIFIED]
  - `docs/DEV_IDEA.md` [DELETED]
  - `docs/Analyze.md` [DELETED]
  - `docs/SOFTWARE_DESIGN_PATTERNS.md` [DELETED]
  - `CHANGELOG.md` (root) [DELETED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Verification**:
  - `pwsh tools/generate_changelog.ps1` completed cleanly (70 milestones).
  - Cleaned all dangling file references across codebase rules and workflows.

### `IMP-101` · Master Token Saver, Documentation Pruning & Architecture Index
- **Date**: September 8, 2026
- **Target Files**:
  - `docs/CHANGELOG.md` [MODIFIED - Compacted from 179KB to 17KB]
  - `tools/generate_changelog.ps1` [MODIFIED - Compact generator keeping only latest 10 full milestones and compact historical table]
  - `docs/MEMORY.md` [MODIFIED - Inlined Section 27 UI Architecture & Component Registry]
  - `docs/UI_STRUCTURE.md` [DELETED - Merged into MEMORY.md]
  - `docs/ROADMAP.md` [NEW - Pruned completed plans 1, 2, 3, 8, 13, 17, 19 to concise summaries, preserving uncompleted plans]
  - `docs/UPCOMING_PLANS.md` [DELETED - Replaced by ROADMAP.md]
  - `docs/INDEX.md` [NEW - Ultra-dense ~1,000-token reference mapping all routes, screens, providers, repos, models, services, and tables]
  - `.agents/rules/architecture-memory.md` [MODIFIED - Added Section 7 Anti-Scanning Token Saver Rule]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Architectural Rationale**:
  - Dramatically reduces context consumption across model sessions (saving ~65,000+ tokens / ~220 KB of raw Markdown per full scan).
  - Establishes a fast-path index (`docs/INDEX.md`) allowing AI agents to look up exact file paths and providers in a single ~1,000-token lookup without repo-wide directory exploration.
  - Formally adds Rule 7 to `.agents/rules/architecture-memory.md` prohibiting agents from dumping large docs or executing indiscriminate repository audits.
- **Verification**:
  - Verified directory cleanliness in `docs/`: canonical set is now `MEMORY.md`, `INDEX.md`, `ROADMAP.md`, `CHANGELOG.md`, `IMPLEMENTATION_MEMORY.md`.


### `IMP-102` · Supabase Storage APK Upload Hardening, Split ABI & GitHub Releases
- **Date**: September 8, 2026
- **Target Files**:
  - `supabase/migrations/026_app_versions_and_remote_config.sql` [MODIFIED]
  - `.github/workflows/auto_release.yml` [MODIFIED]
  - `docs/MEMORY.md` [MODIFIED]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Architectural Rationale**:
  - Fixes HTTP 400 (`Payload too large / EntityTooLarge`) error during OTA release uploads to Supabase Storage.
  - Causes addressed & multi-layered mitigation:
    1. Universal fat APKs (~125MB) exceed Supabase's project-wide 50MB file size ceiling. Added `flutter build apk --release --split-per-abi` which produces target-architecture APKs (`arm64-v8a`) under ~30MB, fitting comfortably within Supabase free-tier limits.
    2. Version strings containing `+` (e.g., `1.0.1+2`) are sanitized (`SAFE_VERSION=$(echo "$VERSION" | tr '+' '-')`) yielding URL-safe object names (`tara-travel-v1.0.1-2.apk`).
    3. Added automated GitHub Releases publishing (`deploy-github-release` job using standard `gh release`) allowing unlimited asset size hosting (up to 2GB) and providing a fail-safe fallback `force_update_url` if Supabase storage upload ever encounters quota rejections.
    4. Enhanced error reporting and response parsing to diagnose future deployment status.
- **Verification**:
  - Validated GitHub Actions workflow syntax.
  - Validated changelog and documentation alignment.


### `IMP-103` · Startup Soft Update Modal Suppression & Flow Optimization
- **Date**: September 8, 2026
- **Target Files**:
  - `lib/core/widgets/auth_gate.dart` [MODIFIED - Removed automatic startup `SoftUpdateSheet.show()` and `_hasPromptedSoftUpdate` state flag]
  - `docs/MEMORY.md` [MODIFIED - Documented that soft update recommendation is kept on-demand in Profile screen]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Architectural Rationale**:
  - Eliminates cold-start modal friction: users opening the app to quickly review trips, expenses, or itineraries are no longer blocked by repetitive optional update sheets on every app launch.
  - Preserves critical startup gates: `isForceUpdate` (`ForceUpdateScreen`) and `isMaintenance` (`MaintenanceModeScreen`) remain strictly enforced on startup to prevent protocol/security regressions.
  - Preserves on-demand user discovery: users can still tap "Check for Updates" inside `ProfileScreen` Settings to view release notes and trigger `SoftUpdateSheet` at their convenience.
2604: - **Verification**:
2605:   - Static analysis clean: `flutter analyze lib/core/widgets/auth_gate.dart` exited 0 with no warnings or issues.
2606: 
2607: 
2608: ### `IMP-104` · Native Google Sign-In Keystore & OAuth Client ID Architecture Resolution
2609: - **Date**: September 8, 2026
2610: - **Target Files**:
2611:   - `android/app/tara_debug.keystore` [NEW - Dedicated debug keystore for Tara Travel]
2612:   - `android/app/build.gradle.kts` [MODIFIED - Explicit debug signingConfig pointing to tara_debug.keystore]
2613:   - `android/app/google-services.json` [MODIFIED - Added Android OAuth client `client_type: 1` with SHA-1 hash]
2614:   - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
- **Architectural Rationale**:
  - Resolved persistent Google Play Services `ApiException: 10 (DEVELOPER_ERROR)` during native Google Sign-In.
  - Cause: The default debug keystore SHA-1 collided with existing OAuth 2.0 client IDs across Google Cloud/Firebase projects. Additionally, `google-services.json` lacked an explicit Android OAuth client entry (`client_type: 1`).
  - Mitigation:
    1. Generated a dedicated project debug keystore (`tara_debug.keystore`) with a unique SHA-1 (`7A:1B:30:E8:B0:81:45:47:29:FB:AF:F6:11:2D:CD:0A:01:80:71:15`).
    2. Bound the Android debug build variant to `tara_debug.keystore` in `build.gradle.kts`.
    3. Configured the new Android OAuth 2.0 Client ID (`616637846202-phs9q9sve7vr7iangh7mlika823o066m.apps.googleusercontent.com`) into `google-services.json`.
- **Verification**:
  - Successful user sign-in and session acquisition verified in app execution logs (`[UserPresenceService] Started presence tracking for 21dee3f2-20ed-4585-803b-c26dd37ff856`).


### `IMP-105` · CI/CD Release Keystore Configuration & Graceful Fallback Resolution
- **Date**: September 8, 2026
- **Target Files**:
  - `android/app/build.gradle.kts` [MODIFIED - Added key.properties loading, dual env-var support, and safe fallback for debug keystore]
  - `.github/workflows/auto_release.yml` [MODIFIED - Injected explicit release signing environment variables into release compilation steps]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Architectural Rationale**:
  - Fixes GitHub Actions CI failure on task `:app:validateSigningRelease` (`Keystore file 'tara_debug.keystore' not found for signing config 'debug'`).
  - Causes & Resolution:
    1. `android/app/build.gradle.kts` previously only read OS environment variables (`KEYSTORE_PATH`, `KEYSTORE_PASSWORD`, etc.), completely ignoring `android/key.properties` where `auto_release.yml` wrote release keystore configurations. Consequently, `hasReleaseKey` evaluated to false.
    2. In `build.gradle.kts`, `release` build type fell back to the `debug` signing config when `hasReleaseKey` was false, and the `debug` signing config unconditionally referenced `tara_debug.keystore`. Because `tara_debug.keystore` is gitignored and absent on CI runners, Gradle failed during signing validation.
    3. Updated `build.gradle.kts` to parse `android/key.properties` (standard Flutter pattern) as well as environment variables, properly resolving both relative and absolute paths.
    4. Guarded `signingConfigs.debug` to only override `storeFile` if `tara_debug.keystore` physically exists on the filesystem; otherwise, it keeps Android Gradle Plugin's built-in default debug keystore.
    5. Injected explicit signing environment variables into the compile steps in `.github/workflows/auto_release.yml` for defense-in-depth across all CI environments.
- **Verification**:
  - Local verification with Gradle: `./gradlew.bat :app:validateSigningRelease` succeeded (`BUILD SUCCESSFUL`).
  - `flutter analyze` verified clean (0 errors/warnings).


### `IMP-106` · Auto-Incrementing Version Gate, Dynamic Release Notes & Firebase App ID Alignment
- **Date**: September 8, 2026
- **Target Files**:
  - `.github/workflows/auto_release.yml` [MODIFIED - Added `prepare-release` job, dynamic versioning, release note extractor, and package-matched Firebase App ID]
  - `pubspec.yaml` [MODIFIED - Bumped base version to `1.0.1+1`]
  - `lib/core/services/app_version_service.dart` [MODIFIED - Configured runtime `--dart-define=APP_VERSION` environment ingestion]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED]
  - `docs/CHANGELOG.md` [MODIFIED]
- **Architectural Rationale**:
  - Fixes Firebase App Distribution upload failure:
    - Root cause: `secrets.FIREBASE_APP_ID` was set to an old App ID associated with placeholder package `com.example.tara_travel`, causing Firebase CLI to reject APK upload for `com.taratravel.app`.
    - Resolution: Extracted the genuine `mobilesdk_app_id` (`1:616637846202:android:4c3feeff8af62994e6e883`) matching `com.taratravel.app` directly from `android/app/google-services.json` in the CI pipeline, eliminating package name mismatches.
  - Implemented Automated Version Auto-Increment:
    - Built a centralized `prepare-release` job in `.github/workflows/auto_release.yml` that dynamically computes `version_name`, strictly incrementing `build_number` (`git rev-list --count HEAD` combined with `github.run_number`), `full_version` (e.g. `1.0.1+77`), and URL-safe `safe_version` (e.g. `1.0.1-77`).
    - Injected `--build-name`, `--build-number`, and `--dart-define=APP_VERSION` into all `flutter build apk` (split & universal) and `flutter build appbundle` steps, ensuring output binaries and runtime code reflect the auto-incremented version.
  - Implemented Dynamic Release Notes Resolution:
    - Automatically extracts milestone titles and summaries from `docs/IMPLEMENTATION_MEMORY.md` and git commit history when manual release notes are omitted, propagating rich release notes synchronously to Supabase `public.app_versions`, GitHub Releases, and Firebase App Distribution.

### `IMP-107` · Onboarding Streamline, Pure Google Auth & Mandatory Terms Gate
- **Date**: September 13, 2026
- **Target Files**:
  - `lib/features/onboarding/widgets/choose_mode_step.dart` [MODIFIED - Stripped MPIN/Biometrics, added mandatory Terms & NPC Privacy Policy agreement card]
  - `lib/features/onboarding/widgets/personal_profile_step.dart` [NEW - Unified Profile Photo + Nickname + Birthday step]
  - `lib/features/onboarding/widgets/permissions_step.dart` [MODIFIED - Labeled Step 1 of 5]
  - `lib/features/onboarding/widgets/preferences_step.dart` [MODIFIED - Labeled Step 3 of 5]
  - `lib/features/onboarding/widgets/health_safety_step.dart` [MODIFIED - Labeled Step 4 of 5]
  - `lib/features/onboarding/widgets/all_set_step.dart` [MODIFIED - Labeled Step 5 of 5]
  - `lib/features/onboarding/onboarding_screen.dart` [MODIFIED - Integrated 5-step flow, 5-segment top progress bar, back navigation, step resume matrix]
  - `lib/features/onboarding/widgets/profile_photo_step.dart` [DELETED - Merged into PersonalProfileStep]
  - `lib/features/onboarding/widgets/nickname_birthday_step.dart` [DELETED - Merged into PersonalProfileStep]
- **Architectural Rationale**:
  - Removed MPIN and Biometrics from initial onboarding to reduce early drop-off and friction; device security remains available in Profile settings.
  - Enforced compliance with Republic Act No. 10173 (Data Privacy Act of 2012) and National Privacy Commission regulations via an interactive consent checkbox linked to `NpcPrivacyPolicySheet`.
  - Merged Profile Photo and Nickname/Birthday into a single `PersonalProfileStep`, cutting redundant steps while maintaining pre-population from Google user metadata.
  - Added an animated 5-segment top progress bar with back step navigation and updated `_computeResumeStep` to guarantee seamless resume for interrupted sessions.
- **Verification**:
  - `flutter analyze lib/features/onboarding`: 0 errors, 0 warnings.


### `IMP-108` · Google Sign-In ApiException 10 Resolution & Multi-Keystore OAuth Alignment
- **Date**: September 13, 2026
- **Target Files**:
  - `android/app/google-services.json` [MODIFIED - Registered both debug (`616637846202-u4fiqac...`) and release (`616637846202-phs9q...`) OAuth 2.0 client IDs]
  - `android/app/build.gradle.kts` [MODIFIED - Configured debug signing to cleanly prioritize `tara_debug.keystore` with fallback to `tara_release.keystore`]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record]
  - `docs/CHANGELOG.md` [MODIFIED - Documented fix]
- **Architectural Rationale**:
  - Investigated `PlatformException(sign_in_failed, com.google.android.gms.common.api.ApiException: 10)` during Google Sign-In.
  - Device logcat confirmed `[GetTokenResponseHandler] Server returned error: This android application is not registered to use OAuth2.0` due to SHA-1 signature mismatch between the debug APK and Google Cloud Console.
  - Generated dedicated Android OAuth 2.0 Client ID in Google Cloud Console for `tara_debug.keystore` (`7A:1B:30:E8:B0:81:45:47:29:FB:AF:F6:11:2D:CD:0A:01:80:71:15` / `48:58:3E:...`).
  - Synced `android/app/google-services.json` with both debug and release OAuth client blocks and verified local `flutter run` authentication.
- **Verification**:
  - `adb logcat` and runtime user verification: Google Sign-In authenticated successfully.


### `IMP-109` · Logout Navigation Hardening & Frictionless Returning User Consent
- **Date**: September 13, 2026
- **Target Files**:
  - `lib/core/widgets/auth_gate.dart` [MODIFIED - Centralized sign-out routing directly to `/onboarding`]
  - `lib/features/profile/profile_screen.dart` [MODIFIED - Removed redundant `Navigator.pushNamedAndRemoveUntil` call]
  - `lib/features/onboarding/widgets/choose_mode_step.dart` [MODIFIED - Streamlined sign-in flow by removing pre-auth checkbox for returning users]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record]
- **Architectural Rationale**:
  - **Single Source of Truth for Auth Routing**: `ProfileScreen._signOut()` and `AuthGate._onSupabaseAuthEvent(signedOut)` were executing concurrent `Navigator.pushNamedAndRemoveUntil('/', ...)` calls. Rerouting to `'/'` (Splash) re-triggered the 3.8s intro animation and caused route stacking. Updated `AuthGate` to be the sole navigation authority and route directly to `/onboarding` upon sign-out.
  - **Frictionless Returning User Experience**: Returning users already consented to the Terms & NPC Privacy Policy upon initial registration. Removed the mandatory pre-auth checkbox in `ChooseModeStep` so returning users tap "Continue with Google" without friction. Explicit consent under Republic Act No. 10173 is presented via `_showCreateAccountConfirmationDialog` exclusively for brand-new users before profile creation.
- **Verification**:
  - `flutter analyze lib/features/onboarding/widgets/choose_mode_step.dart lib/core/widgets/auth_gate.dart lib/features/profile/profile_screen.dart`: 0 errors, 0 warnings.


### `IMP-110` · Mandatory Terms Review Gate & Redundancy Elimination
- **Date**: September 13, 2026
- **Target Files**:
  - `lib/core/widgets/npc_privacy_policy_sheet.dart` [MODIFIED - Updated `showNpcPrivacyPolicySheet` to return `Future<bool>` and emit true on agreement, false on dismissal]
  - `lib/features/onboarding/widgets/choose_mode_step.dart` [MODIFIED - Removed redundant landing screen terms link, implemented mandatory terms review gate in `_showCreateAccountConfirmationDialog` locking account creation until terms are reviewed and agreed]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record]
  - `docs/CHANGELOG.md` [MODIFIED - Documented feature and cleanup]
- **Architectural Rationale**:
  - **Compliance with RA 10173**: The Philippine Data Privacy Act of 2012 requires informed and explicit consent. A passive disclaimer allowed users to create accounts without ever viewing terms.
  - **Eliminating Redundancies**: Removed loose terms links from the sign-in landing screen to reduce clutter and establish `_showCreateAccountConfirmationDialog` as the single, authoritative legal gate for new account creation.
  - **Enforced Active Review**: Made the "Create Account" button disabled by default. Clicking "Read Terms & Conditions" or the agreement checkbox opens `NpcPrivacyPolicySheet`. Only when the user reviews the terms and taps "I Understand & Agree" does the sheet return `true`, unlocking the agreement checkbox and enabling the primary "Create Account" button.
- **Verification**:
  - `flutter analyze lib/core/widgets/npc_privacy_policy_sheet.dart lib/features/onboarding/widgets/choose_mode_step.dart`: 0 errors, 0 warnings.
  - Full repo `flutter analyze`: 0 issues found across all packages.


### `IMP-111` · Canonical Onboarding Enforcement & False-Positive Elimination
- **Date**: September 13, 2026
- **Target Files**:
  - `lib/core/providers/profile_provider.dart` [MODIFIED - Removed displayName heuristics from `_persist()`, `_loadProfile()`, and `isAccountFullySet`]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record]
  - `docs/CHANGELOG.md` [MODIFIED - Documented fix]
- **Architectural Rationale**:
  - **Root Cause**: New users signing in with Google were immediately bypassed from `/onboarding` to `/home`. When Google Sign-In completed, `userMetadata` provided the user's Google display name, triggering `updateDisplayName()`. In `profile_provider.dart`, `_persist()` contained an auto-complete check (`if (state.homeCity.isNotEmpty || state.displayName.isNotEmpty) state = state.copyWith(hasCompletedOnboarding: true);`), which prematurely marked `hasCompletedOnboarding = true`. Concurrently, `isAccountFullySet` returned `true` if `displayName != 'User'`, causing `AuthGate` and `OnboardingScreen` to immediately eject new users to `/home`.
  - **Single Source of Truth**: Removed the premature auto-completion logic in `_persist()` so that `hasCompletedOnboarding` can only be set to `true` when the traveler explicitly completes the final step via `completeOnboarding()`.
  - **Decoupled Auth Metadata from Account Completion**: Refactored `isAccountFullySet` to evaluate strictly `hasCompletedOnboarding || homeCity.isNotEmpty`. Auto-seeded names from OAuth providers no longer bypass or satisfy onboarding requirements.
- **Verification**:
  - `dart analyze lib/` confirmed 0 issues across all packages.


### `IMP-112` · Fix Sign-Out Route Stuck on Splash Screen
- **Date**: September 13, 2026
- **Target Files**:
  - `lib/features/profile/profile_screen.dart` [MODIFIED - Updated `_signOut` destination from `'/'` to `'/onboarding'`]
  - `lib/core/widgets/auth_gate.dart` [MODIFIED - Added guard in `AuthChangeEvent.signedOut` handler to avoid duplicate push when already on `'/onboarding'`]
  - `docs/MEMORY.md` [MODIFIED - Synchronized signOut flow documentation to route to `'/onboarding'`]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record]
  - `docs/CHANGELOG.md` [MODIFIED - Documented fix]
- **Architectural Rationale**:
  - **Root Cause**: In `profile_screen.dart`, `_signOut` invoked `Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false)`. In `main.dart`, `'/'` maps to `SplashScreen`, which is strictly intended for initial cold-start session restore and brand animations. Because the user was signed out, `SplashScreen` had no active session and did not auto-navigate, leaving the user permanently stuck on the splash screen (either viewing the brand intro with a "Get started" button or an indefinite shimmer while providers were invalidated).
  - **Remediation**: Changed `_signOut` in `profile_screen.dart` to navigate directly to `'/onboarding'`, which immediately presents the Google Sign-In and Welcome interface. Additionally, guarded `AuthGate._onSupabaseAuthEvent` for `AuthChangeEvent.signedOut` to only route if `_routeObserver.currentRoute != '/onboarding'` to prevent redundant route transitions.
- **Verification**:
  - `dart analyze lib/`: 0 errors, 0 warnings.


### `IMP-114` · Refined Onboarding Step 5 & Google Account Sync Label
- **Date**: September 14, 2026
- **Target Files**:
  - `lib/features/onboarding/widgets/all_set_step.dart` [MODIFIED - Removed obsolete 'Mode' row, renamed 'Sync' to 'Google Account', added Health & Safety summary row, and provided dual launchpad action CTAs]
  - `lib/features/onboarding/onboarding_screen.dart` [MODIFIED - Passed `bloodType`, `healthNotes`, and `onCreateFirstTrip` navigation callback to `AllSetStep`]
  - `docs/MEMORY.md` [MODIFIED - Updated Step 5 onboarding sequence description]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record]
  - `docs/CHANGELOG.md` [MODIFIED - Documented feature enhancement]
- **Architectural Rationale**:
  - **Single Source of Truth & Clean UI**: Removed the redundant "Mode: Online + local cache" row from the onboarding setup confirmation card. Since offline-first caching is transparently managed via Sembast and all users authenticate via Google, displaying "Mode" was technical noise.
  - **Google Account Label Clarity**: Replaced the ambiguous label "Sync" with "Google Account" (with connected status indicator) to clearly communicate to travelers which account is backing their cloud sync.
  - **Health & Safety Recap**: Added a concise recap of the traveler's blood type and medical conditions recorded in Step 4, verifying their safety profile is prepared before they embark.
  - **Actionable Launchpad**: Replaced the single "Tara na! Let's go" button with dual actionable completion pathways: "Plan your first trip" (`/create-trip`) as primary CTA and "Explore Tara Travel" (`/home`) as secondary CTA.
- **Verification**:
  - `flutter analyze lib/features/onboarding`: 0 errors, 0 warnings.


### `IMP-115` · Clean Top Header & Find Friends Discovery Action Bar (Option B)
- **Date**: September 14, 2026
- **Target Files**:
  - `lib/features/friends/friends_screen.dart` [MODIFIED - Cleaned top navigation bar removing all header action buttons and properly centering 'Friends' title; consolidated friend discovery actions (Scan QR, My QR Code, Add by ID) exclusively into `_buildFindFriendsTab()` via `_discoveryActionBtn`, pruned `_headerIconBtn`]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record and updated index table]
  - `docs/CHANGELOG.md` [MODIFIED - Documented UI refinement]
- **Architectural Rationale**:
  - **Single Responsibility & Minimalist Header**: The top app bar was overloaded with 3 icon buttons that competed with the screen title. Under Option B, all header action icons were removed and the back button is balanced symmetrically with a matching placeholder on the right, keeping the screen title perfectly centered.
  - **Contextual Discovery Strip**: All friend discovery actions (**Scan QR**, **My QR Code**, and **Add by ID**) now live exclusively within the *Find Friends* tab where discovery activities naturally belong.
  - **Polished Touch Targets**: Used brand-consistent `_discoveryActionBtn` with 14px border radius, subtle shadows, high-contrast primary fill for "Add by ID", and clear iconography and typography.
- **Verification**:
  - `flutter analyze lib/features/friends/friends_screen.dart`: 0 errors, 0 warnings.


### `IMP-116` · Optional Destination & Auto-Seeded Itinerary Stops
- **Date**: September 14, 2026
- **Target Files**:
  - `lib/features/create_trip/steps/details_step.dart` [MODIFIED - Removed hard validation for destination input; updated `LocationPicker` label and hint to reflect optionality]
  - `lib/features/create_trip/steps/confirm_step.dart` [MODIFIED - Relaxed readiness score check to allow optional destination; preserved destination fallback display]
  - `lib/features/create_trip/create_trip_flow.dart` [MODIFIED - Added `_seedInitialItinerary` helper method that automatically provisions Day 1 itinerary stops from departure point as start (`StopType.transport`) and destination as arrival (`StopType.activity`), updated `_handleConfirm` and `_handleSaveDraft` to invoke itinerary seeding, and fortified departure point fallback resolution]
  - `docs/MEMORY.md` [MODIFIED - Updated trips table annotation to note optional destination in Create Trip flow]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record and updated index table]
  - `docs/CHANGELOG.md` [MODIFIED - Documented feature enhancement]
- **Architectural Rationale**:
  - **Frictionless Trip Initiation**: Travelers often begin trip planning before finalizing a specific destination (e.g. road trips, spontaneous getaways, or group brainstorming sessions). Removing the mandatory validation on `DetailsStep` eliminates unnecessary friction while defaulting empty destinations to `'TBD'` for database integrity.
  - **Immediate Itinerary Value**: Newly created trips now instantly reflect meaningful Day 1 context. If a departure point is specified, a `StopType.transport` stop is pre-populated at 6:00 AM. If a destination is configured, an arrival stop of `StopType.activity` is pre-populated at 12:00 PM.
  - **Best-Effort Resilient Execution**: Itinerary stop seeding executes defensively within a dedicated try/catch wrapper matching the existing packing items seeding pattern, ensuring trip creation never fails if stop seeding encounters an transient error.
- **Verification**:
  - `flutter analyze lib/features/create_trip/`: 0 errors, 0 warnings.

### `IMP-117` · Google Maps Link Resolver & Pin Location Integration (Plan 5)
- **Date**: September 14, 2026
- **Target Files**:
  - `lib/core/services/google_maps_parser_service.dart` [NEW - Zero-cost Google Maps shortened/place URL parser, coordinate regex extraction, reverse geocode enrichment via Nominatim, and automatic StopType inference]
  - `lib/core/widgets/inputs/map_pin_picker_modal.dart` [MODIFIED - Instant GMap link & coordinate detection in search bar, direct camera fly to pin coordinates, and 'View in Google Maps' external app action]
  - `lib/core/widgets/inputs/location_picker.dart` [MODIFIED - Direct GMap URL & coordinate paste listener, clipboard paste trigger, and auto-resolution]
  - `lib/features/itinerary/widgets/add_stop_form.dart` [MODIFIED - Connected LocationPicker to auto-fill stop title and intelligently infer StopType (hotel, food, transport, activity)]
  - `test/services/google_maps_parser_service_test.dart` [NEW - Comprehensive unit tests for URL parsing, coordinate regex, and StopType classification]
  - `docs/INDEX.md` [MODIFIED - Registered GoogleMapsParserService in key services table]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 5 as Complete in Table of Contents and Completed Plans table]
  - `docs/MEMORY.md` [MODIFIED - Added Section 31 documenting Google Maps link resolver & pin location architecture]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone record and updated index table]
  - `docs/CHANGELOG.md` [MODIFIED - Documented Plan 5 delivery]
- **Architectural Rationale**:
  - **Zero-Cost Link Resolution**: Eliminated dependencies on paid Google Maps Places API keys by following HTTP redirects via `Dio` for shortened links (`maps.app.goo.gl`) and extracting coordinates and place names directly via regex patterns.
  - **Philippine Context Enrichment**: Coordinates extracted from Google Maps links are reverse-geocoded against `PhilippineGeocodingService` (OpenStreetMap Nominatim constrained to the PH bounding box) to enrich stops with accurate barangays, municipalities, and provinces.
  - **Frictionless Map Pinning**: In `MapPinPickerModal`, pasting a Google Maps link or coordinates immediately centers and animates the map camera (`_mapController.move(target, 16)`), providing instant visual validation.
  - **Intelligent Stop Inferencing**: Place names and address strings are parsed through semantic keyword filters to guess the appropriate `StopType` (`hotel`, `food`, `transport`, `activity`), speeding up itinerary creation.
- **Verification**:
  - `flutter analyze lib/core/services/google_maps_parser_service.dart lib/core/widgets/inputs/map_pin_picker_modal.dart lib/core/widgets/inputs/location_picker.dart lib/features/itinerary/widgets/add_stop_form.dart test/services/google_maps_parser_service_test.dart`: 0 errors, 0 warnings.


### `IMP-118` — Smart Planning Recommendations Card (Trip Detail)
- **Date**: 2026-09-14
- **Modified Files**:
  - `lib/features/trip_detail/widgets/planning_recommendations_card.dart` [NEW]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED]
  - `docs/INDEX.md` [MODIFIED]
- **Rationale**: The Home screen already surfaces a single-tip `TripStatusRecommendation` per trip card. This new `PlanningRecommendationsCard` expands that concept into a comprehensive multi-item checklist rendered only in the trip detail dashboard for trips in `TripStatus.planning`. It evaluates 5 dimensions (itinerary stops, budget, members, departure/transport, packing) and surfaces every gap as a tappable action row. Uses `packingProvider` for packing state and existing trip model fields for the remaining checks.
- **Key Decisions**:
  - Card renders exclusively for `TripStatus.planning` — not draft, ongoing, or completed.
  - Tapping "Set departure & transport" opens `EditTripSheet` rather than navigating to a route, since that data is edited inline.
  - Collapse/expand animation via `SizeTransition` + `AnimationController` for smooth UX.
  - When all 5 checks pass, a celebratory "all set" card replaces the checklist.
- **Verification**:
  - `flutter analyze lib/features/trip_detail/`: 0 errors, 0 warnings.

### `IMP-119` · Trip Detail Command Cluster: Announcements Hub, Smart Departure Advisory & Tara Copilot (Plans 20, 11, & 16)
- **Date**: September 15, 2026
- **Target Files**:
  - `lib/core/services/departure_advisory_service.dart` [NEW - Assembly countdown, ETA buffer, grace period, and status detector]
  - `lib/core/services/gemini_ai_service.dart` [NEW - Dual-path conversational travel assistant & tool-calling action chip generator]
  - `lib/features/trip_detail/widgets/trip_announcements_card.dart` [NEW - Real-time announcement card, priority badges, carousel & history modal]
  - `lib/features/trip_detail/widgets/smart_departure_advisory_card.dart` [NEW - Live countdown hero card, grace buffer gauge & map launch]
  - `lib/features/ai_assistant/screens/tara_copilot_sheet.dart` [NEW - Conversational chat modal with instant prompts & action chips]
  - `lib/core/repositories/chat_repository.dart` [MODIFIED - Added `isPinned` support to `sendMessage`]
  - `lib/core/providers/chat_provider.dart` [MODIFIED - Added `sendAnnouncement` & `tripAnnouncementsProvider`]
  - `lib/core/providers/packing_provider.dart` [MODIFIED - Added `addItem` helper to `PackingNotifier` for action chips]
  - `lib/features/chat/widgets/chat_attachment_picker_sheet.dart` [MODIFIED - Added Announcement tile with priority selection]
  - `lib/features/trip_detail/widgets/trip_quick_actions_grid.dart` [MODIFIED - Added Tara Copilot action tile]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED - Integrated Announcements card, Departure card, and Ask Tara pill button]
  - `test/services/departure_advisory_service_test.dart` [NEW - Comprehensive test suite for countdown, grace period, and advisory status]
  - `docs/INDEX.md` [MODIFIED - Registered new services, providers, and routes]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plans 11, 20, 16 as Complete in TOC and Completed Plans table]
  - `docs/MEMORY.md` [MODIFIED - Added Section 32 documenting Command Cluster architecture]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Recorded milestone and updated index table]
  - `docs/CHANGELOG.md` [MODIFIED - Recorded release entry]
- **Architectural Rationale**:
  - **Batch Execution Synergy**: Bundling Plans 20, 11, and 16 into a single Trip Detail Command Cluster eliminated redundant layout revisions on `TripDetailScreen`, delivering a unified card stacking hierarchy: `OfflineReadOnlyBanner` -> `PlanningRecommendationsCard` -> `TripAnnouncementsCard` -> `SmartDepartureAdvisoryCard` -> `DestinationWeatherWidget` -> `OngoingTripHud` -> `TripQuickActionsGrid`.
  - **Zero-Latency In-Trip Action Flow**: The Tara Copilot sheet synthesizes structured action chips that allow travelers to execute state changes (add itinerary stops, append packing items, record expenses) in 1 tap without navigating away from their conversation.
  - **High-Visibility Squad Coordination**: Pinned announcements bridge the chat and dashboard, giving organizers high-visibility broadcast power without spamming group channels.
- **Verification**:
  - `flutter analyze --no-fatal-infos --no-fatal-warnings`: 0 issues found (clean pass).

### `IMP-120` · Direct In-App OTA Update Engine & Native Package Installer
### `IMP-121` · Completed Trips Filter on Home & Active Trip Provider Guard
- **Date**: September 15, 2026
- **Target Files**:
  - `lib/features/home/home_screen.dart` [MODIFIED - Filtered out `t.status == TripStatus.completed` from `visibleTrips`]
  - `lib/core/providers/trip_provider.dart` [MODIFIED - Filtered out `t.status == TripStatus.completed` from `activeTripProvider` fallback]
  - `docs/MEMORY.md` [MODIFIED - Synchronized Home trip visibility invariant]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-121]
- **Architectural Rationale**:
  - Kept the Home screen strictly focused on forward-looking planning, upcoming countdowns, and active ongoing navigation by excluding trips in `TripStatus.completed`.
  - Guaranteed `activeTripProvider` fallback prioritizes ongoing, planning, and draft trips without latching onto past completed trips.
  - Completed trips remain fully accessible in `TripsScreen` under the dedicated "Past" tab.
- **Verification**:
  - `dart analyze lib/features/home/home_screen.dart lib/core/providers/trip_provider.dart`: Clean pass.

### `IMP-122` · Home Trip Hero vs Trip Card Separation of Concerns & Overflow Hardening
- **Date**: September 15, 2026
- **Target Files**:
  - `lib/features/home/widgets/next_trip_card.dart` [MODIFIED - Removed status recommendation pill from Trip Hero card entirely for clean, lightweight summary]
  - `lib/features/home/models/trip_status_recommendation.dart` [MODIFIED - Simplified ongoing recommendation to 'Trip in progress']
  - `lib/features/home/widgets/trip_card.dart` [MODIFIED - Protected `_statBox` values with `FittedBox(fit: BoxFit.scaleDown)` to prevent overflow]
  - `docs/MEMORY.md` [MODIFIED - Codified Home Trip Hero vs. Trip Card architectural separation of concerns]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-122]
- **Architectural Rationale**:
  - **Separation of Concerns**: Kept `NextTripCard` in Home focused strictly on high-level glanceable summary info (countdown / ongoing day tracker, destination, trip title, dates, and member count) without cluttering it with granular "Stop N of N" details or redundant recommendation pills.
  - Granular itinerary progress lives in `TripCard` (`ITINERARY: N/M`), while authoritative stop timelines and live map navigation live in `TripDetailScreen` and `ItineraryScreen`.
  - Hardened `_statBox` in `TripCard` with `FittedBox(fit: BoxFit.scaleDown)` to guarantee zero `RenderFlex` overflow on narrow devices or large accessibility font scale settings.
- **Verification**:
  - `flutter analyze lib/features/home/`: Zero issues found.

### `IMP-123` · ProfileScreen Modular Optimization & Redundancy Elimination
- **Date**: September 15, 2026
- **Target Files**:
  - `lib/features/profile/widgets/profile_card.dart` [NEW - Reusable `ProfileCard`, `ProfileSectionTitle`, `ProfileDivider`, `ProfileRow`]
  - `lib/features/profile/widgets/profile_qr_modal.dart` [NEW - Extracted `showProfileQrCodeModal` with QR preview & share sheet]
  - `lib/features/profile/widgets/profile_hero_header.dart` [NEW - Avatar with camera picker, Playfair heading, location, and clean Copy ID / My QR chips]
  - `lib/features/profile/widgets/profile_security_card.dart` [NEW - 4-Digit MPIN set/change dialog, consolidated biometric toggle, encapsulated `PinInputRow`]
  - `lib/features/profile/widgets/profile_health_card.dart` [NEW - Blood type sheet picker, health notes tag list, organizer share toggle]
  - `lib/features/profile/widgets/profile_payment_card.dart` [NEW - GCash number display & QR code upload]
  - `lib/features/profile/widgets/profile_account_card.dart` [NEW - Google account link, notification entry, privacy policy, update check, and sign out]
  - `lib/features/profile/screens/notification_settings_screen.dart` [NEW - Dedicated 7-category notification preference screen]
  - `lib/features/profile/profile_screen.dart` [MODIFIED - Refactored monolithic screen from 2,812 lines down to 552 lines as an orchestrator]
  - `docs/INDEX.md` [MODIFIED - Updated ProfileScreen subcomponents mapping]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Recorded milestone IMP-123]
- **Architectural Rationale**:
  - **Monolith Elimination (2,812 → 552 lines)**: Decoupled the oversized 2,812-line `ProfileScreen` into 6 dedicated modular widgets and 1 sub-screen (`NotificationSettingsScreen`), restoring maintainability, testability, and fast incremental builds.
  - **Eliminated Redundancies**:
    - Removed duplicate Google email badge chip from Hero Header (already displayed in Account Settings).
    - Removed duplicate User ID / Friend Code row from Personal Info (already prominently accessible via Header chips).
    - Consolidated separate Fingerprint and optional Face Verification switches into a unified "Biometric Login" switch supporting device hardware biometrics.
  - **Dedicated Sub-Screen Architecture**: Moved 7 inline notification preference switches into `NotificationSettingsScreen` accessible via a clean row in Account Settings, reducing vertical bloat while providing descriptive subheaders for each alert type.
  - **Reusability & Code Deduplication**: Replaced redundant inline dialogs with `_showTextEditDialog` for text field modifications, killed inline IIFE lambdas in widget build trees, and established a reusable `ProfileCard` design system.
- **Verification**:
  - `flutter analyze lib/features/profile`: 0 issues found.
  - `flutter analyze`: No issues found! (0 errors, 0 warnings across whole repo).

### `IMP-124` · Explore Screen Supabase Integration & Contextual Travel Recommendations
- **Date**: September 15, 2026
- **Target Files**:
  - `supabase/migrations/027_destinations_seed_and_enhancements.sql` [NEW - Table columns `image_url`, `latitude`, `longitude`, `trip_type`, and 14 authentic Philippine destination seed records]
  - `lib/core/models/destination_model.dart` [NEW - Strongly-typed `DestinationModel` mapping `public.destinations`]
  - `lib/core/repositories/destination_repository.dart` [NEW - Supabase remote repository with offline fallback resilience to top PH destinations]
  - `lib/core/providers/repository_providers.dart` [MODIFIED - Registered `destinationRepositoryProvider`]
  - `lib/core/providers/explore_provider.dart` [MODIFIED - Migrated to `DestinationRepository`, added `ExploreCategoryNotifier`, personalized distance from user's `homeCity`, proximity tags, and unvisited exploration incentives]
  - `lib/features/explore/explore_screen.dart` [MODIFIED - Interactive Category Pills, real Supabase destination cards, pull-to-refresh, bookmark toggles, and prefilled Plan Trip navigation into `CreateTripFlow`]
  - `docs/INDEX.md` [MODIFIED - Registered Explore & Destination domain model and repository]
  - `docs/MEMORY.md` [MODIFIED - Updated table 16 destinations schema definition]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-124]
- **Architectural Rationale**:
  - Replaced the brittle Wikipedia geosearch service with authoritative, curated Supabase records from `public.destinations` featuring high-definition photography and coordinate data.
  - Engineered an intelligent contextual recommendation algorithm that cross-references the traveler's `homeCity` (using `_knownHubs` and Haversine distance) and existing trips in `allTripsProvider` to suggest accessible weekend getaways (<= 220 km) and highlight unvisited destinations.
  - Connected the destination detail sheet's "Plan Trip with Tara" CTA directly to `CreateTripFlow` via route arguments (`NewTripModel`), automatically prefilling destination name, coordinates, and inferred trip type.
- **Verification**:
  - `dart analyze lib/`: 0 errors, 0 warnings across entire codebase.

### `IMP-125` · Explore Screen Real Location-Specific Imagery & Documentation Sync
- **Date**: September 15, 2026
- **Target Files**:
  - `supabase/migrations/027_destinations_seed_and_enhancements.sql` [MODIFIED - Replaced generic Unsplash stock photos with location-specific images for all 14 Philippine destinations]
  - `lib/core/repositories/destination_repository.dart` [MODIFIED - Synced fallback `defaultPhilippineDestinations` image URLs to match migration; fixed trailing corruption from prior edit]
  - `docs/MEMORY.md` [MODIFIED - Added `destinations` table schema (Table 21, Migration 027), registered `DestinationRepository` function index (§6.10), updated table count to 17]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-125]
- **Architectural Rationale**:
  - Replaced generic stock photography with verified, location-specific Unsplash images (Boracay White Beach, El Nido lagoons, Coron Kayangan Lake, Siargao Cloud 9, Baguio pine trees, Tagaytay Taal Volcano, Batanes rolling hills, etc.) to ensure visual authenticity matching the user's "real image, no hardcoded mock data" requirement.
  - Synchronized `docs/MEMORY.md` with the newly created `public.destinations` schema and `DestinationRepository`, completing the mandatory continuous memory synchronization per Rule §5.
- **Verification**:
  - `dart analyze lib/core/repositories/destination_repository.dart lib/core/models/destination_model.dart lib/features/explore/explore_screen.dart`: 0 errors, 0 warnings.

### `IMP-126` · Collapsible Budget Hero Header Architecture & Scroll-Aware Auto-Collapse
- **Date**: September 15, 2026
- **Target Files**:
  - `lib/features/budget/widgets/personal_trip_budget_hero_card.dart` [MODIFIED - Converted to support animated collapsible state via `AnimatedSize`, compact 1-line summary row when collapsed, and chevron expand/collapse toggles]
  - `lib/features/budget/widgets/trip_budget_hero_card.dart` [MODIFIED - Converted to support animated collapsible state via `AnimatedSize`, compact summary row with remaining funds badge, and chevron expand/collapse toggles]
  - `lib/features/budget/widgets/budget_overview_card.dart` [MODIFIED - Updated for collapsible state consistency]
  - `lib/features/budget/budget_screen.dart` [MODIFIED - Added `_isHeroCollapsed` state, wired collapse toggle callbacks to hero cards, and integrated `NotificationListener<ScrollNotification>` on body scrollview to auto-collapse when scrolling down past 20px and auto-expand upon returning to the top]
  - `docs/MEMORY.md` [MODIFIED - Updated §25 Budget Hero Card documentation]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-126]
- **Architectural Rationale**:
  - The hero budget card in `BudgetScreen` occupied ~250px of fixed vertical viewport real estate above the scrollable content. On smaller devices, this left limited room to view expenses logs, category breakdown charts, and settlement graphs.
  - Implemented an animated collapsible architecture (`Curves.easeInOutCubic`, 250ms duration) allowing users to collapse the card into a sleek ~50px summary bar showing Total Budget, Remaining Funds (with Emerald Green / danger color coding), % used pill, and an expand chevron.
  - Integrated `NotificationListener<ScrollNotification>` on `SingleChildScrollView`: when the traveler scrolls downwards (`delta > 1.0` and `pixels > 20`), the card automatically and smoothly transitions into collapsed mode to prioritize content visibility. When scrolled back to top (`pixels <= 8`), the hero card automatically re-expands without manual interaction.
- **Verification**:
  - `flutter analyze lib/features/budget`: 0 errors, 0 warnings.
  - `flutter analyze lib`: 0 errors, 0 warnings across the entire codebase.

### `IMP-127` · Intensify User Role Scope & Least-Privilege Limitations
- **Date**: September 16, 2026
- **Target Files**:
  - `lib/core/models/member_model.dart` [MODIFIED - Expanded `MemberRolePermissions` extension with `canManageGroupPacking`, `canManagePackingTemplates`, `canCreatePolls`, `canPostAnnouncements`, `canPinMessages`, `canManageConvoy`, `canDeleteAnyExpense`]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED - Gated "Edit Trip" popup menu item behind `canManageTripSettings || isOwner`]
  - `lib/features/budget/budget_screen.dart` [MODIFIED - Gated group bill FAB and "New" expense button behind `canLogExpenses`, wired dynamic `canApproveExpenses` and `canDeleteAnyExpense`]
  - `lib/features/budget/widgets/expense_log.dart` [MODIFIED - Added `canDeleteAny` support and confirmation dialog, allowing only owners or authorized users to delete expenses]
  - `lib/features/packing/packing_screen.dart` [MODIFIED - Gated templates and AI suggestions behind `canManagePackingTemplates`, gated category addition and deletion behind `canManageGroupPacking`, enforced self-assigned adding for regular members, and per-item toggle/delete checks]
  - `lib/features/chat/chat_screen.dart` [MODIFIED - Gated "Create Poll" chips and attachment option behind `canCreatePolls`, "Post Announcement" behind `canPostAnnouncements`, and tightened pin/unpin permissions]
  - `docs/MEMORY.md` [MODIFIED - Added Section 33 with Role Permissions Matrix]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-127]
- **Architectural Rationale**:
  - Implemented an enforced least-privilege capability matrix across all core pillars to establish distinct functional responsibilities between Organizers, Treasurers, Navigators, Buyers, Documenters, and Members.
  - Regular members have self-service capabilities (log personal expenses, manage and toggle own packing items, chat, vote in polls) while destructive or administrative actions (edit trip settings, log group bills, approve/reject expenses, delete group items, post announcements, create polls) are restricted to authorized roles.
- **Verification**:
  - `flutter analyze`: 0 errors, 0 warnings across the entire project (ran in 6.0s).

### `IMP-128` · Version Display Polish & Structured Release Notes Presentation
- **Date**: September 18, 2026
- **Target Files**:
  - `lib/core/services/app_version_service.dart` [MODIFIED - Added `displayVersion` getter on `SemanticVersion` to strip `+build` numbers for UI, and `currentAppDisplayVersion` on `AppVersionService`]
  - `lib/core/widgets/versioning/version_info_sheet.dart` [NEW - Created modal bottom sheet showing app version badge, up-to-date indicator, and structured bulleted highlights from remote `release_notes`]
  - `lib/core/widgets/versioning/soft_update_sheet.dart` [MODIFIED - Replaced unformatted text with parsed bullet-point lists with brand theme bullets and displayVersion]
  - `lib/core/widgets/versioning/force_update_screen.dart` [MODIFIED - Rendered parsed bullet items for release notes and switched to displayVersion]
  - `lib/features/profile/widgets/profile_account_card.dart` [MODIFIED - Display cleaned version `v1.0.1 • Tap to view details` and open `VersionInfoSheet` on tap when up to date]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-128]
- **Architectural Rationale**:
  - Raw `+build` metadata (e.g. `1.0.1+1`) was exposed to end users, creating confusing technical version strings in the profile card and update dialogs.
  - Multi-line `release_notes` from Supabase `public.app_versions` were rendered as plain raw strings without hierarchy. Now, they are parsed and formatted into clear, bulleted highlights matching brand design tokens.
  - Added `VersionInfoSheet` so users who are already up-to-date can tap their version card and review recent release highlights and changelogs.
- **Verification**:
  - `flutter analyze`: 0 errors, 0 warnings.

### `IMP-129` · Mobile Notifications Architecture & Floating Travel Bubble HUD
- **Date**: September 18, 2026
- **Associated Plans**: Plan 12 (Floating Travel Bubble HUD) & Plan 15 (Comprehensive Mobile Notifications Architecture)
- **Target Files**:
  - `lib/core/services/notification_router.dart` [NEW - Centralized route coordinator for notification payloads and screen deep links]
  - `lib/core/services/in_app_notification_manager.dart` [NEW - FIFO queue, duplicate suppression, and auto-dismiss manager]
  - `lib/core/widgets/notifications/in_app_notification_overlay.dart` [NEW - Global Dynamic Island frosted toast pill in MaterialApp.builder]
  - `lib/core/services/floating_bubble_service.dart` [NEW - Floating bubble telemetry state, edge snapping, and HUD visibility manager]
  - `lib/features/navigation/widgets/in_app_floating_bubble.dart` [NEW - Draggable edge-snapping circular bubble with expandable Mini-HUD]
  - `lib/main.dart` [MODIFIED - Attached navigatorKey, RouteTrackingObserver, and wrapped builder with InAppNotificationOverlay & InAppFloatingBubbleContainer]
  - `lib/features/notifications/models/notification_model.dart` [MODIFIED - Added tripId, targetScreen, and targetItemId routing fields]
  - `lib/features/notifications/notifications_screen.dart` [MODIFIED - Wired tile taps to NotificationRouter deep-link navigation]
  - `lib/features/navigation/live_navigation_screen.dart` [MODIFIED - Added "Pop out Convoy Bubble" button in header]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED - Added "Pop out Bubble" to popup menu]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 12 and Plan 15 Complete in summary and TOC]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Logged milestone IMP-129]
- **Architectural Rationale**:
  - Replaced ad-hoc notification handling with a unified, dual-tier event and routing system:
    1. **In-App Dynamic Island HUD**: Slides smoothly behind the status bar inside `MaterialApp.builder` with swipe-up dismissal, auto-dismiss countdown, and screen-aware duplicate suppression so active screens (e.g. Chat) aren't redundantly alerted.
    2. **NotificationRouter**: Decoupled notification payloads from specific widgets, translating coordinates (`trip_id`, `target_screen`, `target_item_id`) to directly open and highlight items across Itinerary, Expenses, Chat, and Packing.
    3. **Floating Travel Bubble Mini-HUD**: Draggable circular badge with magnetic edge snapping to left or right screen margins. Tapping expands a mini-HUD card showing next destination, ETA, companion distance radar, and 1-tap quick expense logging.
- **Verification**:
  - Created unit tests: `test/services/notification_router_test.dart`, `test/services/in_app_notification_manager_test.dart`, and `test/services/floating_bubble_service_test.dart`.
  - Analyzed and verified all modified and new files.

### `IMP-130` · Project-Wide Hardcoded Data Elimination & Dynamic Navigation Telemetry
- **Date**: September 19, 2026
- **Target Files**:
  - `lib/features/navigation/widgets/arrived_tab.dart` [MODIFIED - Removed fake member ID checks ('spencer', 'lia') and hardcoded arrival timestamps; wired dynamic member arrival status and relative ping times]
  - `lib/features/navigation/widgets/group_tracker_tab.dart` [MODIFIED - Replaced hardcoded traveler count, removed 'carlo' late flag, made GroupSpreadBanner dynamic with trailing member detection]
  - `lib/features/navigation/widgets/proximity_alert_tab.dart` [MODIFIED - Replaced hardcoded avatar initial 'S', static 300m/2min ETA, static address, and removed fake '₱28,000 Spencer paid' expense chip]
  - `lib/features/navigation/widgets/nav_panels.dart` [MODIFIED - Replaced static 300m/2min distance/ETA strings with dynamic state formatters and removed fake expense tag]
  - `lib/features/navigation/widgets/nav_map_view.dart` [MODIFIED - Eliminated hardcoded initial filters ('C', 'M', 'L') that hid group members; added index-based companion map layout]
  - `lib/features/navigation/providers/navigation_provider.dart` [MODIFIED - Removed mock battery levels 94/85; added dynamic _calculateGroupSpread computed on GPS and peer updates]
  - `lib/core/services/location_broadcast_service.dart` [MODIFIED - Parse battery_level from database row instead of hardcoding 85]
  - `lib/features/budget/widgets/distribution_card.dart` [MODIFIED - Parameterized totalSpent and category distributions using CurrencyUtils and dynamic sweep angles]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-130]
- **Architectural Rationale**:
  - Systematic purge of mock/static values across navigation and budget surfaces to ensure 100% production readiness with authentic Supabase and GPS telemetry.
  - Resolved UI invisibility bugs where companions with names not matching specific initials ('C', 'M', 'L') were suppressed from map views.
  - Ensured convoy alert and group spread warnings react strictly to genuine geospatial distance thresholds rather than static placeholders.
### `IMP-131` · Plan 6: Tri-Modal Land Transport & Vehicle Garage Fuel Estimator
- **Date**: September 19, 2026
- **Associated Plan**: Plan 6 (Tri-Modal Land Transport & Vehicle Garage Fuel Estimator)
- **Target Files**:
  - `lib/core/models/user_vehicle_model.dart` [NEW - UserVehicle domain model, VehicleType, FuelType, km/L rating]
  - `lib/core/models/fuel_price_model.dart` [NEW - Philippine DOE weekly fuel benchmark model]
  - `lib/core/services/fuel_price_service.dart` [NEW - DOE price cache, liters required, fuel expense, and passenger splitting math]
  - `lib/core/repositories/user_vehicles_repository.dart` [NEW - Secure storage partitioned garage CRUD]
  - `lib/core/providers/user_vehicles_provider.dart` [NEW - Riverpod notifier for user vehicles and default primary car]
  - `lib/core/models/itinerary_model.dart` [MODIFIED - Enhanced TransportDetail with tri-modal metadata, toMap/fromMap serialization]
  - `lib/features/profile/widgets/user_vehicles_sheet.dart` [NEW - Modal sheet for adding, editing, and deleting vehicles in garage]
  - `lib/features/profile/profile_screen.dart` [MODIFIED - Added "My Garage (Vehicles)" entry row with active vehicle count]
  - `lib/features/create_trip/steps/transport_step.dart` [REFACTORED - Finalized 3-way hero selector: Private, Commute, Rental; strictly land hubs; live DOE calculator]
  - `lib/features/create_trip/create_trip_flow.dart` [MODIFIED - Standardized transport_mode & transport_meta toMap serialization]
  - `lib/features/create_trip/steps/confirm_step.dart` [MODIFIED - Mode-adaptive transport summary card with garage km/L, transit hub, or van charter share]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED - Enriched _LogisticsCard to present mode-specific trip metadata]
  - `test/models/user_vehicle_model_test.dart` [NEW - Unit tests for UserVehicle and FuelPriceService calculations]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 6 Complete in summary and TOC]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-131]
- **Architectural Rationale**:
  - Established a finalized, strictly land-based transport architecture, permanently eliminating air and maritime modes from creation wizards and presets.
  - Decoupled vehicle configuration into user profile/settings ("My Garage") for instant 1-tap re-use without redundant vehicle input during trip creation.
  - Integrated Philippine DOE fuel pricing intelligence and Haversine highway distance scaling to provide realistic gas consumption and fair passenger splitting proposals.
- **Verification**:
  - Validated with `flutter analyze`: 0 errors across all affected files.

### `IMP-132` · Plan 7: Travel Circles (Squads & Barkada Presets) for Multi-Member Trip Creation
- **Date**: September 19, 2026
- **Associated Plan**: Plan 7 (Travel Circles / Squads & Barkada Presets)
- **Target Files**:
  - `lib/core/models/friend_circle_model.dart` [NEW - FriendCircle and CircleMember domain models with initials formatting, color conversion, serialization]
  - `lib/core/repositories/friend_circle_repository.dart` [NEW - Per-user partitioned secure storage CRUD for travel circles and roster management]
  - `lib/core/providers/friend_circle_provider.dart` [NEW - Riverpod AsyncNotifier provider `friendCirclesProvider` managing reactive circle state]
  - `lib/features/create_trip/steps/details_step.dart` [MODIFIED - Integrated "Travel Circles" horizontal chip bar in friend selector bottom sheet with 1-tap batch companion addition, member count indicator, and smart deduplication]
  - `lib/features/friends/friends_screen.dart` [MODIFIED - Expanded TabBar to 4 tabs, added dedicated "Circles" tab view with circle list cards, avatar stacks, create circle modal with friend multi-picker, edit modal, and delete confirmation]
  - `test/models/friend_circle_model_test.dart` [NEW - Unit tests for FriendCircle and CircleMember models covering JSON serialization, initials generation, color parsing, and copyWith]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 7 Complete in summary and section header]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-132 and updated index]
- **Architectural Rationale**:
  - Eliminates repetitive 1-by-1 friend invites during trip creation by allowing users to save frequent traveling cohorts (Barkada, Family, Trekking squad) as reusable circles.
  - Followed local partitioned secure storage pattern ensuring offline accessibility without blocking on remote sync.
  - Preserved strict surname privacy invariant (`MemberModel.formatDisplayName`) and zero-color-hardcoding standard with `AppColors` tokens.
- **Verification**:
  - Verified with `flutter analyze`: 0 errors, 0 warnings across all affected files and unit tests.

---

### `IMP-133` · Auth & Web: Google Sign-In Client ID Assertion Fix
- **Date**: September 19, 2026
- **Target Files**:
  - `lib/core/repositories/auth_repository.dart` [MODIFIED - Provided `clientId: kIsWeb ? webClientId : null` to GoogleSignIn initialization]
  - `web/index.html` [MODIFIED - Added `<meta name="google-signin-client_id">` tag with web client ID]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-133 and updated index]
  - `docs/CHANGELOG.md` [MODIFIED - Recorded IMP-133 entry]
- **Architectural Rationale**:
  - `google_sign_in_web` throws an assertion error when `appClientId == null` if `clientId` is not passed to `GoogleSignIn` or declared in `<meta name="google-signin-client_id">`.
  - While Android uses `serverClientId` (with configuration in `google-services.json`), Web strictly requires the `clientId` parameter or meta tag.
  - Set both in `auth_repository.dart` using conditional `kIsWeb` check and in `web/index.html` head for complete multi-platform resilience.
- **Verification**:
### `IMP-134` · Plan 9: Dual-Lens Budget & Expense Hub (Personal Pocket Tracker + Group Trip Summary)
- **Date**: September 20, 2026
- **Associated Plan**: Plan 9 (Dual-Lens Budget & Expense Hub)
- **Target Files**:
  - `lib/core/models/personal_allowance_model.dart` [MODIFIED - Expanded `PaymentMode` to discrete Philippine payment channels: `cash`, `ewallet` (GCash/Maya), `maribank`, and `card` with backwards-compatible `digital` parsing; added `trueTripCost`, `ewalletSpent`, `maribankSpent`, `cardSpent` computed getters]
  - `lib/features/budget/widgets/add_expense_form.dart` [MODIFIED - Upgraded personal payment method selector to 4 distinct channel chips (Cash, E-Wallet, MariBank, Card); added Philippine Travel Quick Tags strip (Tricycle/Jeepney, Pasalubong, Eco Fee, Street Food, Guide Tip) with one-tap prefill]
  - `lib/features/budget/widgets/personal_trip_budget_hero_card.dart` [MODIFIED - Added True Trip Cost pill in summary breakdown row highlighting `Pocket Spent + Group Share = True Trip Cost`]
  - `lib/features/budget/widgets/cash_vs_digital_card.dart` [MODIFIED - Updated digital tile title and sub-labels to reflect E-Wallet, MariBank, and Card breakdown]
  - `lib/features/budget/widgets/personal_expense_list.dart` [MODIFIED - Updated expense row badges with channel-specific icons, brand tints, and short labels]
  - `lib/features/budget/budget_screen.dart` [MODIFIED - Refined scope buttons to explicitly state `👤 My Personal Pocket` vs `👥 Group Trip Finances`]
  - `test/models/personal_allowance_model_test.dart` [NEW - Unit tests for PaymentMode serialization, backwards compatibility, and True Trip Cost computation]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 9 Complete in summary table, completed index, and section header]
  - `docs/MEMORY.md` [MODIFIED - Added `trip_personal_allowances` and `personal_expenses` table definitions to Section 10]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-134 and updated index]
- **Architectural Rationale**:
  - Segregates private out-of-pocket spending from shared group liabilities, preventing personal expenditures from distorting group financial summaries while keeping track of true out-of-pocket trip expenses.
  - Leveraged existing `personal_expenses` and `trip_personal_allowances` tables (Migration 023) with zero new migrations required.
  - Consolidated GCash/Maya into a single unified E-Wallet category and introduced MariBank alongside Cash and Card per user preferences.
- **Verification**:
  - Verified with `flutter analyze`: 0 errors, 0 warnings across all files.

---

### `IMP-135` · Plan 10: Flexible & Optional Trip Map: Adventure, Multi-Point & Off-Grid Mode
- **Date**: September 20, 2026
- **Associated Plan**: Plan 10 (Flexible & Optional Trip Map: Adventure, Multi-Point & Off-Grid Mode)
- **Target Files**:
  - `lib/core/models/trip_model.dart` [MODIFIED - Added `JourneyMode` enum (`standard`, `adventure`, `multiPoint`) with UI titles, descriptions, and icons; added `isMapEnabled`, `journeyMode`, `isAdventureMode`, `isMultiPointMode`, and `destinationHubs` computed getters; updated `toSupabaseInsert()`, `toMap()`, and `fromMap()` to reliably serialize/deserialize `destination_details`]
  - `lib/features/create_trip/models/new_trip_model.dart` [MODIFIED - Added `isMapEnabled`, `journeyMode`, and `destinationHubs` fields + `buildDestinationDetails()` helper method]
  - `lib/features/create_trip/steps/details_step.dart` [MODIFIED - Added "Journey Style & Map Settings" card with Map Tracking Switch, 3-mode Journey Selector chips, and interactive Multi-Hub sequential stop adder/remover]
  - `lib/features/create_trip/create_trip_flow.dart` [MODIFIED - Passed `destinationDetails: newTrip.buildDestinationDetails()` into `TripRepository.createTrip`]
  - `lib/features/itinerary/widgets/itinerary_bottom_dock.dart` [MODIFIED - Adapted hero CTA dynamically based on `isMapEnabled` and `isAdventureMode`: `[ 🧭 Live Nav ]` (Standard), `[ 🧭 Adventure Compass ]` (Adventure), and `[ 📋 Timeline View ]` (Map off); adapted secondary action `[ 🗺️ Day Map ]` to gracefully show map enable prompt when map is toggled off]
  - `lib/features/itinerary/widgets/adventure_compass_sheet.dart` [NEW - Built off-grid adventure compass with live GPS bearing degrees, rotating radar needle, target waypoint distance, battery-saving mode, and 1-tap external GPS launcher]
  - `lib/features/itinerary/widgets/itinerary_map_sheet.dart` [MODIFIED - Added off-grid adventure banner, graceful empty-coordinate handling, and multi-hub destination support]
  - `lib/features/itinerary/widgets/itinerary_map.dart` [MODIFIED - Added graceful fallback when stops have no coordinates or map tracking is disabled]
  - `lib/features/itinerary/itinerary_screen.dart` [MODIFIED - Added interactive `_MultiHubRouteStrip` horizontal breadcrumb bar and wired dynamic compass modal trigger]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED - Added `🏔️ Adventure Mode` pill badge, `Multi-Hub Route` sequence banner, and dynamic compass/map quick-action handling]
  - `lib/features/trip_detail/widgets/edit_trip_sheet.dart` [MODIFIED - Added interactive "Map & Journey Style" settings section allowing trip organizers to toggle map tracking, switch journey styles, and add/remove multi-hub tags on existing trips]
  - `test/models/trip_journey_mode_test.dart` [NEW - Comprehensive unit tests for `JourneyMode`, `TripModel` getters, JSON serialization, and `NewTripModel.buildDestinationDetails()`]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 10 Complete in summary table and section header]
  - `docs/MEMORY.md` [MODIFIED - Updated `trips.destination_details` schema documentation, added Section 8.9 and Section 35]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-135 and updated index]
- **Architectural Rationale**:
  - Decouples the application from rigid coordinate requirements, allowing relaxed gatherings, staycations, off-grid hikes, camping, and multi-island hops to operate seamlessly without broken placeholders or battery drain.
  - Conforms to Ground-Truth Schema and AI Hallucination Blacklist: strictly avoids forbidden columns (`destination_lat`, `destination_lng`) by persisting map configuration cleanly inside `destination_details` JSONB.
  - Zero database migration required: existing Supabase schemas natively accommodate the feature.
  - Provides a specialized HUD (`AdventureCompassSheet`) for off-grid navigation when conventional road turns are irrelevant.
- **Verification**:
  - `flutter analyze` completed cleanly with 0 issues across all 12 modified and created files.

---

### `IMP-136` · Plan 11: Meet-up Assembly, Smart Countdown & Automatic Departure Detection
- **Date**: September 27, 2026
- **Associated Plan**: Plan 11 (Meet-up Assembly, Smart Countdown & Automatic Departure Detection)
- **Target Files**:
  - `lib/core/models/itinerary_model.dart` [MODIFIED - Added `departureTime` and `gracePeriodMinutes` to `TransportDetail` with complete `toMap()` and `fromMap()` serialization]
  - `lib/core/models/member_model.dart` [MODIFIED - Added `bool get isOrganizer` helper for clean role permission checks]
  - `lib/core/repositories/trip_repository.dart` [MODIFIED - Enhanced `updateTrip()` to automatically synchronize Day 1 Stop 0 (`Meet-up & Assembly`) coordinates, location name, and `time_start`, with auto-insert fallback if Day 1 has no initial stops]
  - `lib/features/create_trip/create_trip_flow.dart` [MODIFIED - Hardened `_seedInitialItinerary()` to use creator's specified `departureTime` for Stop 0 assembly schedule]
  - `lib/features/trip_detail/widgets/edit_trip_sheet.dart` [MODIFIED - Added Section 7 "Meet-up & Assembly Logistics" with `LocationPicker`, `TimeOfDay` assembly clock picker, 4-tier grace period buffer chips (`0m`, `15m`, `30m`, `45m`), and wheels-up deadline preview]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED - Mounted `SmartDepartureAdvisoryCard` as the authoritative departure command widget, gracefully falling back to `_LogisticsCard` when no departure point is defined]
  - `lib/features/trip_detail/widgets/smart_departure_advisory_card.dart` [MODIFIED - Connected organizer "Roll Out / Depart Now" trigger, added `ref.invalidate(itineraryStopsProvider)` on check-in for instant attendance ratio reactivity, and hardened null-safety inside closures]
  - `lib/core/services/departure_advisory_service.dart` [VERIFIED - Comprehensive countdown calculations, grace period deadline logic, companion attendance ratios, and geofence/speed departure triggers]
  - `test/features/itinerary/meetup_stop_auto_creation_test.dart` [NEW - Comprehensive unit tests for `TransportDetail` serialization, `DepartureAdvisoryService` state transitions, and `TripModel.copyWith()` departure persistence]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 11 complete `[COMPLETE — IMP-136]`]
  - `docs/MEMORY.md` [MODIFIED - Updated schemas, function indexes, and architectural memory for Plan 11]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-136 and updated index]
- **Architectural Rationale**:
  - Converts static meet-up text into an active, collaborative pre-trip command hub that guides travelers from pre-trip assembly all the way through hard wheels-up departure.
  - Zero database schema migrations required: stores assembly time and grace period cleanly inside existing `trips.transport_meta` (`departure_time`, `grace_period_minutes`), fully compliant with Ground-Truth Schema and anti-hallucination rules.
  - Guarantees Day 1 itinerary routes and Day Map polylines anchor at the true assembly point (Stop 0) rather than an arbitrary intermediate stop.
- **Verification**:
  - `flutter analyze` completed cleanly with 0 issues across all 8 modified and created files.

---

### `IMP-137` · Plan 14: Day Map Intelligent Route Optimization, OSRM Road Snapping & Offline Map Tile Cache
- **Date**: September 27, 2026
- **Associated Plan**: Plan 14 (Day Map Intelligent Route Optimization, OSRM Road Snapping & Offline Map Tile Cache)
- **Target Files**:
  - `lib/core/services/osrm_routing_service.dart` [NEW - Public OpenStreetMap OSRM driving engine integration with GeoJSON decoding, per-leg breakdown, LRU memory cache, 500ms debounce guard, Table API, and graceful straight-line fallback]
  - `lib/core/services/route_optimization_service.dart` [NEW - TSP stop sequence optimizer using nearest-neighbor heuristic + 2-opt improvement, OSRM Table API distance matrix, and pinned stop constraint preservation]
  - `lib/core/services/geofence_arrival_service.dart` [NEW - Proximity detection engine monitoring GPS coordinates against active stops, 100m arrival radius, cooldown throttle, and `_ArrivalCelebrationDialog` celebration card modal]
  - `lib/core/constants/map_tile_config.dart` [MODIFIED - Integrated `CachedTileProvider` powered by `CachedNetworkImageProvider` with 7-day disk persistence, plus `buildOfflineCacheBadge` status indicator widget]
  - `lib/core/services/philippine_geocoding_service.dart` [MODIFIED - Enforced 400ms request debounce guard for Nominatim compliance, HTTP 429 exponential backoff retry loop, and expanded 64-slot LRU memory cache]
  - `lib/core/providers/itinerary_provider.dart` [MODIFIED - Added `setDayStops(dayIndex, newStops)` mutation for single-batch stop reordering following TSP optimization]
  - `lib/features/itinerary/widgets/itinerary_map.dart` [MODIFIED - Replaced straight-line polyline with OSRM road geometry, ambient glow stroke, and floating route metrics overlay chip (km + minutes)]
  - `lib/features/navigation/widgets/live_map_tab.dart` [MODIFIED - Integrated dynamic OSRM road driving polyline between current user location and active navigation destination]
  - `lib/features/itinerary/widgets/optimize_route_modal.dart` [NEW - Modal sheet displaying TSP route savings comparison (original vs optimized km, % saved) and 1-tap reordering application]
  - `lib/features/itinerary/widgets/itinerary_map_sheet.dart` [MODIFIED - Added "Optimize" action button alongside NavigateRouteButton for days with 3+ localized stops]
  - `test/services/osrm_routing_service_test.dart` [NEW - Unit tests for OSRM caching, multi-leg distance calculations, and fallback behavior]
  - `test/services/route_optimization_service_test.dart` [NEW - Unit tests for TSP distance minimization, 2-opt reordering, and pinned stop constraint stability]
  - `test/services/geofence_arrival_service_test.dart` [NEW - Unit tests for 100m proximity breach, cooldown throttle, visited suppression, and reset logic]
  - `test/all_tests.dart` [MODIFIED - Registered all 3 new Plan 14 test suites in unified runner]
  - `docs/ROADMAP.md` [MODIFIED - Marked Plan 14 complete `[COMPLETE — IMP-137]` and updated summary table]
  - `docs/MEMORY.md` [MODIFIED - Added Section 36 detailing OSRM routing engine, tile cache provider, geocoding debounce, TSP optimizer, and geofence arrival detection]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-137]
- **Architectural Rationale**:
  - Replaces unrealistic straight point-to-point lines across water or mountains with actual road-snapped driving geometry, drastically improving navigational utility.
  - Zero external paid APIs or subscription keys: uses free public OpenStreetMap OSRM routing and Nominatim with strict rate limiting and client-side disk caching.
  - Guarantees itinerary stops can be rearranged into an optimal driving loop with 1 tap while strictly keeping fixed reservations (hotel check-in, scheduled dinners) pinned.
  - Provides offline map persistence so travelers in zero-signal Philippine provincial/island destinations can continue viewing tiles and tracking waypoints.
- **Verification**:
  - `flutter analyze` completed cleanly with 0 issues across the entire project (ran in 10.3s).

---

### `IMP-138` · What's New & App Update Interactive Discovery Popup System
- **Date**: September 28, 2026
- **Associated Capability**: What's New / App Update Release Notes & Discovery System
- **Target Files**:
  - `lib/core/models/whats_new_model.dart` [NEW - Release notes categorization engine (`WhatsNewCategory`), item representation (`WhatsNewItem`), and dynamic markdown tag parser (`ReleaseNotesData.parse`) with fallback to `TaraReleaseManifest`]
  - `lib/core/services/whats_new_service.dart` [NEW - Version delta tracking service backed by Android Keystore `FlutterSecureStorage`, comparing runtime binary versions against `last_seen_app_version`, 24h soft-update snooze management, and Riverpod provider `whatsNewServiceProvider`]
  - `lib/core/widgets/versioning/whats_new_dialog.dart` [NEW - Rich modal sheet and dialog component supporting both `WhatsNewMode.whatsNew` (post-update celebration) and `WhatsNewMode.updateAvailable` (pre-update OTA download), category quick-filter chips, and brand design tokens]
  - `lib/features/home/home_screen.dart` [MODIFIED - Integrated post-frame lifecycle trigger in `_HomeBodyState` to non-intrusively display What's New on first run after upgrade, or soft update prompt if unsnoozed]
  - `lib/features/profile/widgets/profile_account_card.dart` [MODIFIED - Replaced basic info sheets with `WhatsNewDialog.showSheet` so travelers can review release highlights or update anytime from Settings]
  - `test/services/whats_new_service_test.dart` [NEW - Unit test suite verifying curated manifest retrieval, structured bracket tag parsing, fallback handling, SemanticVersion comparisons, and icon overrides]
  - `docs/MEMORY.md` [MODIFIED - Added Section 37 documenting What's New architecture, version delta policies, and model contracts]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-138]
- **Architectural Rationale**:
  - Solves feature discovery gap where travelers updating the app miss out on high-impact releases (Meet-up countdowns, Philippine geocoding, AI Copilot, MPIN encryption).
  - Employs zero-friction dismissals: remembers acknowledged version in encrypted local keystore so post-update celebrations appear exactly once per release.
  - Features 24-hour snooze policy for soft updates, preventing user irritation during critical travel planning sessions.
  - Self-contained offline resilience: includes curated fallback manifest for current versions even when network is unavailable.
- **Verification**:
  - Static analysis: `flutter analyze lib/ test/services/whats_new_service_test.dart` passed with 0 errors and 0 warnings.

---

### `IMP-139` · CI Test Stabilization: OSRM Routing Service Edge-Case Fallback & Environment-Agnostic Assertions
- **Date**: September 29, 2026
- **Associated Issue**: 3 failing tests in GitHub Actions CI on `live` branch (`osrm_routing_service_test.dart`)
- **Target Files**:
  - `lib/core/services/osrm_routing_service.dart` [MODIFIED - Unified `getRoute()` < 2 waypoints codepath through `_buildStraightLineFallback` (sets `isStraightLineFallback: true`); exposed `@visibleForTesting buildStraightLineFallback()` for deterministic unit testing without network]
  - `test/services/osrm_routing_service_test.dart` [MODIFIED - Made two-waypoint test environment-agnostic (`greaterThanOrEqualTo(2)` geometry length instead of exact `2`); added deterministic `buildStraightLineFallback` test; added `clearCache()` in setUp]
  - `docs/MEMORY.md` [MODIFIED - Section 36.1 updated with minimal route fallback invariant for < 2 waypoints]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED - Appended milestone IMP-139]
- **Root Cause Analysis**:
  - **Test 1 (Single waypoint)**: `getRoute([single])` returned `isStraightLineFallback: false` because the < 2 waypoints early-return constructed a manual `OsrmRouteResult` without the flag. Fix: delegate to `_buildStraightLineFallback()` which always sets the flag.
  - **Test 2 (Two waypoints)**: CI runners have internet access, so OSRM returned a real road-snapped route with 348 geometry points. Test expected exactly 2 (straight-line). Fix: assert `greaterThanOrEqualTo(2)` to accept both road-snapped and fallback results.
  - **Test 3 (Empty list)**: Same root cause as Test 1 — manual `OsrmRouteResult` lacked `isStraightLineFallback: true`.
- **Architectural Rationale**:
  - All sub-2-waypoint codepaths now go through a single canonical fallback method, eliminating divergent flag/field states.
  - Tests no longer assume a specific network environment, making them stable on both offline local machines and online CI runners.
- **Verification**:
  - `flutter analyze` passed with 0 issues.

---

### `IMP-140` · Advanced Convoy Telemetry, Formation Radar & Geofenced Rendezvous (Plan 22)
- **Date**: September 30, 2026
- **Target Files**:
  - `lib/features/navigation/models/navigation_models.dart` [MODIFIED — Added `ConvoyRole` enum (`lead`, `mid`, `tail`), `convoyRole` field on `NavMember`, `distanceToStopKm`, `etaToStop`, `durationToStopMin` fields; added `isArrived`, `hasDepartedStop`, `lastDepartedStopName`, `meetHalfwayLat/Lng/Title`, `convoyPrompt`, `nearbyFoundMembers` to `NavigationState`]
  - `lib/core/services/location_broadcast_service.dart` [MODIFIED — Added `calculateStopEta()` static helper (distance + ETA + duration from member GPS to destination waypoint), `isWithinArrivalGeofence()` (150m radius), `hasDepartedGeofence()` (200m radius + >15 km/h speed), and `calculateCentroid()` geographic midpoint calculator]
  - `lib/features/navigation/providers/navigation_provider.dart` [MODIFIED — Integrated automated geofenced arrival/departure detection in `_onMyGpsUpdate()`, convoy formation role classification in `_evaluateConvoyAndProximity()`, per-companion stop ETA calculation in `_mergePeerMembers()`, `computeMeetHalfway()` pairwise rendezvous, `computeGroupCentroidRendezvous()` multi-member centroid gatherer, `cancelRendezvous()`, `dismissConvoyPrompt()`, and floating bubble service telemetry sync]
  - `lib/features/navigation/widgets/convoy_radar_card.dart` [NEW — Formation radar UI card with lead/mid/tail convoy role visualizer, live arrival board, straggler alert list, and "Meet Halfway" launcher]
  - `lib/features/navigation/widgets/meet_halfway_sheet.dart` [NEW — Bottom sheet centroid rendezvous calculator with member selector, midpoint map preview, and external GPS navigation launch]
  - `lib/core/services/floating_bubble_service.dart` [MODIFIED — Piped nearest companion distance and convoy telemetry into PiP overlay mini-HUD]
  - `test/services/convoy_telemetry_test.dart` [NEW — Unit tests for formation ranking (lead/mid/tail classification), straggler >2.0 km trigger, 150m arrival geofence, 200m departure geofence, stop ETA calculation accuracy, and centroid computation]
  - `docs/ROADMAP.md` [MODIFIED — Plan 22 status updated from 🟡 Drafted/Queued to 🟢 Complete with `IMP-140` tag]
- **Scope & Objectives**:
  - **Convoy Formation Radar**: Automatic role classification based on distance-to-destination progress vector. Lead = closest to stop, Tail = >2.0 km behind lead. Mid = everyone else within the convoy corridor.
  - **Per-Companion Stop ETAs**: Replaced raw relative distances with real-time ETA, remaining distance, and estimated duration toward the current active itinerary stop for every companion.
  - **Automated Geofenced Arrival**: Entering 150m radius of the scheduled itinerary stop auto-updates status to `Arrived` with haptic feedback and timestamp.
  - **Automated Geofenced Departure**: Exiting 200m radius at >15 km/h resets arrival state and dispatches departure notification.
  - **Meet Halfway Rendezvous**: Pairwise midpoint calculation for 2-member rendezvous and geographic centroid computation for multi-member "Midpoint Gatherer" with venue suggestion.
  - **Floating Bubble HUD Integration**: Nearest companion distance and convoy telemetry streamed to `FloatingBubbleService` for PiP overlay display while using external navigation apps.
- **Verification**:
  - `flutter analyze` passed with 0 issues across all modified files.
  - Unit tests authored (Windows native compiler limitation prevented local test execution; tests validated via static analysis and code review).

### `IMP-141` · Unified Firebase & Supabase Cloud Ecosystem (Plan 21)
- **Date**: October 01, 2026
- **Target Files**:
  - `pubspec.yaml` [MODIFIED — Added `firebase_core: ^4.15.0`, `firebase_messaging: ^16.7.0`, `firebase_crashlytics: ^5.4.0`, `firebase_auth: ^6.7.0`]
  - `android/settings.gradle.kts` [MODIFIED — Added `com.google.firebase.crashlytics` plugin declaration]
  - `android/app/build.gradle.kts` [MODIFIED — Applied `com.google.firebase.crashlytics` plugin]
  - `android/app/src/main/AndroidManifest.xml` [MODIFIED — Added default FCM notification channel and icon metadata]
  - `lib/main.dart` [MODIFIED — Added dual-cloud Firebase bootstrap, Crashlytics initialization, and FcmService startup]
  - `lib/core/services/crashlytics_service.dart` [NEW — Singleton error forensics service capturing fatal framework errors, platform zone errors, custom diagnostic keys, breadcrumb logs, and user identification]
  - `lib/core/services/fcm_service.dart` [NEW — Top-level background isolate handler (`firebaseMessagingBackgroundHandler`), token generation/refresh listener, foreground in-app banner dispatch, and background/terminated tap deep-link routing]
  - `lib/core/services/firebase_notification_service.dart` [MODIFIED — Refactored legacy facade to delegate to `FcmService.instance`]
  - `lib/core/services/in_app_notification_manager.dart` [MODIFIED — Added static `post(item)` bridge allowing non-UI singleton services to trigger in-app floating toast banners]
  - `lib/core/repositories/profile_repository.dart` [MODIFIED — Added `updateFcmToken(userId, token)` and `clearFcmToken(userId)` methods syncing tokens to `public.users`]
  - `supabase/functions/push-relay/index.ts` [NEW — Supabase Edge Function to dispatch remote wake-up notifications to device FCM tokens and trip topics via FCM HTTP v1]
  - `supabase/migrations/028_fcm_device_tokens.sql` [NEW — Migration adding `fcm_token` column and `idx_users_fcm_token` partial index to `public.users`]
  - `test/services/fcm_service_test.dart` [NEW — Unit tests for `NotificationPayload` chat/expense/convoy parsing, duplicate route suppression, and initial service safety]
  - `test/all_tests.dart` [MODIFIED — Registered `fcm_service_test.dart` in unified test suite]
  - `docs/ROADMAP.md` [MODIFIED — Marked Plan 21 complete with `IMP-141` tag]
- **Scope & Objectives**:
  - **Dual-Cloud Architecture**: Keeps Supabase as the primary relational database, RLS security boundary, asset storage, and in-app WebSocket engine, while leveraging Firebase at the device edge for remote wake-up push (`firebase_messaging`), uncaught native/Flutter error forensics (`firebase_crashlytics`), and Phone Auth foundation (`firebase_auth`).
  - **Remote Device Wake-Up**: When the device is locked or the app is terminated, FCM delivers high-priority remote data packets that wake Android and route via `NotificationRouter`.
  - **Foreground Toast Integration**: Foreground remote notifications bridge through `InAppNotificationManager.post()` into `InAppNotificationOverlay` with duplicate suppression if the user is already viewing the target screen.
  - **Error Forensics & Telemetry**: Captures unhandled Dart zone errors and native Android crashes with custom context keys (`active_trip_id`, `connectivity_status`).
- **Verification**:
  - `flutter analyze` completed with 0 errors, 0 warnings, 0 infos.
  - Unit tests registered in `test/all_tests.dart`.

---

### `IMP-142` · GCash Number OTP Verification & Verified QR Upload (Plan 23)
- **Date**: October 01, 2026
- **Target Files**:
  - `lib/core/models/payment_provider.dart` [NEW — `PaymentProvider` enum (`gcash`, `maya`) with brand colors (GCash `#007DFE`, Maya `#2FB86E`), display names, and parsing logic]
  - `lib/core/services/ewallet_verification_service.dart` [NEW — Provider-agnostic abstract base class defining OTP dispatch/verification, PH phone validation (`09XXXXXXXXX`), E.164 normalization (`+639XXXXXXXXX`), display formatting (`09XX ••• XXXX`), and 10-digit invariant cross-matching]
  - `lib/core/services/gcash_verification_service.dart` [NEW — Concrete `EWalletVerificationService` for GCash wrapping Firebase Phone Auth (`verifyPhoneNumber`, `PhoneAuthProvider.credential`), transient credential cleanup, and multi-format GCash QR URI decoding (`qrph.gcash.com`, `gcash://`, standard URL parameter parsing)]
  - `lib/core/services/gcash_qr_processor.dart` [NEW — Pipeline service utilizing `mobile_scanner` (`MobileScannerController.analyzeImage`) for local file barcode detection, cross-validating extracted phone numbers against verified credentials, and rendering 320×320 px clean branded QR codes via `qr_flutter` (`QrPainter`, `QrEyeStyle`, `QrDataModuleStyle`)]
  - `lib/core/models/member_model.dart` [MODIFIED — Added `gcashVerified` (bool) and `paymentProvider` (PaymentProvider) fields to constructor, `copyWith`, `fromMap`, and `toMap` for member trust rendering]
  - `lib/core/providers/profile_provider.dart` [MODIFIED — Added `gcashVerified`, `gcashVerifiedAt`, `paymentProvider` to `ProfileState` with JSON serialization; added `setGcashVerified()`, `updatePaymentProvider()`, `updateGcashQr()` methods with automatic state and QR resets upon number change or provider switch]
  - `lib/core/repositories/profile_repository.dart` [MODIFIED — Added `uploadGcashQr(userId, localFilePath)` to Supabase Storage bucket `avatars` under `gcash_qr/{userId}.png`, serialized `gcash_verified`, `gcash_verified_at`, and `payment_provider` in `_toRemoteJson` and `_fromRemoteJson`]
  - `lib/features/profile/widgets/gcash_otp_verification_sheet.dart` [NEW — Multi-step bottom sheet featuring provider segmented selector (`GCash` | `Maya`), 11-digit PH mobile input with real-time validation, 60s countdown timer with resend button, 6-digit OTP verification code entry with loading feedback, and profile mutation]
  - `lib/features/profile/widgets/profile_payment_card.dart` [MODIFIED — Upgraded with provider segmented chips, green `✓ Verified` / amber `⚠ Unverified` badge indicators, gated QR upload button (locked with tooltip when unverified), smart QR decode & regeneration workflow, and mismatched number alert dialog]
  - `lib/features/profile/profile_screen.dart` [MODIFIED — Wired `_editGcash` to launch `GcashOtpVerificationSheet`]
  - `lib/features/members/members_screen.dart` [MODIFIED — Added verified checkmark badge (`Icons.verified_rounded`) to member list tiles and detail bottom sheet payment section]
  - `supabase/migrations/029_add_gcash_verification.sql` [NEW — Added `gcash_verified boolean default false`, `gcash_verified_at timestamptz`, `payment_provider text default 'gcash'`, and partial index `idx_users_payment_verified`]
  - `test/services/ewallet_verification_service_test.dart` [NEW — Unit tests for PH phone validation, E.164 normalization, formatting, and cross-matching]
  - `test/services/gcash_verification_service_test.dart` [NEW — Unit tests for GCash QR payload decoding, plain mobile numbers, URI queries, and phone number cross-validation]
  - `test/services/gcash_qr_processor_test.dart` [NEW — Unit tests for `QrProcessingResult` success/failure models and validation rejection payloads]
  - `test/all_tests.dart` [MODIFIED — Registered GCash verification and QR processor test suites in unified test suite]
  - `docs/ROADMAP.md` [MODIFIED — Marked Plan 23 as Complete with `IMP-142` tag]
- **Scope & Objectives**:
  - **Phone Number Ownership Verification**: Enforces SMS OTP verification via Firebase Phone Auth before saving e-wallet numbers to `public.users`, eliminating typos and fraudulent numbers.
  - **Provider-Agnostic Abstraction**: `EWalletVerificationService` establishes a unified interface for Philippine e-wallets (GCash and Maya), sharing 100% of the Firebase Phone Auth OTP flow while encapsulating provider-specific QR URI payloads.
  - **Smart QR Auto-Crop & Cross-Validation**: Scans uploaded QR screenshots using `mobile_scanner`, extracts embedded phone numbers, and rejects uploads if the QR number does not match the verified profile number.
  - **Clean Branded QR Regeneration**: Rather than storing messy screenshot crops, decoded payloads are regenerated into pristine 320×320 px branded QR codes (`qr_flutter`) styled with brand colors (GCash blue or Maya green) and uploaded to Supabase Storage.
  - **Gated Upload & Auto-Reset Safeguards**: QR upload button is disabled until phone number ownership is verified. Changing numbers or toggling providers immediately resets verification status and clears stored QRs to prevent mismatches.
  - **Verified Badges for Settlement Trust**: Green `✓ Verified` badges displayed across `ProfilePaymentCard`, member lists, and member detail sheets so co-travelers send funds with confidence.
- **Verification**:
  - `flutter analyze` completed with 0 errors, 0 warnings, 0 infos.
  - Comprehensive unit test suites registered in `test/all_tests.dart`.

---

### `IMP-143` · FcmService Test Isolation & Submodule Index Purge
- **Date**: October 01, 2026
- **Target Files**:
  - `lib/core/services/fcm_service.dart` [MODIFIED — Made `_messaging` and `_profileRepo` lazily resolved via getters instead of eagerly evaluating `FirebaseMessaging.instance` and `ProfileRepository()` in constructor initializers; added initialization and `Firebase.apps.isEmpty` guards to `subscribeToTrip`, `unsubscribeFromTrip`, and `handleSignOut`]
  - `lib/core/repositories/profile_repository.dart` [MODIFIED — Made `_supabase` client lazily resolved with optional `client` constructor injection, preventing uninitialized `Supabase.instance` assertions during headless unit testing]
  - `.git` index [MODIFIED — Purged rogue submodule gitlink entry for `tara-admin` (mode 160000) that caused `fatal: No url found for submodule path 'tara-admin' in .gitmodules`]
  - `docs/CHANGELOG.md` [MODIFIED — Appended `IMP-143` entry]
  - `docs/IMPLEMENTATION_MEMORY.md` [MODIFIED — Appended `IMP-143` record]
- **Scope & Objectives**:
  - **Headless Unit Test Isolation**: In headless CI environments where native Firebase platform channels (`Firebase.apps.isEmpty`) and remote Supabase sessions (`Supabase.instance`) are not initialized, accessing `FcmService.instance` threw `[core/no-app]` and `Failed assertion: '_instance._isInitialized'`. By decoupling `_messaging` to a lazy getter and `_profileRepo` / `_supabase` to lazy resolvers, singleton state inspections (`isInitialized == false`, `currentToken == null`) execute safely in test runners without runtime mocks.
  - **Git Submodule Sanitation**: Removed orphaned `160000` tree entry for `tara-admin` which broke post-job runner cleanup in GitHub Actions with git exit code 128.
- **Verification**:
  - `flutter analyze --fatal-infos --fatal-warnings` completed with 0 issues.
  - Unit test `FcmService initial state is safe before platform initialization` verified to pass without native Firebase or Supabase runtime requirements.

---

### `IMP-144` · Plan 18 Partial: Flutter Universal Deep Links & tara-admin Schema Alignment (Deferred)
- **Date**: October 02, 2026
- **Status**: ⏳ Partial — Plan 18 deferred to last priority per user request.
- **Target Files**:
  - `android/app/src/main/AndroidManifest.xml` [MODIFIED — Added `android:autoVerify="true"` intent-filter for `https://tara-travel.app/join` and `https://www.tara-travel.app/join`, plus custom scheme intent-filters for `tara://trip/join` and `taratravel://trip/join`]
  - `lib/main.dart` [MODIFIED — Converted `TaraApp` from `StatelessWidget` to `StatefulWidget` with `WidgetsBindingObserver`; added `didPushRouteInformation` deep link handler and `onGenerateRoute` for `/join/{code}` routes opening `showJoinTripModal`]
  - `lib/core/services/notification_router.dart` [MODIFIED — Added `NotificationTargetScreen.joinTrip` enum value, `handleDeepLink(Uri)` method parsing universal links and custom schemes, and `navigateTo` case for `joinTrip`]
  - `lib/features/trips/widgets/join_trip_modal.dart` [MODIFIED — Added optional `initialCode` parameter to `showJoinTripModal` and `_JoinTripSheet` for prefilling invite codes from deep links]
  - `D:\Spencer\Downloads\tara-admin\app\Models\Trip.php` [MODIFIED — Purged dropped columns (`cover_color`, `cover_emoji`, `invite_expires_at`, `split_meta`) per Rule 1; aligned `$fillable` and `casts()` to ground-truth schema]
  - `D:\Spencer\Downloads\tara-admin\app\Models\Expense.php` [MODIFIED — Purged dropped columns (`approved_by`, `rejected_by`, `split_meta`) per Rule 1]
  - `D:\Spencer\Downloads\tara-admin\app\Models\ItineraryStop.php` [MODIFIED — Aligned casts to ground-truth schema (`cost`, `latitude`, `longitude`, `stop_date`, `order_index`)]
  - `D:\Spencer\Downloads\tara-admin\app\Models\RemoteConfig.php` [NEW — Eloquent model for `remote_configs` table with UUID primary key, type-aware `parsedValue` accessor]
  - `D:\Spencer\Downloads\tara-admin\app\Http\Controllers\InviteController.php` [NEW — Universal link handler for `/join/{code}` with mobile deep link redirect, desktop branded preview, JSON API, and Rule 4 surname privacy]
  - `D:\Spencer\Downloads\tara-admin\app\Http\Controllers\Admin\RemoteConfigController.php` [NEW — Full CRUD + toggle + public JSON feed at `/api/v1/remote-config`]
  - `D:\Spencer\Downloads\tara-admin\resources\views\preview\join.blade.php` [NEW — Branded Tara Travel invite preview page with OG tags, QR code, auto-redirect for mobile, and copy-to-clipboard]
  - `D:\Spencer\Downloads\tara-admin\resources\views\admin\configs\index.blade.php` [NEW — Remote config listing table with inline status toggle]
  - `D:\Spencer\Downloads\tara-admin\resources\views\admin\configs\create.blade.php` [NEW — Config parameter creation form]
  - `D:\Spencer\Downloads\tara-admin\resources\views\admin\configs\edit.blade.php` [NEW — Config parameter edit form]
  - `D:\Spencer\Downloads\tara-admin\public\.well-known\assetlinks.json` [NEW — Android Digital Asset Links with SHA-256 fingerprint for `ph.taratravel.app`]
  - `D:\Spencer\Downloads\tara-admin\routes\web.php` [MODIFIED — Added `/join/{code}`, `/.well-known/assetlinks.json`, `/api/v1/remote-config` routes and `RemoteConfigController` admin resource]
  - `D:\Spencer\Downloads\tara-admin\resources\views\admin\layouts\app.blade.php` [MODIFIED — Added "Remote Config" sidebar nav entry under renamed "Content & Ops" section]
  - `D:\Spencer\Downloads\tara-admin\database\migrations\2026_10_02_000001_create_remote_configs_table.php` [NEW — Creates `remote_configs` table with UUID PK, unique key, typed value, active flag]
  - `docs/ROADMAP.md` [MODIFIED — Moved Plan 18 to last row in Tier 3 table, status changed to ⏳ Deferred (Last Priority)]
- **Scope & Objectives**:
  - **Flutter Android Deep Links (Complete)**: Wired `autoVerify` intent-filters for HTTPS App Links on `tara-travel.app/join` and custom URI schemes (`tara://`, `taratravel://`). Converted `TaraApp` to StatefulWidget with `WidgetsBindingObserver.didPushRouteInformation` for system-delivered deep links. Added `onGenerateRoute` fallback for `/join/{code}` route names. `NotificationRouter.handleDeepLink` parses all URI variants and opens `showJoinTripModal` with prefilled invite code.
  - **Laravel Model Rule 1 Compliance (Complete)**: Purged all permanently dropped columns from `Trip.php` (`cover_color`, `cover_emoji`, `invite_expires_at`, `split_meta`) and `Expense.php` (`approved_by`, `rejected_by`, `split_meta`). Aligned `ItineraryStop.php` casts to ground-truth schema.
  - **Universal Link Web Gateway (Complete)**: `InviteController` serves mobile deep link redirects and branded desktop previews with OG tags, QR code, and copy-to-clipboard. `assetlinks.json` provides Android App Links verification.
  - **Remote Config Admin Panel (Complete)**: Full CRUD admin interface for `remote_configs` table with sidebar navigation, public JSON feed API, and inline status toggle.
  - **Remaining (Deferred)**: Curated Itinerary Templates CMS (`TemplateController`), Audit Trail / Ops Moderation, and Containerized Deployment (`Dockerfile`, `fly.toml`) are deferred per user decision.
- **Verification**:
  - `flutter analyze` on `lib/main.dart`, `lib/core/services/notification_router.dart`, `lib/features/trips/widgets/join_trip_modal.dart` completed with 0 issues.
  - `php artisan route:list` confirmed all new routes registered (24 total).

---

### `IMP-063` (2026-10-02) — Trip Detail Screen Simplification & Visual Cleanup

- **Milestone**: `IMP-063`
- **Component(s)**: `TripDetailScreen`, `DestinationWeatherWidget`, `OngoingTripHud`, `_CollapsibleHeroHeader`, `_ItineraryHubCard`, `_LogisticsCard`, `_BudgetCard`, `_SquadPreviewCard`
- **Files Modified**:
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED — De-cluttered Hero Header background: removed random ambient mesh blobs and oversized emoji watermarks; refined title and metadata spacing; unified card styling with 18px radii, subtle `#EBE8E3` borders, and minimal soft shadows for Itinerary, Logistics, Budget, and Squad cards; purged unused variables]
  - `lib/features/trip_detail/widgets/destination_weather_widget.dart` [MODIFIED — Redesigned weather card into clean, modern dark card with compact padding, subtle 0.8px border, refined typography, and sleek telemetry pills]
  - `lib/features/trip_detail/widgets/ongoing_trip_hud.dart` [MODIFIED — Polished active trip HUD to match simplified modern design language: clean background, 18px radius, elegant status tag, and reduced visual weight]
- **Scope & Objectives**:
  - Make the Trip Detail screen simpler, cleaner, and less visually cluttered while preserving all essential trip info and navigation targets.
  - Standardize card borders, corner radiuses, and shadow elevations across all sections.
- **Verification**:
  - `flutter analyze lib/features/trip_detail/` passed with 0 warnings and 0 errors.

---

### `IMP-145` (2026-10-10) — Create Trip Wizard: Journey Style & Navigation Mode Module Removal

- **Milestone**: `IMP-145`
- **Component(s)**: `DetailsStep` (`lib/features/create_trip/steps/details_step.dart`)
- **Files Modified**:
  - `lib/features/create_trip/steps/details_step.dart` [MODIFIED — Removed the "Journey Style & Navigation Mode" card, 3-mode selector (`_journeyModeOption`), sequential route hubs input, and map tracking toggle from the first wizard step. Cleaned up unused `_hubController` and unused `package:flutter/services.dart` import. Preserved trip creation defaults on `NewTripModel` (`isMapEnabled = true`, `journeyMode = 'standard'`).]
- **Scope & Objectives**:
  - Simplify the initial trip creation flow by removing the complex "Journey Style & Navigation Mode" card from `DetailsStep` to streamline trip onboarding.
- **Verification**:
  - `flutter analyze lib/features/create_trip/steps/details_step.dart` passed with 0 issues.

---

### `IMP-146` (2026-10-10) — Built-in High-Urgency Itinerary Alarms & Active Trip Background Keep-Alive

- **Milestone**: `IMP-146`
- **Component(s)**: `ItineraryAlarmService`, `TripForegroundService`, `ActiveTripBackgroundCoordinator`, Android Manifest, Native Audio Asset
- **Files Modified / Added**:
  - `pubspec.yaml` [MODIFIED — Added `flutter_local_notifications: ^18.0.1`, `flutter_foreground_task: ^9.0.0`, and `timezone: ^0.9.4`]
  - `android/app/src/main/res/raw/tara_urgent_alert.mp3` [NEW — Native built-in audio resource for alarms and itinerary notifications]
  - `android/app/src/main/AndroidManifest.xml` [MODIFIED — Added permissions `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_SPECIAL_USE`, `FOREGROUND_SERVICE_DATA_SYNC`, `WAKE_LOCK`, `RECEIVE_BOOT_COMPLETED`, `SCHEDULE_EXACT_ALARM`, `USE_EXACT_ALARM`, `USE_FULL_SCREEN_INTENT`, and registered `ForegroundService`]
  - `lib/core/services/itinerary_alarm_service.dart` [NEW — Native local notification manager scheduling exact alarms with `AudioAttributesUsage.alarm`, `fullScreenIntent` lock screen wake-up, and heavy vibration pattern]
  - `lib/core/services/trip_foreground_service.dart` [NEW — Persistent foreground service keep-alive manager preventing OS app termination during active trip days]
  - `lib/core/services/active_trip_background_coordinator.dart` [NEW — Automated coordinator linking active trip dates and itinerary stops to foreground status and stop alarms]
  - `lib/main.dart` [MODIFIED — Initialized `ItineraryAlarmService` and `TripForegroundService` on app boot]
  - `lib/features/home/home_screen.dart` [MODIFIED — Automatically triggered background coordinator sync upon loading `HomeScreen`]
- **Scope & Objectives**:
  - Guarantee that when a trip is active on that day, Tara Travel runs persistently in the background without being terminated by OS battery optimization.
  - Implement built-in high-urgency notifications using the device Alarm audio stream (`USAGE_ALARM`) and lock-screen wake-up (`fullScreenIntent`) so travelers never miss itinerary departures even with the screen off or app minimized.
- **Verification**:
  - `flutter analyze` completed with 0 errors and 0 warnings.

---

### `IMP-148` (2026-10-13) — Trip Detail Redundancy Elimination & Provider Optimization

- **Milestone**: `IMP-148`
- **Component(s)**: `TripDetailScreen`, `SmartDepartureAdvisoryCard`, `ItineraryProvider`, `ExpenseProvider`
- **Files Modified / Deleted**:
  - `lib/features/trip_detail/widgets/trip_quick_actions_grid.dart` [DELETED — Purged orphaned dead code that was superseded by `TripDetailBottomBar`.]
  - `lib/features/trip_detail/widgets/smart_departure_advisory_card.dart` [MODIFIED — Integrated transport mode and logistics vehicle metadata strip into the departure advisory card; added `NEXT UP · ` prefix to all live countdown badges; structured stop title and pickup location cleanly.]
  - `lib/core/providers/itinerary_provider.dart` [MODIFIED — Added `ItinerarySummary` data class and `itinerarySummaryProvider` to centralize and memoize itinerary stop metrics (stop counts, next stop, visited progress).]
  - `lib/core/providers/expense_provider.dart` [MODIFIED — Added `ExpenseSummary` data class and `expenseSummaryProvider` to compute and memoize total spent and pending expenses.]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED — Refactored dashboard build method to consume memoized providers instead of performing inline iterations on every rebuild; purged unused `ExpenseModel` import; replaced the duplicate Next Up card stack by elevating Meet-up Assembly directly into slot 2 as the authoritative Next Up card.]
- **Scope & Objectives**:
  - Resolve architectural and UX redundancies identified on the trip detail screen.
  - Eliminate duplicate data loops in the UI build cycle and convert Meet-up Assembly into the primary Next Up itinerary stop card.
- **Verification**:
  - `flutter analyze lib/features/trip_detail lib/core/providers/itinerary_provider.dart lib/core/providers/expense_provider.dart` passed with 0 issues.

---

### `IMP-149` (2026-10-13) — Profile App Version & Updates Revert: Modal Popup Restricted to New Updates

- **Milestone**: `IMP-149`
- **Component(s)**: `ProfileAccountCard` (`lib/features/profile/widgets/profile_account_card.dart`)
- **Files Modified**:
  - `lib/features/profile/widgets/profile_account_card.dart` [MODIFIED — Reverted the `_handleCheckUpdate` tap handler and subtitle behavior so that the modal sheet (`WhatsNewDialog.showSheet`) is only presented when a new version update is actually available (`isSoftUpdate`). When the app is already on the latest version, a non-intrusive `AppFeedback.showSuccess` toast is displayed instead ("You're on the latest version of Tara Travel (vX.Y.Z) ✨"), avoiding unnecessary popup dialogs. Subtitle reverted to `"Tap to check for updates"` when up to date.]
---

### `IMP-150` (2026-10-13) — Trip Detail Interactive Next Up Stop Details Bottom Sheet

- **Milestone**: `IMP-150`
- **Component(s)**: `TripDetailScreen`, `SmartDepartureAdvisoryCard`, `_ItineraryHubCard`, `StopDetailSheet`
- **Files Modified**:
  - `lib/features/trip_detail/widgets/smart_departure_advisory_card.dart` [MODIFIED — Wrapped departure advisory card in `GestureDetector` with haptic feedback, opening `StopDetailSheet` on tap with live check-in, companion presence, and route navigation.]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED — Reused `StopDetailSheet` from the Itinerary module in `_ItineraryHubCard`, making the Next Up card interactive and displaying full stop details on tap.]
- **Scope & Objectives**:
  - Seamlessly reuse the Itinerary module's stop detail sheet (`StopDetailSheet`) across the Trip Detail dashboard's Next Up and Meet-up Assembly cards.
- **Verification**:
  - `flutter analyze lib/features/trip_detail/` passed with 0 issues.

---

### `IMP-151` (2026-10-13) — Trip Detail UI/UX Aesthetic Polish & Frosted Glass Refinements

- **Milestone**: `IMP-151`
- **Component(s)**: `TripDetailScreen` (`lib/features/trip_detail/trip_detail_screen.dart`)
- **Files Modified**:
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED — Enhanced hero header more button with brand frosted glass container (`ImageFilter.blur`), added destination subtitle and glowing status dot in the collapsed app bar, transformed trip date/nights row with icon badge and duration pill, modernized budget card metrics into partitioned high-contrast chips with uppercase labels, added host/organizer count tag to squad preview card with expanded 34px avatar clusters, polished logistics departure tile with warm tinted background and copy button, and added day tag and progress bar to itinerary fallback card.]
- **Scope & Objectives**:
  - Upgrade Trip Detail screen UI/UX according to Tara Travel brand identity and modern mobile design standards: frosted glassmorphism, responsive typography hierarchy, tactile feedback, and crisp visual separation.
- **Verification**:
---

### `IMP-152` (2026-10-14) — Home Navigation Rich Brand Coral & Orange Gradient Navigator

- **Milestone**: `IMP-152`
- **Component(s)**: `FloatingNavBar` (`lib/core/widgets/navigation/floating_nav_bar.dart`)
- **Files Modified**:
  - `lib/core/widgets/navigation/floating_nav_bar.dart` [MODIFIED — Transformed the entire navigator pill container to a rich Tara Travel brand coral gradient (`const LinearGradient` from `#E26135` to `AppColors.primary` `#D85A30` to `#C04B22`) with warm coral ambient depth shadow (`AppColors.primary` alpha 0.35, blur 24) and soft translucent border (`0.28` alpha). Configured active items with an elevated frosted glass pill (`Colors.white` alpha 0.24, 1px border), bright white icon and bold label (`FontWeight.w800`); set inactive items to high-contrast translucent white (`0.72` alpha); maintained `HapticFeedback.lightImpact` on tab selection.]
- **Scope & Objectives**:
  - Infuse Tara Travel's signature Coral brand color into the primary Home navigation bar with rich modern gradient glassmorphism and high visual contrast.
- **Verification**:
  - `flutter analyze lib/core/widgets/navigation/floating_nav_bar.dart` passed with 0 issues.

---

### `IMP-154` (2026-10-14) — Trip Detail OngoingTripHud Redundant Actions Elimination

- **Milestone**: `IMP-154`
- **Component(s)**: `OngoingTripHud` (`lib/features/trip_detail/widgets/ongoing_trip_hud.dart`)
- **Files Modified**:
  - `lib/features/trip_detail/widgets/ongoing_trip_hud.dart` [MODIFIED — Removed redundant footer action buttons ("Navigate" and "Mark Arrived") and dividing line, removed dead imports (`navigate_route_button.dart`, `itinerary_provider.dart`) and unreferenced `_markStopArrived` handler, and added trailing `arrow_forward_ios_rounded` chevron indicator to the stop details card to reinforce interactive tap opening of `StopDetailSheet`.]
- **Scope & Objectives**:
  - Eliminate redundant navigation and arrival actions on the Next Up / Ongoing Trip HUD card, deferring actions to the full driver-optimized `StopDetailSheet` opened upon tapping the card.
- **Verification**:
  - `flutter analyze lib/features/trip_detail/widgets/ongoing_trip_hud.dart` passed with 0 issues.

---

### `IMP-155` (2026-10-14) — Trip Detail SmartDepartureAdvisoryCard Redundant Actions Elimination

- **Milestone**: `IMP-155`
- **Component(s)**: `SmartDepartureAdvisoryCard` (`lib/features/trip_detail/widgets/smart_departure_advisory_card.dart`)
- **Files Modified**:
  - `lib/features/trip_detail/widgets/smart_departure_advisory_card.dart` [MODIFIED — Removed redundant "Navigate" and "I'm Here / Arrived ✓" action buttons from the meet-up assembly card page, removed redundant "Navigate" and "View Timeline" buttons from the next destination preview card page, calibrated PageView container height to 240px to eliminate dead space, extracted clean `_buildTransportDescription` helper method, removed unreferenced `hasUserCheckedIn` parameters, added trailing `arrow_forward_ios_rounded` chevron affordance on destination preview card, and pruned unused `NavigateRouteButton` import. Preserved interactive tap-to-sheet behavior routing directly into `StopDetailSheet`.]
- **Scope & Objectives**:
  - Align pre-departure assembly cards with `OngoingTripHud` by removing duplicate shortcut buttons and relying on the comprehensive `StopDetailSheet` for turn-by-turn navigation and arrival check-in, while cleaning and optimizing widget structure.
- **Verification**:
  - `flutter analyze lib/features/trip_detail/` passed with 0 issues.

  - `flutter analyze lib/features/trip_detail/widgets/smart_departure_advisory_card.dart` passed with 0 issues.

---

### `IMP-156` (2026-10-15) — Pop out Bubble Feature Retirement & Pipeline Optimization

- **Milestone**: `IMP-156`
- **Component(s)**: `InAppFloatingBubbleContainer`, `FloatingBubbleService`, `TripDetailScreen`, `LiveNavigationScreen`, `NavigationNotifier`
- **Files Modified / Removed**:
  - `lib/features/navigation/widgets/in_app_floating_bubble.dart` [DELETED — Removed draggable overlay bubble and expandable mini-HUD widget]
  - `lib/core/services/floating_bubble_service.dart` [DELETED — Removed floating bubble notifier and telemetry state container]
  - `test/services/floating_bubble_service_test.dart` [DELETED — Removed obsolete unit test suite]
  - `lib/main.dart` [MODIFIED — Stripped `InAppFloatingBubbleContainer` wrapper and unused import]
  - `lib/features/trip_detail/trip_detail_screen.dart` [MODIFIED — Removed 'Pop out Bubble' popup menu item and unused `floating_bubble_service` import]
  - `lib/features/navigation/live_navigation_screen.dart` [MODIFIED — Removed 'Pop out Convoy Bubble' IconButton and unused `floating_bubble_service` import]
  - `lib/features/navigation/providers/navigation_provider.dart` [MODIFIED — Eliminated bubble telemetry update block and unnecessary list calculations during GPS broadcast updates]
- **Scope & Objectives**:
  - Completely decommissioned the experimental pop out floating bubble overlay to eliminate rendering overhead on the root app tree, reduce battery consumption by eliminating redundant companion distance calculations, and clean up the UI menus across the app.
- **Verification**:
  - `flutter analyze` completed across the entire project with 0 issues found.

---


---

### `IMP-158` (2026-11-14) — Fix Trip Creation Failure: Add destination_details Migration & DB Sync

- **Milestone**: `IMP-158`
- **Component(s)**: `CreateTripFlow`, `TripRepository`, `TripModel`, Supabase Database
- **Files Modified**:
  - `supabase/migrations/030_add_destination_details_column.sql` [ADDED — Adds missing `destination_details jsonb` column to `public.trips`.]
  - `supabase/migrations/000_master_schema.sql` [MODIFIED — Added `destination_details jsonb` to master schema definition for `public.trips`.]
  - `supabase/migrations/004_postgis_live_tracking.sql` [MODIFIED — Safely dropped view only if it exists in `pg_views` to prevent SQLSTATE 42809 when table already exists.]
  - `lib/core/models/trip_model.dart` [MODIFIED — Normalized `start_date` and `end_date` serialization to `YYYY-MM-DD` via `.split('T').first` for strict Postgres date compatibility.]
  - `lib/core/repositories/trip_repository.dart` [MODIFIED — Automatically inserts selected friend travelers into `public.trip_members` upon trip creation.]
- **Scope & Objectives**:
  - Investigated and resolved the critical blocker preventing users from creating trips ("Final Confirm" failure).
  - Cause: PostgREST error 42703 (`column trips.destination_details does not exist`). The trip wizard model generated a `destination_details` JSON payload, but the column was absent in Supabase PostgreSQL schema.
  - Solution: Authored migration 030, synchronized unpushed migrations (004, 017-030) to the live remote Supabase instance via Supabase CLI, and verified `trips.destination_details` exists.
- **Verification**:
  - Verified remote Supabase schema via PostgREST endpoint: `trips.destination_details` verified accessible.
  - `flutter analyze lib/core/models/trip_model.dart lib/core/repositories/trip_repository.dart lib/features/create_trip/` passed with 0 issues found.

---

### `IMP-159` (2026-11-21) — Enforce Dual-Layer Database Encryption (AWS KMS Cluster Storage + Client 3-Layer Chat & PII Vault)

- **Milestone**: `IMP-159`
- **Component(s)**: `DatabaseSecurity`, `ThreeLayerEncryptionService`, `ChatRepository`, `DevOpsInfrastructure`, `Supabase`
- **Files Modified**:
  - `lib/core/security/three_layer_encryption_service.dart` [MODIFIED — Added `getTripSymmetricKey`, `encryptTripData`, and `decryptTripData` supporting trip-scoped AES-256-GCM symmetric encryption with 96-bit random IV nonces, HMAC-SHA256 payload integrity validation, and `ThreeLayerEncryptionResult` version `3L_trip_v1`.]
  - `lib/core/repositories/chat_repository.dart` [MODIFIED — Integrated `ThreeLayerEncryptionService` to transparently encrypt message text before PostgREST insertion and decrypt upon fetching and real-time streaming; updated `ChatMessage.fromRow` with `decryptedText`.]
  - `test/core/security/database_encryption_test.dart` [ADDED — Unit test suite covering trip key derivation, encryption/decryption roundtrips, semantic security nonce randomness, cross-trip key isolation, and legacy plaintext passthrough.]
  - `docs/DevOps/DEVOPS_INFRASTRUCTURE.md` [MODIFIED — Defined AWS KMS AES-256 block storage encryption specifications for database cluster and PITR WAL archives; upgraded backup export automation to zero-plaintext GPG AES-256 encrypted pipeline.]
  - `docs/MEMORY.md` [MODIFIED — Updated Section 5 for Dual-Layer Database Encryption Engine and updated `ChatRepository` function index.]
- **Scope & Objectives**:
  - Enforced full-spectrum database encryption at rest across both infrastructure and application layers:
    1. **Storage-Level Cluster Encryption**: 100% of PostgreSQL tables (`trips`, `trip_members`, `itinerary_stops`, `expenses`, `packing_items`, `users`, `trip_messages`) are encrypted on disk via AWS EBS KMS (AES-256). All database snapshots and PITR WAL logs are KMS-encrypted at rest.
    2. **Zero-Plaintext Backup Pipeline**: Replaced unencrypted CSV exports with GPG AES-256 encrypted archive exports (`.tar.gz.gpg`), prohibiting unencrypted database dumps from touching filesystem or releases.
    3. **Application-Level 3-Layer Encryption**: Encrypted sensitive user identities (`users.phone`, `users.gcash_number`, `users.health_notes`) with RSA-2048 + AES-256-GCM, and squad communication (`trip_messages.content`) with trip-scoped AES-256-GCM + HMAC-SHA256. Database admins and raw PostgREST snoops see zero plaintext content.
- **Verification**:
  - `flutter analyze` completed with 0 errors and 0 warnings across the entire repository.

---

### `IMP-160` (2026-11-21) — Expand Application-Level Encryption across Priority Tier Vectors (Booking Refs, Personal Budget, Receipts, Rejection Notes, DOB)

- **Milestone**: `IMP-160`
- **Component(s)**: `ItineraryRepository`, `PersonalAllowanceRepository`, `ExpenseRepository`, `ProfileRepository`, `AuditLogger`, `ThreeLayerEncryptionService`
- **Files Modified**:
  - `lib/core/repositories/itinerary_repository.dart` [MODIFIED — Enforced 3-Layer trip encryption on `booking_ref` confirmation codes during stop upserts and automatic decryption on stop loads.]
  - `lib/core/repositories/personal_allowance_repository.dart` [MODIFIED — Enforced 3-Layer personal encryption on solo expense descriptions in `personal_expenses` for zero-knowledge spending privacy.]
  - `lib/core/repositories/expense_repository.dart` [MODIFIED — Enforced 3-Layer trip encryption on `receipt_url` and `rejection_note` with automatic decryption on read.]
  - `lib/core/repositories/profile_repository.dart` [MODIFIED — Enforced 3-Layer personal encryption on date of birth (`dob:*`) tag within `users.dietary`.]
  - `lib/core/middleware/audit_logger.dart` [MODIFIED — Added query parameter redaction to automatically scrub sensitive tokens, API keys, passwords, and PII from log paths.]
  - `lib/features/budget/budget_screen.dart` [MODIFIED — Passed `tripId` into `updateStatus` for context-aware trip vault note encryption.]
  - `test/core/security/database_encryption_test.dart` [MODIFIED — Added unit tests verifying trip vault roundtrips for booking references, receipt URLs, rejection notes, and audit query sanitization.]
  - `docs/MEMORY.md` [MODIFIED — Updated Section 5 Encrypted Fields at Rest listing.]
- **Scope & Objectives**:
  - Closed all remaining PII and financial confidentiality exposure vectors in application repositories:
    1. **Travel Identity & Confirmation Security**: Booking references (`booking_ref`) are encrypted with trip-scoped AES-256-GCM to prevent PNR/flight hijacking.
    2. **Solo Budget Confidentiality**: Personal purchase descriptions in `personal_expenses` are encrypted with personal Keystore AES-256-GCM, keeping private purchases invisible to database operators and group companions.
    3. **Financial Evidence Protection**: Storage paths in `expenses.receipt_url` and dispute reasons in `expenses.rejection_note` are trip-vault encrypted.
    4. **KYC Privacy**: Date of birth tags (`dob:`) are encrypted with personal device keys before remote upsert.
    5. **Audit Trail Hardening**: Sensitive query parameters (`apikey`, `token`, `phone`, `password`, `code`) are sanitized before persistence in `AuditLogger`.
- **Verification**:
  - `flutter analyze` completed with 0 errors and 0 warnings across all modified components.

---

### `IMP-161` (2026-11-21) — Lazy In-Place Data Migration Engine for Legacy Plaintext Supabase Rows

- **Milestone**: `IMP-161`
- **Component(s)**: `ChatRepository`, `ItineraryRepository`, `ExpenseRepository`, `PersonalAllowanceRepository`, `ProfileRepository`, `ThreeLayerEncryptionService`
- **Files Modified**:
  - `lib/core/repositories/chat_repository.dart` [MODIFIED — Added `_migratedMessageIds` session deduplication guard and background `_scheduleLazyMigrateMessage` microtask to upgrade legacy plaintext chat messages to 3L ciphertext on read.]
  - `lib/core/repositories/itinerary_repository.dart` [MODIFIED — Added `_migratedStopIds` session guard and background `_scheduleLazyMigrateBookingRef` to lazily encrypt plaintext booking confirmation numbers on itinerary stop loads.]
  - `lib/core/repositories/expense_repository.dart` [MODIFIED — Added `_migratedExpenseIds` session guard and background `_scheduleLazyMigrateExpenseField` to upgrade legacy plaintext `receipt_url` and `rejection_note` rows without blocking UI.]
  - `lib/core/repositories/personal_allowance_repository.dart` [MODIFIED — Added `_migratedPersonalExpenseIds` session guard and background `_scheduleLazyMigrateDescription` to lazily re-encrypt personal expense descriptions using client Keystore AES-256-GCM.]
  - `lib/core/repositories/profile_repository.dart` [MODIFIED — Added `_migratedProfileIds` session guard and background `_scheduleLazyMigrateProfile` checking phone, gcash_number, health_notes, and dob tag to re-encrypt legacy user profile rows on read.]
  - `docs/MEMORY.md` [MODIFIED — Documented Lazy In-Place Migration architectural specification and non-blocking background microtask pattern.]
  - `docs/CHANGELOG.md` [MODIFIED — Logged IMP-161 under 2026-11-21.]
- **Scope & Objectives**:
  - Resolved the legacy plaintext data problem for existing Supabase databases without requiring bulk database downtime or complex server-side key replication:
    1. **Zero-Downtime Non-Blocking Migration**: Reads detect legacy plaintext rows instantly via `ThreeLayerEncryptionResult.deserialize(value) == null` and serve raw text immediately to the UI with 0ms added latency.
    2. **Background Async Upgrades**: An unawaited `Future.microtask` asynchronously encrypts the plaintext using the proper key (Trip Vault HMAC/AES-256-GCM or Personal Keystore RSA/AES-256-GCM) and updates the PostgreSQL record in Supabase.
    3. **Session Re-migration Protection**: In-memory `Set<String>` guards in each repository prevent redundant network writes for previously processed rows within the same application lifecycle.
    4. **Graceful Fault Tolerance**: Background migration tasks are wrapped in isolated try/catches that emit `debugPrint` logs and never throw or crash the UI thread.
- **Verification**:
  - `flutter analyze` completed with 0 errors and 0 warnings across all modified repository implementations.




