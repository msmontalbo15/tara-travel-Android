# 🧠 TARA TRAVEL — ARCHITECTURAL MEMORY & AI GROUND TRUTH
> **AUTHORITATIVE CONTEXT FOR AI ASSISTANTS & CORE DEVELOPERS**  
> **Status**: Production Verified  
> **Last Synced**: October 2026  
> **Scope**: Complete Database Schema, Stored Functions, RPCs, Repositories, State Providers, Security Invariants, Feature Implementations, Software Design Patterns & REST Standards.

---

## 1. 🏗️ SYSTEM SPECIFICATIONS & TECH STACK

| Component | Technology | Version / Standard | Architectural Role |
| :--- | :--- | :--- | :--- |
| **Framework** | Flutter (Dart SDK) | `>=3.2.0 <4.0.0` | Cross-platform client targeting Android & iOS |
| **State Management** | `flutter_riverpod` | `^3.3.1` | MVI / MVVM state architecture via Notifiers & Providers |
| **Remote BaaS** | `supabase_flutter` | `^2.12.2` | PostgreSQL 15, PostgREST CRUD, Realtime WebSockets (Single Source of Truth) |
| **Secure Keystore** | `flutter_secure_storage` | `^10.3.1` | Android Keystore (`EncryptedSharedPreferences`) & iOS Keychain |
| **Network State** | `connectivity_plus` | `^6.1.3` | Reactive network connectivity monitoring |
| **Cryptography** | `pointycastle`, `encrypt`, `crypto` | `^3.9.1`, `^5.0.3`, `^3.0.6` | 3-Layer RSA-2048 + AES-256-GCM + TLS 1.3 |
| **API Client** | `dio` + `http` | `^5.9.2` / `^1.6.0` | Gateway interceptor, token rotation, audit logging |
| **Maps & Geo** | `flutter_map`, `latlong2`, `geolocator`, `location` | `^7.0.2`, `^0.9.1`, `^14.0.1`, `^8.0.1` | Free OpenStreetMap rendering, PostGIS live ride tracking, Nominatim PH geocoding |
| **Camera QR Scanner** | `mobile_scanner` | `^7.4.0` | Hardware-accelerated MLKit (Android) / AVFoundation (iOS) QR & barcode scanning |

---

## 2. 🗄️ SUPABASE DATABASE SCHEMAS (17 ACTIVE TABLES)

```sql
-- 1. USERS
public.users (
  id uuid primary key,                     -- matches auth.users.id
  email text,
  full_name text,                          -- fallback name
  display_name text,                       -- primary display name
  avatar_url text,
  phone text,                              -- encrypted at rest (3-Layer)
  gcash_number text,                       -- encrypted at rest (3-Layer)
  gcash_qr_url text,
  fcm_token text,                          -- Firebase Cloud Messaging device push token
  gcash_verified boolean default false,    -- Phone Auth OTP verification status
  gcash_verified_at timestamptz,           -- Timestamp of verification
  payment_provider text default 'gcash',   -- 'gcash' | 'maya'
  bio text,
  blood_type text,
  home_city text,
  allergies text[],
  dietary text[],                          -- tags: country:*, region:*, privacy:hide_surname
  share_health_with_org boolean default false,
  hide_surname boolean not null default false,
  is_online boolean default false,
  last_seen timestamptz,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- 2. USER SETTINGS
public.user_settings (
  user_id uuid primary key references public.users(id) on delete cascade,
  dark_mode boolean default false,
  push_notifications boolean default true,
  biometric_login boolean default false,
  sms_alerts boolean default false,
  hide_surname boolean not null default false,
  updated_at timestamptz default now()
);

-- 3. USER DEVICES
public.user_devices (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users(id) on delete cascade,
  device_token text not null,
  platform text check (platform in ('android','ios','web')),
  last_active timestamptz default now(),
  created_at timestamptz default now()
);

-- 4. FRIENDS (Reciprocal Social Graph)
public.friends (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users(id) on delete cascade,
  friend_id uuid references public.users(id) on delete cascade,
  status text not null check (status in ('pending', 'accepted', 'rejected', 'blocked')),
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  unique (user_id, friend_id)
);

-- 5. TRIPS (Authoritative Remote Source)
public.trips (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  destination text not null,               -- Dart: destination ('TBD' fallback if omitted by user in Create Trip flow)
  start_date timestamptz not null,         -- Dart: fromDate
  end_date timestamptz not null,           -- Dart: toDate
  type text not null check (type in ('beach','city','adventure','nature','cultural','heritage','pilgrimage','business','other')),
  budget numeric(12,2) not null default 0, -- Dart: totalBudget
  split_method text not null default 'equal' check (split_method in ('equal','custom','percentage','fixed')),
  owner_id uuid references public.users(id) on delete cascade,
  status text not null default 'planned' check (status in ('draft','planned','ongoing','completed','archived')),
  invite_code text unique,
  departure_point text,
  departure_lat double precision,
  departure_lng double precision,
  departure_map_url text,
  destination_details jsonb,               -- JSONB: {map_enabled: bool, journey_mode: 'standard'|'adventure'|'multi_point', hubs: string[]}
  transport_mode text,
  transport_meta jsonb,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- 6. TRIP MEMBERS
public.trip_members (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  user_id uuid references public.users(id) on delete cascade,
  role text not null default 'member' check (role in ('organizer','treasurer','navigator','buyer','documenter','member')),
  roles text[] default array['member']::text[],
  is_online boolean default false,
  last_seen timestamptz,
  is_location_sharing_paused boolean default false,
  status text not null default 'approved' check (status in ('pending','approved','rejected')),
  joined_at timestamptz default now(),
  updated_at timestamptz default now(),
  unique (trip_id, user_id)
);

-- 7. ITINERARY STOPS
public.itinerary_stops (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  title text not null,                     -- Map to stop title/name
  name text,
  description text,
  notes text,
  stop_date date,
  time_start text,
  time_end text,
  location text,
  address text,
  lat double precision,
  lng double precision,
  cost_estimate numeric(10,2) default 0,
  type text not null check (type in ('hotel','activity','food','transport','custom')),
  booking_ref text,
  visited_at timestamptz,
  checked_in_data jsonb default '{}'::jsonb,
  day_number integer default 1,
  sort_order integer default 0,
  assigned_user_id uuid references public.users(id) on delete set null,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- 8. PACKING ITEMS
public.packing_items (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  name text not null,                      -- DB: name / item_name
  category text not null,                  -- essentials, clothing, toiletries, gadgets, documents, medicines, food, others, or custom
  sub_category text,                       -- user-defined custom sub-category (e.g. Breakfast Menu, Tops, Skincare)
  is_checked boolean default false,
  is_ai_suggested boolean default false,
  is_custom boolean default false,
  assigned_user_id uuid references public.users(id) on delete set null,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- 10. EXPENSES
public.expenses (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  description text not null,
  amount numeric(10,2) not null,
  category text not null check (category in ('hotel','food','activities','transport','custom')),
  paid_by_user_id uuid references public.users(id) on delete set null,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  receipt_url text,
  rejection_note text,
  approved_by uuid references public.users(id) on delete set null,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- 10A. TRIP PERSONAL ALLOWANCES (Plan 9 — Dual-Lens Personal Budget)
public.trip_personal_allowances (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid not null references public.trips(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  total_allowance numeric(12,2) not null default 0.00,
  emergency_buffer_percent numeric(4,2) not null default 0.10,
  cash_on_hand numeric(12,2) not null default 0.00,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (trip_id, user_id)
);

-- 10B. PERSONAL EXPENSES (Plan 9 — Private Solo Spending & Multi-Channel Payment)
public.personal_expenses (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid not null references public.trips(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  description text not null,
  amount numeric(12,2) not null,
  category text not null default 'custom',
  payment_mode text not null default 'cash', -- 'cash', 'ewallet' (GCash/Maya), 'maribank', 'card', fallback 'digital'
  date timestamptz not null default now(),
  created_at timestamptz not null default now()
);

-- 11. SETTLEMENTS
public.settlements (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  payer_id uuid references public.users(id) on delete cascade,
  payee_id uuid references public.users(id) on delete cascade,
  amount numeric(10,2) not null,
  is_settled boolean default false,
  settled_at timestamptz,
  payment_method text,
  proof_photo_url text,
  created_at timestamptz default now()
);

-- 12. CONTRIBUTIONS
public.contributions (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  user_id uuid references public.users(id) on delete cascade,
  amount numeric(10,2) not null,
  paid_at timestamptz default now(),
  receipt_url text,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  payment_reference text,
  created_at timestamptz default now()
);

-- 13. TRIP MESSAGES (Live Chat & Rich Embed Activity Hub)
public.trip_messages (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  user_id uuid references public.users(id) on delete cascade,
  sender_name text not null,
  content text not null,
  message_type text default 'text',        -- 'text', 'poll', 'announcement', 'quick_travel', 'itinerary_snippet', 'expense_request', 'packing_alert', 'location_drop', 'media', 'tara_bot'
  media_url text,
  metadata jsonb default '{}'::jsonb,      -- Rich embed payload (stop_id, expense_id, item_id, lat/lng, briefing items)
  reactions jsonb default '{}'::jsonb,     -- Emoji reactions map: {"👍": ["user_id_1"], "❤️": ["user_id_2"]}
  is_pinned boolean default false,
  poll_id uuid references public.trip_polls(id) on delete set null,
  created_at timestamptz default now()
);

-- 13A. TRIP POLLS (Interactive In-Chat Decision Making)
public.trip_polls (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid not null references public.trips(id) on delete cascade,
  creator_id uuid not null references public.users(id) on delete cascade,
  creator_name text not null default 'Anonymous',
  question text not null,
  options jsonb not null default '[]'::jsonb,
  category text not null default 'custom' check (category in ('food', 'departure', 'activity', 'budget', 'custom')),
  allow_multiple boolean not null default false,
  is_closed boolean not null default false,
  winner_option_id text,
  created_at timestamptz not null default now(),
  closed_at timestamptz
);

-- 13B. TRIP POLL VOTES (Undoable & Optimistic)
public.trip_poll_votes (
  id uuid primary key default gen_random_uuid(),
  poll_id uuid not null references public.trip_polls(id) on delete cascade,
  trip_id uuid not null references public.trips(id) on delete cascade,
  user_id uuid not null references public.users(id) on delete cascade,
  voter_name text not null default 'Anonymous',
  option_id text not null,
  created_at timestamptz not null default now(),
  constraint unique_user_poll_option unique (poll_id, user_id, option_id)
);
-- Invariant: Votes are toggle-undoable by tapping the voted option again,
-- supported by PollsNotifier optimistic local mutation and automatic rollback.

-- 14. ACTIVITY LOG
public.activity_log (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  user_id uuid references public.users(id) on delete set null,
  action_type text not null,
  description text not null,
  metadata jsonb,
  created_at timestamptz default now()
);

-- 15. NOTIFICATIONS
public.notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users(id) on delete cascade,
  trip_id uuid references public.trips(id) on delete cascade,
  title text not null,
  body text not null,
  type text not null,
  is_read boolean default false,
  data jsonb,
  created_at timestamptz default now()
);

-- 16. DESTINATIONS (Migration 002, 027)
public.destinations (
  id uuid primary key default uuid_generate_v4(),
  name text not null,
  country text default 'Philippines',
  distance_from_metro text,
  best_mode text,
  avg_cost_range text,
  photo_emoji text default '🌏',
  tag text default 'General',
  description text,
  is_trending boolean default false,
  is_weekend_getaway boolean default false,
  is_recommended boolean default false,
  recommended_reason text,
  best_time_to_visit text default 'Year-round',
  image_url text,
  latitude double precision,
  longitude double precision,
  trip_type text default 'sightseeing_tours',
  created_at timestamptz default now()
);

-- 17. MEMBER LOCATIONS (Live Map Presence)
public.member_locations (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade,
  user_id uuid references public.users(id) on delete cascade,
  latitude double precision not null,
  longitude double precision not null,
  updated_at timestamptz default now(),
  unique (trip_id, user_id)
);

-- 18. TRIP PERSONAL ALLOWANCES (Migration 023)
public.trip_personal_allowances (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade not null,
  user_id uuid references auth.users(id) on delete cascade not null,
  total_allowance numeric(12,2) not null default 0.00,
  emergency_buffer_percent numeric(4,2) not null default 0.10,
  cash_on_hand numeric(12,2) not null default 0.00,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (trip_id, user_id)
);

-- 19. PERSONAL EXPENSES (Solo Out-of-Pocket Purchases - Migration 023)
public.personal_expenses (
  id uuid primary key default gen_random_uuid(),
  trip_id uuid references public.trips(id) on delete cascade not null,
  user_id uuid references auth.users(id) on delete cascade not null,
  description text not null,
  amount numeric(12,2) not null,
  category text not null default 'custom',
  payment_mode text not null default 'cash' check (payment_mode in ('cash', 'digital')),
  date timestamptz not null default now(),
  created_at timestamptz not null default now()
);

-- 20. APP VERSIONS & REMOTE CONFIG (Migration 026)
public.app_versions (
  id uuid primary key default gen_random_uuid(),
  platform text not null default 'android' check (platform in ('android', 'ios', 'web')),
  min_supported_version text not null,
  latest_version text not null,
  force_update_url text,
  maintenance_mode boolean not null default false,
  maintenance_title text default 'Under Scheduled Maintenance',
  maintenance_message text default 'We are currently performing routine system upgrades to improve Tara Travel. Please check back shortly.',
  estimated_back_online timestamptz,
  release_notes text default 'General performance improvements and bug fixes.',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 21. DESTINATIONS (Migration 027)
public.destinations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  country text not null default 'Philippines',
  distance_from_metro text,
  best_mode text,
  avg_cost_range text,
  photo_emoji text,
  tag text,
  description text,
  is_trending boolean not null default false,
  is_weekend_getaway boolean not null default false,
  is_recommended boolean not null default false,
  recommended_reason text,
  best_time_to_visit text,
  image_url text,
  latitude double precision,
  longitude double precision,
  trip_type text default 'sightseeing_tours',
  created_at timestamptz not null default now()
);
-- RLS: public read (anyone can browse destinations)
```

---

## 3. ⚡ DATABASE FUNCTIONS, PROCEDURES & TRIGGERS (RPC)

All PostgreSQL functions are implemented with `SECURITY DEFINER` where required to bypass recursive RLS evaluations safely.

### 1. RLS Security Functions
- **`public.is_trip_member(p_trip_id uuid) -> boolean`**  
  Checks if `auth.uid()` has an approved row in `public.trip_members` or owns the trip.
- **`public.user_owns_trip(p_trip_id uuid) -> boolean`**  
  Checks if `auth.uid()` matches `public.trips.owner_id`.
- **`public.user_can_access_trip(p_trip_id uuid) -> boolean`**  
  Returns `true` if `user_owns_trip(p_trip_id)` OR `is_trip_member(p_trip_id)`.
- **`public.user_is_trip_organizer(p_trip_id uuid) -> boolean`** *(Migration 018)*  
  Checks if `auth.uid()` is the trip owner OR has an approved `organizer` role in `public.trip_members`. Prevents RLS recursion when evaluating organizer management permissions.

### 2. User & Auth Automation Functions
- **`public.handle_new_user()`** *(Trigger on `auth.users`)*  
  Automatically inserts a matching profile row in `public.users` and default row in `public.user_settings` when a new Supabase auth user registers.
- **`public.check_user_registered(p_email text) -> boolean`** *(RPC)*  
  Allows safe, pre-flight registration verification for Google Sign-In confirmation dialogs.
- **`public.set_updated_at()`** *(Trigger function)*  
  Updates the `updated_at` column to `now()` across all mutating tables (`users`, `trips`, `friends`, `expenses`, `itinerary_stops`).

### 3. Trip & Collaboration RPCs
- **`public.join_trip_by_code(p_invite_code text) -> jsonb`** *(RPC, Migration 019)*  
  Finds the trip by sanitized invite code (regex stripping hyphens/spaces), ensures caller's profile exists in `public.users` to prevent FK failures, handles re-application if previously rejected, detects already-approved and pending members returning exact status without duplicates, fans out in-app notifications (`trip_join_request`) to all organizers/owners, logs activity, and returns `{ success, trip_id, trip_name, status, already_member, already_pending }`.
- **`public.approve_member(p_trip_id uuid, p_member_uid uuid) -> jsonb`** *(RPC, Migration 017)*  
  Allows organizers/owners to approve a pending member, updates `status = 'approved'`, inserts `trip_approved` notification to the applicant, and logs activity.
- **`public.update_member_roles(p_trip_id uuid, p_member_uid uuid, p_roles text[]) -> jsonb`** *(RPC, Migration 018)*  
  Allows organizers/owners to assign and update member roles atomically. Validates roles against the enum domain, updates `public.trip_members.roles`, sends in-app `role_updated` notification to the affected member, and records an activity log entry.
- **`public.reject_or_remove_member(p_trip_id uuid, p_member_uid uuid, p_reason text) -> jsonb`** *(RPC, Migration 017)*  
  Deletes `trip_members` row, sends notification (`trip_rejected` or `member_removed`), and logs activity. Cannot be used on trip owner.
- **`public.leave_trip(p_trip_id uuid) -> jsonb`** *(RPC, Migration 017)*  
  Allows a non-owner member to leave a trip voluntarily and writes activity log.
- **`public.log_expense_activity()`** *(Trigger on `public.expenses`)*  
  Automatically logs an `expense_added` or `expense_updated` entry into `public.activity_log`.
- **`public.handle_user_offline()`** *(Presence sweep)*  
  Updates `is_online = false` and `last_seen = now()` when a user disconnects.

---

## 4. 🚫 AI HALLUCINATION BLACKLIST (PERMANENTLY DROPPED)

> [!CAUTION]
> The following tables and columns were dropped in schema cleanup migrations `012`, `014`, `015`, and `016`. **NEVER** write SQL or Dart queries referencing these fields:

| Entity | Dropped / Hallucinated Identifier | Correct Replacement / Behavior |
| :--- | :--- | :--- |
| `trips` | `destination_lat`, `destination_lng` | Dropped. Use `departure_lat/lng` or `destination_details` (jsonb). |
| `trips` | `invite_expires_at` | Dropped. Invite codes are permanent per trip. |
| `trips` | `cover_image_url`, `discord_channel_id`, `cover_color`, `cover_emoji` | Dropped. Theme color & emoji derived dynamically from `type` / `trip_type` via `AppTripTypes`. |
| `itinerary_stops` | `duration_min`, `google_place_id`, `photo_url`, `created_by` | Dropped. Use `location`, `booking_ref`, `time_start`, `time_end`. |
| `packing_items` | `quantity`, `notes`, `created_by`, `checked_by`, `checked_at` | Dropped. Use `is_checked`, `is_custom`, `assigned_to_user_id`. |
| `expenses` | `split_meta`, `rejected_by` | Dropped. Use `rejection_note`, `approved_by`. |
| `trip_messages` | `media_type`, `reply_to_id`, `is_edited`, `edited_at` | Dropped. Use `message_type`, `media_url`. |
| `user_settings` | `email_notifications`, `mpin_hash`, `mpin_salt`, `profile_visibility` | Dropped. Clean user settings model. |
| **`friendships`** | **TABLE PERMANENTLY DROPPED** | Use **`public.friends`** exclusively. |

---

## 5. 🛡️ DUAL-LAYER DATABASE ENCRYPTION & SECURITY ENGINE

```
Client Tier                         Database Storage Tier               Transport Tier
┌────────────────────────────────┐  ┌────────────────────────────────┐  ┌──────────────────────┐
│ Application 3-Layer Encryption │  │ Cluster Storage Encryption     │  │ Layer 3 (Transport)  │
│ • User PII: RSA-2048 + AES-GCM │─▶│ • AWS EBS KMS (AES-256) Disk   │─▶│ TLS 1.3 / HTTPS      │
│ • Chat Vault: Trip AES-256-GCM │  │ • Encrypted PITR WAL & Backups │  │ Supabase PostgREST   │
│ • Android Keystore/iOS Keychain│  │ • 100% Data Encrypted at Rest  │  │ Realtime WebSockets  │
└────────────────────────────────┘  └────────────────────────────────┘  └──────────────────────┘
```

1. **Database Cluster Storage-Level Encryption (AES-256 KMS)**:
   - **Full At-Rest Disk Coverage**: 100% of all database tables (`trips`, `trip_members`, `itinerary_stops`, `expenses`, `packing_items`, `users`, `trip_messages`) are encrypted on physical storage blocks via AWS EBS gp3 volume encryption managed by AWS KMS (AES-256).
   - **Backups & WAL Logs**: All Point-In-Time-Recovery (PITR) write-ahead logs, daily snapshots, and GitHub Actions exported dumps are encrypted with AES-256 (GPG symmetric `AES256` cipher with customer-managed keys) before cold persistence. Zero plaintext dumps permitted.
   - **Transport Security**: TLS 1.3 enforced across all PostgREST endpoints, Supabase Realtime channels, and database connection poolers.

2. **Application-Level 3-Layer Encryption (`ThreeLayerEncryptionService`)**:
   - `init()`: Generates/loads client RSA-2048 keypair and symmetric master key from `FlutterSecureStorage` (Android Keystore / iOS Keychain).
   - `encryptData(String plainText) -> Future<String>` / `decryptData(String cipherText) -> Future<String>`: Protects personal sensitive PII using asymmetric RSA signature + AES-256-GCM (`users.phone`, `users.gcash_number`, `users.health_notes`).
   - `encryptTripData(String tripId, String plainText) -> Future<String>` / `decryptTripData(String tripId, String cipherText) -> Future<String>`: Protects squad communications (`trip_messages.content`) before insertion into PostgreSQL. Derives a deterministic 256-bit AES-GCM key scoped to the trip ID, generating a fresh 96-bit random nonce per message with an HMAC-SHA256 payload integrity tag.
   - Backward compatible: If a database record is legacy plaintext, decryption returns raw text seamlessly without crashing.

3. **Encrypted Fields at Rest**:
   - `users.phone` (3-Layer Personal RSA-2048 + AES-256-GCM)
   - `users.gcash_number` (3-Layer Personal RSA-2048 + AES-256-GCM)
   - `users.health_notes` (3-Layer Personal RSA-2048 + AES-256-GCM)
   - `users.dietary['dob:*']` (3-Layer Personal RSA-2048 + AES-256-GCM)
   - `personal_expenses.description` (3-Layer Personal RSA-2048 + AES-256-GCM)
   - `trip_messages.content` (3-Layer Trip-Scoped AES-256-GCM + HMAC-SHA256)
   - `itinerary_stops.booking_ref` (3-Layer Trip-Scoped AES-256-GCM + HMAC-SHA256)
   - `expenses.receipt_url` (3-Layer Trip-Scoped AES-256-GCM + HMAC-SHA256)
   - `expenses.rejection_note` (3-Layer Trip-Scoped AES-256-GCM + HMAC-SHA256)
   - `audit_logger` query parameter scrubbing (`***REDACTED***` for keys, tokens, pins, credentials)
   - 100% of all tables & columns physically encrypted on disk blocks by AWS KMS AES-256 at the storage layer.

5. **Lazy In-Place Plaintext-to-Ciphertext Migration Engine**:
   - **Strategy**: Zero-downtime, non-blocking lazy migration pattern for existing database rows created prior to full application-layer encryption.
   - **Detection**: On read, each encrypted repository checks `ThreeLayerEncryptionResult.deserialize(value) == null`. If true and value is non-empty, the field contains legacy plaintext.
   - **Zero Latency**: Deserialized raw plaintext is served immediately to UI/domain models so users experience 0ms UI delay.
   - **Background Microtask**: An unawaited `Future.microtask` asynchronously encrypts the plaintext with the appropriate key (`encryptTripData` for trip-scoped fields; `encryptData` for personal Keystore fields) and pushes the ciphertext to Supabase via PostgREST `.update()`.
   - **Session Deduplication Guard**: In-memory `Set<String>` per repository prevents redundant updates for the same row during a single session.
   - **Covered Repositories**: `ChatRepository` (`trip_messages.content`), `ItineraryRepository` (`itinerary_stops.booking_ref`), `ExpenseRepository` (`expenses.receipt_url`, `expenses.rejection_note`), `PersonalAllowanceRepository` (`personal_expenses.description`), and `ProfileRepository` (`users.phone`, `users.gcash_number`, `users.health_notes`, `users.dietary['dob:*']`).

6. **Session Cold-Start Hydration**:
   - `SecureSessionRepository.instance.restoreSession()` executes in `main.dart` *before* `runApp()`.
   - On success: `DatabaseService.instance.switchUser(restoredUser.id)` pre-routes the local Sembast partition to prevent cold-start flicker.

---

## 6. 📦 CORE REPOSITORIES & SERVICES FUNCTION INDEX

### 1. `TripRepository` (`lib/core/repositories/trip_repository.dart`)
- `Future<List<TripModel>> getTrips()` — Pure remote query joining `trip_members` and `expenses`. Deduplicates by ID.
- `Future<TripModel?> getTripById(String tripId)` — Remote query for a single trip.
- `Future<void> createTrip(TripModel trip)` — Upserts user profile, inserts trip row, adds owner as organizer in `trip_members`.
- `Future<void> updateTrip(TripModel trip)` — Updates mutable trip fields in Supabase.
- `Future<void> archiveTrip(String tripId)` — Soft-deletes (`status = 'archived'`).
- `Future<void> unarchiveTrip(String tripId)` — Restores trip (`status = 'planned'`).
- `Future<void> deleteTrip(String tripId)` — Hard-deletes trip from Supabase.
- `Future<void> joinTripByCode(String code)` — Calls RPC `join_trip_by_code` with fallback direct insertion.
- `Future<String> regenerateInviteCode(String tripId)` — Generates fresh 6-char code and updates trip.
- `Future<void> updateMemberRoles(String tripId, String memberId, List<MemberRole> newRoles)` — Updates roles and logs activity.
- `Future<void> approveMember(String tripId, String memberId)` — Sets member status to `approved`.
- `Future<void> rejectMember(String tripId, String memberId)` — Deletes member row.

### 2. `AuthRepository` (`lib/core/repositories/auth_repository.dart`)
- `Future<bool> isUserRegistered(String email)` — Checks email presence via RPC `check_user_registered`.
- `Future<User?> signInWithGoogle({onConfirmNewAccount})` — Native Google Sign-In with ID token exchange and OAuth fallback.
- `Future<User?> waitForSession({timeout})` — Blocks until an async auth event fires.
- `Future<void> signOut()` — Clears Google Sign-In and Supabase auth sessions.
- `User? get currentUser` — Synchronous current user getter.
- `Stream<AuthState> get authStateChanges` — Supabase auth stream.

### 3. `ChatRepository` (`lib/core/repositories/chat_repository.dart`)
- `Future<List<ChatMessage>> getMessages(String tripId, {int limit})` — Direct PostgREST query on `trip_messages` with automatic 3-Layer decryption.
- `Stream<List<ChatMessage>> messagesStream(String tripId)` — Live Supabase Realtime stream for trip chat with real-time 3-Layer decryption.
- `Future<ChatMessage?> sendMessage({tripId, text, senderName})` — Encrypts message content via 3-Layer trip-scoped encryption before inserting into `trip_messages`.
- `Future<void> deleteMessage(String messageId)` — Remote delete where `id = messageId AND user_id = uid`.

### 4. `ExpenseRepository` (`lib/core/repositories/expense_repository.dart`)
- `Future<List<ExpenseModel>> getExpenses(String tripId)` — Direct Supabase query ordered by `created_at DESC`.
- `Future<void> addExpense(String tripId, ExpenseModel expense)` — Direct PostgREST insert into `expenses`.
- `Future<void> updateStatus(String expenseId, ExpenseStatus status, {note})` — Updates `status`, `rejection_note`, `approved_by` in Supabase.
- `Future<void> deleteExpense(String expenseId)` — Direct remote delete from `expenses`.

### 5. `FriendRepository` (`lib/core/repositories/friend_repository.dart`)
- `Future<List<FriendModel>> getFriends()` — Queries accepted friends with live presence (`is_online`, `last_seen`).
- `Future<List<FriendModel>> getIncomingRequests()` — Queries pending inbound friend requests with caller presence.
- `Future<List<FriendModel>> getOutgoingRequests()` — Queries pending outbound friend requests sent by the current user.
- `Future<List<FriendModel>> searchUsers(String query)` — Fuzzy search by `display_name`, `email`, or ID, cross-referencing and returning exact relationship status (`none`, `pending`, `incoming`, `accepted`).
- `Future<FriendModel?> lookupUser(String codeOrIdOrName)` — Resolves single user by exact ID, display name, or email with relationship status.
- `Future<void> sendRequest(String friendId)` — Directional upsert (`user_id = currentUserId, friend_id = friendId, status = 'pending'`).
- `Future<void> acceptRequest(String requesterId)` — Updates inbound row and upserts reciprocal row to `accepted`.
- `Future<void> rejectRequest(String friendId)` / `cancelRequest()` / `removeFriend()` — Deletes reciprocal friend rows.
- `Future<String> addFriendByCode(String codeOrId)` — Looks up user by UUID/name/email and sends/accepts request.
- `Future<Map<String, dynamic>?> getCurrentUserProfile()` — Public profile payload for QR sharing.

### 6. `ItineraryRepository` (`lib/core/repositories/itinerary_repository.dart`)
- `Future<List<ItineraryStop>> getStops(String tripId)` — Direct Supabase query ordered by `day_number`, `sort_order`.
- `Future<List<ItineraryDay>> getItinerary(String tripId, {startDate, endDate})` — Builds accurate chronological days aligned to the trip's date range (`fromDate` to `toDate`) and groups stops into day clusters.
- `Future<void> saveItineraryDay(String tripId, ItineraryDay day)` — Direct PostgREST upsert to `itinerary_stops`.
- `Future<void> deleteStop(String stopId)` — Direct delete from `itinerary_stops`.
- `Future<void> deleteStops(List<String> stopIds)` — Direct batch delete from `itinerary_stops`.
- `Future<void> deleteStopsBeyondDay(String tripId, int maxDayNumber)` — Cleans up remote orphaned stops when trip duration is shortened.

### 7. `PackingRepository` (`lib/core/repositories/packing_repository.dart`)
- `Future<List<PackingCategory>> getCategories(String tripId)` — Direct fetch from `public.packing_items` + auto default seed.
- `Future<void> toggleItem(String itemId, bool checked)` — Direct PostgREST update to `packing_items`.
- `Future<PackingItem> addItem({tripId, category, name, ...})` — Inserts item into `packing_items` (prohibits dropped `created_by` column).
- `Future<void> deleteItem(String itemId)` — Direct delete from `packing_items`.
- `Future<void> deleteCategory(String tripId, String categoryId)` — Deletes category items from `packing_items`.
- `Future<List<PackingTemplate>> getTemplates()` — Prebuilt templates + custom in-memory templates.
- `Future<void> applyTemplate({tripId, template})` — Batches template items into `packing_items`.
- `Future<void> sendPackingReminder(...)` — Dispatches in-app notification via `public.notifications`.

### 8. `ProfileRepository` (`lib/core/repositories/profile_repository.dart`)
- `Future<Map<String, dynamic>?> getRemoteProfile(String userId)` — Direct Supabase read with 3-Layer decryption.
- `Future<void> saveRemoteProfile(String userId, Map<String, dynamic> data)` — Direct Supabase upsert with 3-Layer encryption.
- `Future<String?> uploadAvatar(String userId, String localFilePath)` — Uploads image to Supabase Storage bucket `avatars` (`{userId}/profile.{ext}`) with cache-busting timestamp and returns public URL.

### 9. `PersonalAllowanceRepository` (`lib/core/repositories/personal_allowance_repository.dart`)
- `Future<PersonalAllowanceModel?> getPersonalAllowance(String tripId, String userId)` — Reads user-isolated allowance configuration and personal expenses from `trip_personal_allowances` and `personal_expenses`.
- `Future<void> savePersonalAllowance(PersonalAllowanceModel allowance)` — Upserts personal budget target, 10% emergency buffer, and cash on hand.
- `Future<void> addPersonalExpense(PersonalExpenseItem expense)` — Inserts solo private purchase into `personal_expenses` (zero group split pollution).
- `Future<void> deletePersonalExpense(String expenseId)` — Removes solo personal expense.

### 10. `DestinationRepository` (`lib/core/repositories/destination_repository.dart`)
- `Future<List<DestinationModel>> getDestinations()` — Fetches all rows from `public.destinations` ordered alphabetically. Falls back to curated `defaultPhilippineDestinations` constant list (14 entries) when offline or table is empty.

### 11. Core Infrastructure Services
- **`SecureSessionRepository.instance`** (`lib/core/auth/data/secure_session_repository.dart`):
  - `persistSession(Session session)`: Saves access/refresh tokens in Keystore.
  - `restoreSession()`: Recovers Supabase session using refresh token.
  - `clearSession()`: Wipes all auth tokens on logout.
- **`ThreeLayerEncryptionService.instance`** (`lib/core/security/three_layer_encryption_service.dart`):
  - `init()`: Generates/loads client RSA-2048 and AES-256-GCM keys into Keystore.
  - `encryptData(String plainText)` / `decryptData(String cipherText)`: Protects PII (`phone`, `gcash_number`, `health_notes`).
- **`UserPresenceService.instance`** (`lib/core/services/user_presence_service.dart`):
  - `start([userId])` / `stop()`: Automatic lifecycle observer (`WidgetsBindingObserver`) setting `is_online = true` / `false` and 45s heartbeat pings.
- **`LocationBroadcastService.instance`** (`lib/core/services/location_broadcast_service.dart`):
  - `startSession(...)` / `stopSession()`: Manages ephemeral Supabase Realtime broadcast channel (`trip:location:{tripId}`) for low-latency peer location streaming with zero database I/O overhead.
  - Speed-adaptive GPS sampling (Stationary 60s/25m, Walking 15s/10m, Driving 5s/30m) with battery saver mode.
  - Privacy modes: `exact`, `approximate` (~500m fuzzy bubble), `ghost` (broadcast suppression with duration timers).
  - Priority SOS panic beacon broadcasting (`broadcastSos`) and periodic PostGIS checkpointing.
- **`ModuleViewTrackerService.instance`** (`lib/core/services/module_view_tracker_service.dart`):
  - Keystore-backed timestamp tracker (`FlutterSecureStorage` with in-memory sync cache) recording `last_viewed:{module}:{tripId}` for client-side unread/change diffing.
  - Methods: `initialize()`, `getLastViewed(module, tripId)`, `markViewed(module, tripId)`, `clearTrip(tripId)`.
- **`SupaService.instance`** (`lib/core/services/supa_service.dart`):
  - Low-level direct table operations, device token registration, and presence pings.
- **`FcmService.instance`** (`lib/core/services/fcm_service.dart`):
  - Remote push device token retrieval, refresh listener, and persistence to `users.fcm_token`.
  - Top-level background message isolate handler (`firebaseMessagingBackgroundHandler`).
  - Foreground message listener bridging to `InAppNotificationManager.post()` with duplicate route suppression.
  - Background/cold-start notification tap handler delegating to `NotificationRouter.instance.navigateTo()`.
  - Topic subscription management (`trip_{tripId}`).
- **`CrashlyticsService.instance`** (`lib/core/services/crashlytics_service.dart`):
  - Fatal framework error capture via `FlutterError.onError` and asynchronous platform zone error capture via `PlatformDispatcher.instance.onError`.
  - Contextual diagnostic telemetry keys (`setCustomKey`), user ID mapping (`setUserIdentifier`), and forensic logs (`log`).

---

## 7. 🔄 RIVERPOD PROVIDERS & STATE INDEX

| Provider Name | Type | Scope / Responsibility |
| :--- | :--- | :--- |
| `authNotifierProvider` | `StateNotifierProvider<AuthNotifier, AsyncValue<AuthState>>` | MVI Auth state machine (`Unauthenticated`, `Authenticating`, `Authenticated`, `AuthError`). |
| `tripProvider` | `StateNotifierProvider<TripNotifier, AsyncValue<List<TripModel>>>` | Global list of user trips, add/edit/archive/delete/join actions. |
| `selectedTripProvider` | `StateProvider<TripModel?>` | Active trip context across Detail, Itinerary, Budget, Packing, Chat. |
| `tripQuickActionChangesProvider(trip)` | `FutureProvider.family<TripQuickActionChanges, TripModel>` | Computes contextual Red Notification Dot indicators (`🔴`) for trip quick action buttons (Itinerary, Packing, Members, Expenses, Chat) by comparing remote timestamps against Keystore `ModuleViewTrackerService` with self-action exemption. |
| `profileProvider` | `NotifierProvider<ProfileNotifier, ProfileState>` | User profile state, surname privacy toggle, encrypted data sync, canonical `hasCompletedOnboarding` single source of truth. |
| `chatNotifierProvider(tripId)`| `StateNotifierProvider<ChatNotifier, ChatState>` | Live chat messages, presence typing indicators, optimistic send. |
| `itineraryNotifierProvider(tripId)` | `StateNotifierProvider<ItineraryNotifier, AsyncValue<List<ItineraryDay>>>` | Multi-day stops, voting counters, drag-and-drop ordering. |
| `packingNotifierProvider(tripId)` | `StateNotifierProvider<PackingNotifier, PackingState>` | Categorized packing list, progress percentage, member assignment. |
| `expenseNotifierProvider(tripId)` | `StateNotifierProvider<ExpenseNotifier, ExpenseState>` | Group expenses, category breakdown, GCash settlement calculator. |
| `friendsProvider` | `FutureProvider<List<FriendModel>>` | List of accepted friends with presence status. |
| `incomingRequestsProvider` | `FutureProvider<List<FriendModel>>` | Inbound friend requests directed to the current user. |
| `outgoingRequestsProvider` | `FutureProvider<List<FriendModel>>` | Outbound friend requests sent by the current user. |
| `friendRequestsCountProvider` | `Provider<int>` | Badge counter for pending incoming requests. |
| `searchUsersProvider(query)` | `FutureProvider.family<List<FriendModel>, String>` | Fuzzy user search with annotated relationship states (`none`, `pending`, `incoming`, `accepted`). |
| `lookupUserProvider(query)` | `FutureProvider.family<FriendModel?, String>` | Live user resolution by ID/name/email with relationship preview. |
| `friendsRealtimePresenceProvider` | `StreamProvider.autoDispose<void>` | Supabase Realtime subscription on `public.users` and `public.friends`, auto-invalidates friends/requests providers on changes + 30s periodic refresh. |
| `onlineFriendsProvider` | `Provider<List<FriendModel>>` | Derived list of currently online friends (`isCurrentlyOnline == true`). |
| `onlineFriendsCountProvider` | `Provider<int>` | Count of currently online friends. |
| `navigationProvider` | `NotifierProvider<NavigationNotifier, NavigationState>` | Live group navigation state, telemetry streaming, member-as-waypoint routing, convoy separation alarms, SOS beacons, and privacy modes. |
| `realtimeNotifierProvider(tripId)`| `StateNotifierProvider<RealtimeNotifier, RealtimeState>` | Live GPS member location tracking, stop voting broadcasts. |
| `exploreProvider` | `FutureProvider<List<DestinationModel>>` | Destination catalog with search, tags, and rating filters. |
| `isOnlineProvider` | `StreamProvider<bool>` | Reactive real-time internet connectivity stream powered by TCP socket probe in `ConnectivityService`. |

---

## 8. 🚀 IMPLEMENTED PLANS & FEATURE WORKFLOWS

### 1. Create Trip Flow (`lib/features/create_trip/`)
- **Step 1 (Basics)**: Trip Name, Destination search, Date range selection (`fromDate` to `toDate`).
- **Step 2 (Transport & Logistics)**: Tri-modal land transport selection (`private`, `commute`, `rental`; strictly no sea or plane) + `transport_meta` JSON serialization.
- **Step 3 (Budget & Splitting)**: Total budget allocation, currency selection, split method (`equal` vs `fixed`).
- **Step 4 (Cover & Customization)**: Palette selection (`cover_color`), emoji badge (`cover_emoji`), departure point GPS lookup.
- **Completion**: Generates 6-character alphanumeric `invite_code`, writes to Supabase, assigns organizer role, navigates to `/trip-detail`.

### 2. Real-Time Collaboration & Live Presence
- **Supabase Realtime Broadcast Channels**: Subscribes to `trip:<trip_id>` for instant updates.
- **Live Member GPS Tracking**: Broadcasts `latitude`/`longitude` to `member_locations` table and renders live avatars on `google_maps_flutter`.
- **Privacy Pause**: `is_location_sharing_paused` allows individual travelers to pause tracking at will.

### 3. Collaborative Itinerary Builder & Stop Voting
- Multi-day clustering (`ItineraryDay`) with sequential time slots (`time_start` -> `time_end`).
- Up/Down voting via `stop_votes` table for group consensus.
- Category coloring: Blue (Hotel), Green (Activity), Amber (Food), Coral (Transport), Purple (Custom).

### 4. Group Expenses & GCash Settlement Engine
- Category tagging: Hotel, Food, Activities, Transport, Custom.
- Split calculator computing debt graph minimization between payers and members.
- GCash QR upload (`gcash_qr_url`) and mobile number display for one-tap payments.
- Approval workflow: Organizers approve/reject reimbursement requests.

### 5. Social Graph & QR Friend Invites
- Reciprocal friendship model in `public.friends`.
- Instant friend request generation via QR code scanning or 6-char user code.
- Online presence sync (`is_online`, `last_seen`) displayed on friend avatars.

### 6. Offline-First Resilience Engine
- Network detection via `ConnectivityService`.
- Sembast-backed `OfflineSyncQueue` for offline writes (create stop, check packing item, log expense).
- `SyncManager` auto-flushes queued transactions in FIFO order upon network reconnection.
- Global `OfflineBanner` widget indicating active offline mode.

### 7. Live Navigation & Realtime Convoy Radar
- **Mapbox & OpenStreetMap HD Tile Engine**: Rendered via `flutter_map` with `MapTileConfig` (Mapbox Streets v12 via `MAPBOX_ACCESS_TOKEN` with CartoDB Voyager fallback) and interactive camera controls (Center My GPS, Fit Group Bounds, Zoom +/-).
- **Zero-Disk Broadcast Streaming**: Ephemeral sub-150ms WebSocket telemetry streaming via `trip:location:{trip_id}` channels in `LocationBroadcastService`.
- **Database Telemetry & Hydration**: Initial member location hydration from Supabase `member_locations` table and 45s PostGIS checkpointing (`update_member_location` RPC).
- **Dynamic Member Roster**: Dynamic sync with `activeTrip.members` respecting `hideSurname` privacy rules.
- **Member-as-Waypoint & Meet Halfway**: Dynamic in-app routing to separated companions, midpoint rendezvous calculation, and external GPS app deep linking (Google Maps/Apple Maps/Waze).
- **Convoy & SOS Intelligence**: Automated convoy separation alarm (>2.0 km) and emergency SOS panic beacon broadcast.
- **Convoy Formation Radar (Plan 22 / IMP-140)**: Automatic `ConvoyRole` classification (`lead`, `mid`, `tail`) based on distance-to-destination progress vector via `_evaluateConvoyAndProximity()`. Proactive straggler alerts when companion gap exceeds 2.0 km.
- **Per-Companion Stop ETAs**: `LocationBroadcastService.calculateStopEta()` replaces raw distances with real-time ETA, remaining km, and estimated duration toward the active itinerary stop for every companion.
- **Automated Geofenced Arrival/Departure**: `isWithinArrivalGeofence()` triggers auto-arrival at 150m radius with haptic feedback. `hasDepartedGeofence()` detects departure at >200m radius and >15 km/h speed.
- **Centroid Rendezvous ("Meet Halfway")**: `computeGroupCentroidRendezvous()` calculates geographic centroid of all online members. `computeMeetHalfway()` for pairwise rendezvous. UI via `MeetHalfwaySheet` and `ConvoyRadarCard`.
- **Floating Bubble Convoy HUD**: Nearest companion distance and convoy telemetry piped into `FloatingBubbleService` for PiP overlay while using external navigation apps.

### 8. Real-Time Weather & Live Severe Advisory Engine (IDEA-013)
- **Dual-Source Meteorological Engine**:
  - **Open-Meteo High-Resolution Forecasts**: Up to 16-day daily horizons, ECMWF/GFS weather models, precipitation probability (`%`), UV index, high/low temperatures, and WMO code mapping.
  - **OpenWeatherMap Real-Time Telemetry**: Station telemetry fallback with configured `OPENWEATHERMAP_API_KEY`.
- **Philippine Travel Hub Resolution**: $O(1)$ coordinate lookup for top destination centers (Boracay, El Nido, Siargao, Baguio, Cebu, Coron, Bohol, Batanes, etc.) with automatic Open-Meteo geocoding fallback.
- **Local In-Memory Cache (3-Hour TTL)**: Minimizes network roundtrips and provides seamless offline fallback when travelers are in remote island/mountain regions.
- **Riverpod Architecture**: `weatherServiceProvider`, `tripWeatherProvider(tripId)` (forecast array), and `tripCurrentWeatherProvider(tripId)` (live telemetry).

### 9. Flexible & Optional Trip Map: Adventure, Multi-Point & Off-Grid Mode (Plan 10 / IMP-135)
- **Zero Mandatory Coordinates**: Trips no longer require fixed coordinates or mandatory map pins. Trips can be created and managed without geocoding or showing broken map placeholders.
- **Three Journey Modes (`JourneyMode` enum in `trip_model.dart`)**:
  - `standard`: Interactive map, live route line, and turn-by-turn navigation.
  - `adventure`: Off-grid trail tracking, compass bearing heading (`AdventureCompassSheet`), waypoint milestones, and battery/data-saving mapless mode.
  - `multiPoint`: Multi-Hub sequencing across multiple destinations/islands with interactive Route Strip (`_MultiHubRouteStrip`) and multi-hub destination chips.
- **Adaptive Floating Dock (`ItineraryBottomDock`)**:
  - Automatically switches Hero CTA: `[ 🧭 Live Nav ]` (Standard) vs `[ 🧭 Adventure Compass ]` (Adventure) vs `[ 📋 Timeline View ]` (Map-disabled).
  - Secondary action gracefully toggles between `[ 🗺️ Day Map ]` and `[ 🗺️ Enable Map ]` / `[ ℹ️ Off-Grid ]`.
- **Safe Persistence**: Stored within `destination_details` JSONB (`map_enabled`, `journey_mode`, `hubs`) without requiring database migrations.
- **Editable in Trip Settings**: `EditTripSheet` provides instant toggle between map modes, journey styles, and multi-hub tag editing.

---

## 9. 🎨 BRAND IDENTITY & DESIGN INVARIANTS

| Color Name | Hex Code | Flutter Value | Purpose |
| :--- | :--- | :--- | :--- |
| **Coral** | `#D85A30` | `const Color(0xFFD85A30)` | Primary Brand, Active CTAs, Highlights |
| **Light Coral** | `#F0997B` | `const Color(0xFFF0997B)` | Secondary Accents, Badges, Borders |
| **Sand** | `#FAECE7` | `const Color(0xFFFAECE7)` | Background Tints, Secondary Buttons |
| **Sunset** | `#EF9F27` | `const Color(0xFFEF9F27)` | Accent Warnings, Amber Statuses, Food Stops |
| **Deep Earth** | `#2C1A14` | `const Color(0xFF2C1A14)` | Primary Typography, High Contrast Dark |
| **Warm White** | `#F7F4F0` | `const Color(0xFFF7F4F0)` | Surface Canvas, Cards, Dialogs |

### Typography Tokens
- **Display & Headlines (`font-heading`)**: `Playfair Display` (Bold / SemiBold) with `Georgia` / `serif` fallback
- **Taglines & Accents**: `Playfair Display` (Italic) with `Georgia` / `serif` fallback
- **UI Labels & Body (`font-body`)**: `DM Sans` (Medium / Regular)
- **Direct Inline Serif Fallback**: `Georgia` (used on splash "Tara TRAVEL" branding and Home greeting name)
- **Centralized Reference**: `AppTextStyles` (`fontHeading`, `fontBody`, `fontSerifFallback`, `headline1`-`3`, `tagline`, `bodyLarge`-`Small`)

### Name Privacy Invariant
- Every user-facing name display MUST invoke `MemberModel.formatDisplayName(name, hideSurname: profile.hideSurname)`.
- When `hideSurname` is `true`: `"Juan Dela Cruz"` -> `"Juan D."`.

### Home Trip Hero vs. Trip Card Separation of Concerns
- **Trip Hero (`NextTripCard` in Home)**: Focused strictly on high-level glanceable context — countdown (`X days away` or `Day X of Y`), dates, destination, member count, and status badge. Keeps the hero card airy, glassmorphic, and lightweight without stop-by-stop details or "Stop N of N" badges.
- **Trip Card (`TripCard`)**: Houses high-level progress counters (`ITINERARY: N/M`, `DAYS`, `PEOPLE`, budget progress bar, quick actions). Stat values are wrapped with `FittedBox(fit: BoxFit.scaleDown)` to prevent overflow on varying screen widths.
- **Trip Detail & Itinerary (`TripDetailScreen` / `ItineraryScreen`)**: Authoritative source for detailed stop-by-stop timelines, active/next stop hub cards, and live map navigation.

---

## 11. 🔄 END-TO-END SYSTEM ARCHITECTURAL FLOWS

### 1. App Bootstrapping & Cold-Start Session Hydration Flow

```
[ App Launch ]
      │
      ▼
1. WidgetsFlutterBinding.ensureInitialized()
   SystemChrome.setEnabledSystemUIMode(edgeToEdge)
      │
      ▼
2. dotenv.load('.env') ──▶ Load Supabase URLs & Client IDs
      │
      ▼
3. Supabase.initialize(url, anonKey)
      │
      ▼
4. SecureSessionRepository.instance.restoreSession()
   ├── Recover refresh token from Android Keystore / iOS Keychain
   ├── Supabase.auth.recoverSession(refreshToken)
   └── Returns Restored User OR null (expired / missing)
      │
      ▼
5. DatabaseService.instance.switchUser(restoredUser.id)
   └── Mounts isolated local Sembast store: `tara_travel_<user_id>.db`
      │
      ▼
6. ThreeLayerEncryptionService.instance.init()
   └── Loads RSA-2048 keypair from Keystore into memory cache
      │
      ▼
7. runApp(ProviderScope(child: TaraApp()))
      │
      ▼
8. AuthGate Route Decision:
   ├── Restored User != null && hasCompletedOnboarding ──▶ '/home'
   ├── Restored User != null && !hasCompletedOnboarding ──▶ '/onboarding'
   └── Restored User == null ──▶ '/' (SplashScreen)
```

---

### 2. Authentication & Onboarding Lifecycle Flow

```
[ User on SplashScreen / Onboarding ]
      │
      ▼
1. User taps "Continue with Google"
      │
      ▼
2. AuthRepository.signInWithGoogle()
   ├── Native GoogleSignIn.signIn() -> GoogleAuth (idToken + accessToken)
   ├── RPC `check_user_registered(email)`
   │   ├── New User: Trigger confirmation modal (if configured)
   │   └── Existing User: Proceed directly
   └── Supabase.auth.signInWithIdToken(provider: google, idToken: ...)
      │
      ▼
3. PostgreSQL Trigger `handle_new_user()` executes on Supabase:
   ├── Inserts row into `public.users` (email, full_name, avatar_url)
   └── Inserts default row into `public.user_settings`
      │
      ▼
4. AuthGate & OnboardingScreen handle Sign-In:
   ├── Refreshes profile via `ProfileNotifier.refreshProfile()` (decrypts sensitive fields)
   ├── Existing User (hasCompletedOnboarding == true) ──▶ Skip onboarding immediately to '/home'
   └── Incomplete / New User (hasCompletedOnboarding == false):
       ├── Returning In-Progress: Auto-resumes at saved step (e.g. Step 2-4)
       └── Truly New User: Advances to Step 1 (Permissions -> Personal Profile -> Preferences -> Health -> All Set)
5. Step 5 Completion (All Set):
   ├── Displays refined summary (Google Account, Home, Currency, Health & Safety info)
   ├── Saves profile tag: `onboarding:completed`
   └── Launch options: "Plan your first trip" (`/create-trip`) or "Explore Tara Travel" (`/home`)
```

---

### 3. Trip Creation & Member Join Flow

```
[ Trip Creation Flow ]
      │
      ▼
1. CreateTripFlow (4-Step Wizard):
   ├── Step 1: Name, Destination, Dates (fromDate, toDate)
   ├── Step 2: Transport Mode + Transport Details JSON
   ├── Step 3: Total Budget, Split Method (equal/fixed)
   └── Step 4: Cover Palette, Cover Emoji, Departure Point GPS
      │
      ▼
2. TripRepository.createTrip(TripModel):
   ├── Generates 6-character alphanumeric `invite_code`
   ├── `public.trips` INSERT payload
   └── `public.trip_members` INSERT (user_id = ownerId, roles = ['organizer'], status = 'approved')
      │
      ▼
3. Guest Member Join:
   ├── Guest enters invite code on '/trips' or via deep-link
   ├── Calls RPC `public.join_trip_by_code(p_invite_code)`
   │   ├── Validates code against `public.trips`
   │   ├── Inserts guest into `public.trip_members` (roles = ['member'], status = 'approved')
   │   └── Inserts entry into `public.activity_log`
   └── Realtime broadcast updates member roster across all devices
```

---

### 4. Real-Time Collaboration & Map Tracking Flow

```
[ Active Trip Workspace ]
      │
      ▼
1. Trip Screen Loaded ('/trip-detail', '/itinerary', '/navigation', '/chat')
      │
      ▼
2. RealtimeNotifier connects to Supabase Realtime Channel:
   └── Channel: `realtime:trip:<trip_id>`
      │
      ├───▶ GPS Live Presence:
      │     ├── Device captures coordinates (geolocator / location)
      │     ├── Checks `is_location_sharing_paused` (Privacy toggle)
      │     ├── Upserts `public.member_locations` (trip_id, user_id, lat, lng)
      │     └── Broadcasts location payload to all connected members on Map
      │
      ├───▶ Live Chat Flow:
      │     ├── User types text -> Optimistic local write to Sembast `chat_messages`
      │     ├── `public.trip_messages` INSERT
      │     └── Supabase Realtime Stream emits new message to all trip members
      │
      └───▶ Stop Voting Broadcast:
            ├── Member casts vote (up / down)
            ├── Upserts `public.stop_votes` (stop_id, user_id, vote)
            └── Realtime vote count badge updates instantly
```

---

### 5. Expense Tracking & GCash Debt Settlement Flow

```
[ Expense Logging & Split Flow ]
      │
      ▼
1. Member logs expense in '/budget':
   ├── ExpenseModel (description, amount, category, paid_by_user_id, receipt_url)
   └── Inserts into `public.expenses` with `status = 'pending'`
      │
      ▼
2. Organizer Review:
   ├── Organizer receives notification / views pending expenses
   └── Calls `updateStatus(expenseId, ExpenseStatus.approved / rejected)`
      │
      ▼
3. Debt Minimization & Balance Calculation:
   ├── `ExpenseNotifier` aggregates all approved expenses
   ├── Computes total trip spend, per-person share, and net debtor/creditor balances
   └── Renders individual settlement action cards
      │
      ▼
4. GCash Payment Execution:
   ├── Debtor opens Payee's settlement card (displays GCash number & QR code)
   ├── Payment made via GCash -> Debtor uploads receipt screenshot to Supabase Storage
   ├── Inserts row into `public.settlements` (payer_id, payee_id, amount, proof_photo_url)
   └── Payee verifies and toggles `is_settled = true`
```

---

### 6. Offline-First Resilience & Sync Queue Engine Flow

```
[ Network Interruption State ]
      │
      ▼
1. ConnectivityService detects loss of internet:
   └── Broadcasts `ConnectivityResult.none` -> Global `OfflineBanner` appears
      │
      ▼
2. User Performs Mutations Offline (Create Stop, Toggle Packing Item, Add Expense):
   ├── Read operations served instantly from Sembast user partition
   ├── Local state updated optimistically for zero UI latency
   └── Mutation enqueued in Sembast `offline_queue` via `OfflineSyncQueue.instance.enqueue()`
      │
      ▼
3. Network Connectivity Restored:
   ├── `ConnectivityService` detects `wifi` or `mobile`
   ├── `SyncManager` triggered automatically
   │   ├── Reads all queued `SyncOperation` records in FIFO order
   │   ├── Replays HTTP/PostgREST mutation against Supabase with retry backoff
   │   └── On success: Removes operation from `offline_queue`
   └── In-memory Riverpod providers refreshed (`ref.invalidate()`)
```

---

### 7. Secure Sign-Out & Clean State Disposal Flow

```
[ User Initiates Sign-Out ]
      │
      ▼
1. AuthGate / AuthNotifier.signOut():
   ├── 1. `AuditLogger.instance.flush()`: Flushes pending audit events to disk
   ├── 2. `Supabase.instance.client.auth.signOut()`: Revokes remote JWT session
   ├── 3. `GoogleSignIn.signOut()`: Clears native Google account cache
   ├── 4. `SecureSessionRepository.instance.clearSession()`:
   │      └── Deletes access token, refresh token, expiry, and user ID from Keystore
   ├── 5. `DatabaseService.instance.switchUser('default')`:
   │      └── Closes user DB file and unbinds user partition
   ├── 6. Invalidate Riverpod Stores:
   │      └── `ref.invalidate(profileProvider)`, `ref.invalidate(tripProvider)`, etc.
   └── 7. Navigator routes to '/onboarding' (OnboardingScreen / Sign-In)
```

---

## 12. 🗺️ SCREEN & ROUTE REGISTRY

```dart
'/'              -> SplashScreen (Cold-start session restore)
'/onboarding'    -> OnboardingScreen (Profile setup, privacy & mode selection)
'/home'          -> HomeScreen (Trip overview, active travel card, quick actions)
'/create-trip'   -> CreateTripFlow (4-step trip wizard)
'/notifications' -> NotificationsScreen (Push & system notification center)
'/budget'        -> BudgetScreen (Expense log, split calculator, GCash payments)
'/itinerary'     -> ItineraryScreen (Daily schedule, stops, map route, voting)
'/navigation'    -> NavigationScreen (Live GPS tracking, turn-by-turn map)
'/packing'       -> PackingScreen (Collaborative checklist, category progress)
'/members'       -> MembersScreen (Roster, role management, friend invite modal)
'/explore'       -> ExploreScreen (Destination catalog, travel guides)
'/profile'       -> ProfileScreen (3-Layer encrypted user settings, GCash QR)
'/trip-detail'   -> TripDetailScreen (Trip dashboard, actions, member status)
'/activity'      -> ActivityLogScreen (Audit trail of trip modifications)
'/chat'          -> ChatScreen (Realtime group chat & media sharing)
'/trips'         -> TripsScreen (All planned, ongoing, and archived trips)
'/friends'       -> FriendsScreen (Social graph, pending requests, search)
```

---

## 13. 🗓️ ITINERARY POWER SUITE ARCHITECTURE

- **Date Range Alignment**: `ItineraryRepository.getItinerary` computes `Day 1` ... `Day N` based strictly on `trip.fromDate` to `trip.toDate`.
- **Transit & Conflict Engine**:
  - `TransitConflictHelper`: Computes Haversine geodesic distance, estimated travel time by speed profile, and detects schedule collisions (start before previous end) or tight buffers (< 15 mins).
  - `InterStopTransitBadge`: Displays inter-stop transit duration, distance, and collision/tight buffer warning badges.
- **Cost-to-Expense Handoff**:
  - 1-tap conversion from `StopDetailSheet` pre-populating `AddExpenseForm` (description, cost, category, date).
- **Group Presence & Companion Arrival Hub**:
  - `StopDetailSheet` houses the consolidated "Members" arrival hub with inline interactive roster and batch "Mark Everyone as Arrived" (`RollCallSheet` retired).
- **Day Management**:
  - `shiftDaySchedule(dayIndex, minutesOffset)`: Adjusts all start/end times forward or backward by 30m or 60m.
  - `duplicateDay(dayIndex)`: Clones day and all stops into a new appended itinerary day.
  - `moveStopToDay(fromDay, toDay, stopId)`: Translocates a stop across different itinerary days.
  - `deleteDay(dayIndex)`: Removes day and re-indexes remaining days.

---

---

## 14. 🎨 STANDARDIZED FEEDBACK SYSTEM (IDEA-001 / IMP-060)

- **Location**: `lib/core/widgets/feedback/`
- **Core Components**:
  - `FeedbackType`: Semantic intent enum (`success`, `info`, `warning`, `error`, `destructive`) mapping to brand colors (`#FAECE7`, `#EAF3DE`, `#FFF8ED`, `#FEE2E2`) and iconography.
  - `AppFeedback`: Centralized floating snackbars/toasts (`showSuccess`, `showError`, `showWarning`, `showInfo`) featuring 14px border radius, haptic feedback, and custom action callbacks.
  - `AppDialog`: Centralized modal alerts & confirmation dialogs (`showConfirmation`, `showDestructive`, `showAlert`) featuring `Playfair Display` titles, `DM Sans` body text, 24px border radius, and async confirmation handlers.
  - `AppBanner`: Contextual inline notification banner with status icons, custom backgrounds, and dismissibility.
- **Architectural Invariant**:
  - Direct calls to `ScaffoldMessenger.of(context).showSnackBar` and raw unstyled `AlertDialog` are strictly forbidden. All feedback must use `AppFeedback` or `AppDialog`.

---

## 15. 🧭 STREAMLINED ITINERARY SUITE & PROGRESSIVE DISCLOSURE (IDEA-002 / IMP-061)

- **Location**: `lib/features/itinerary/`
- **Core Architecture & Components**:
  - `DayInsightsHeader` (`lib/features/itinerary/widgets/day_insights_header.dart`): Collapsible accordion card consolidating day weather (`DayForecast`), budget burn rate (`DayBudgetBar`), progress ring, and squad presence (`ItineraryFulfillmentBanner`).
  - `ItineraryActionSheet` (`lib/features/itinerary/widgets/itinerary_action_sheet.dart`): Unified bottom sheet consolidating secondary actions (Share, Calendar Export via `Add2Calendar`, Day Map View, Schedule Shifting, Stop Reassignment across days, Duplicate Day, Clear Stops, Delete Day).
  - `ItineraryBottomDock` (`lib/features/itinerary/widgets/itinerary_bottom_dock.dart`): Floating bottom action bar providing 1-tap route navigation & map overview and primary `+ Add Stop` button.
  - `StopDetailSheet` (`lib/features/itinerary/widgets/stop_detail_sheet.dart`): Modular detail sheet with photo gallery, 1-tap Google Maps directions, expense conversion, companion arrival roster, and group voting.
  - `ItineraryMapSheet` (`lib/features/itinerary/widgets/itinerary_map_sheet.dart`): Modular map bottom sheet with live companion rider presence chips, interactive map, and multi-stop route directions.
  - `SmartSuggestionChips` (`lib/features/itinerary/widgets/smart_suggestion_chips.dart`): Collapsible quick add template drawer.
  - **Automated GPS Arrival Geofencing**:
    - Connected to `LocationTrackingService.instance.snapshotStream`.
    - Automatically checks proximity against active day's uncompleted stops with coordinates.
    - Triggers floating `ArrivalPill` when user is within $150\text{m}$ geofence, with session dismiss cooldown tracking (`_dismissedStopIds`).

---

## 16. 🎴 ULTRA-SIMPLIFIED STOP CARDS & UNIFIED PRESENCE HUB (IDEA-007 / IMP-068)

- **Location**: `lib/features/itinerary/widgets/`
- **Core Architectural Invariants**:
  - **Ultra-Clean `StopCard`**: Reduced to pure essential metadata (Time, Title, Location, Type chip, Cost, Reference ID, and read-only checked-in member avatar preview). Single prominent CTA: `[ 🧭 Navigate ]`. Multi-button action rows (Check-in, Roll call, Expense) completely removed from the card face.
  - **Top-Right Sheet Controls**: `StopDetailSheet` places the `[ ✏️ Edit ]` button and dismiss `[ ✕ ]` in the top-right header for clean administrative separation.
  - **Canonical "Mark as Arrived" Hero CTA**: Replaces confusing multi-button check-ins with a 1-tap self-check-in hero button (`[ 📍 Mark as Arrived (You) ]` / `[ ✓ You Arrived at ... · Tap to Undo ]`).
  - **Unified "Members" Arrival Hub**: Completely retires "Roll Call" terminology. `StopDetailSheet` includes an interactive expandable "Members (X/Y Arrived)" hub with per-companion status badges, 1-tap arrival toggles, and batch "Mark Everyone as Arrived" for organizers.
  - **`RollCallSheet` Deprecation**: `RollCallSheet` is permanently deleted; its presence logic is fully unified inside `StopDetailSheet`.

---

## 17. 🗑️ RETIREMENT OF STOP VOTES & LEGACY STATUS LIFECYCLE (IMP-069)

- **Database / Backend**:
  - `public.stop_votes` table permanently dropped via Migration 021 (`021_drop_stop_votes_and_stop_status.sql`).
  - `status` column dropped from `public.itinerary_stops` table.
  - Realtime publication `stop_votes` and `stopVotesRealtimeProvider` removed.
- **Client Architecture**:
  - `StopStatus` enum and all related mappers (`_fromDbStatus`, `_toDbStatus`) deleted.
  - `votes` map and `voteScore` removed from `ItineraryStop` model.
  - `Group Vote` section and `Approve / Mark Done` status action rows removed from `StopDetailSheet`.
  - Canonical stop completion and arrival is exclusively tracked via `visitedAt` timestamp and `checkedInMemberIds`.

---

## 18. 🚘 DRIVER-READY SLIDE TO CONFIRM ARRIVAL & FULL SUPABASE PERSISTENCE (IMP-070)

- **Location**: `lib/features/itinerary/widgets/`, `lib/core/models/itinerary_model.dart`, `lib/core/repositories/itinerary_repository.dart`
- **Database & Persistence**:
  - `visited_at` (`timestamptz`): Tracks stop-level arrival timestamp in `public.itinerary_stops` (Migration 022).
  - `checked_in_data` (`jsonb`): Stores a map of `{ [userId]: ISO8601_Timestamp }` for per-member arrival tracking.
  - `ItineraryRepository.saveItineraryDay()` encodes and synchronizes both `visited_at` and `checked_in_data` to Supabase on every arrival or undo toggle.
- **Core Components & UX**:
  - `SlideToArriveButton` (`lib/features/itinerary/widgets/slide_to_arrive_button.dart`): High-contrast, tactile horizontal slider requiring a $\ge 75\%$ swipe gesture to confirm stop arrival, preventing accidental bumpy-road or pocket taps while driving.
  - **Haptic & Spring Physics**: Features `HapticFeedback.selectionClick()` on drag start, progressive color fill track, and `HapticFeedback.heavyImpact()` on confirmation trigger, with smooth spring reset animation if released early.
  - **Fixed Bottom Dock**: Positioned persistently at the bottom of `StopDetailSheet` above the safe area for immediate 1-tap/swipe driver access.
  - **Arrived Confirmation Bar & Undo**: Displays an emerald green status banner with the user's arrival timestamp and a high-visibility `[ Undo ]` button that clears the arrival timestamp in Supabase and resets state.
  - **Floating Post-Arrival Undo Banner**: Upon sliding to arrive and auto-navigating back to the main itinerary list, a floating branded banner (`AppFeedback.show`) remains visible for 6 seconds with an instant `[ Undo ]` action button, giving travelers immediate opportunity to reverse accidental check-ins without having to re-open the detail sheet.
  - **Per-Member Arrival Timestamps**: Companion roster displays individual arrival times (e.g. `✓ Arrived 3:42 PM`) beside each member.

---

## 19. 🏎️ DRIVER-READY ITINERARY TOUCH TARGETS & ENRICHED BUTTONS (IMP-073)

- **Location**: `lib/features/itinerary/widgets/`
- **Core Ergonomic & Driver UX Invariants**:
  - **`StopCard` Navigate CTA**: Upgraded from subtle low-contrast `10x5` pill to prominent, high-contrast solid primary button (`14x8` padding, size 16 icon, font 12.5 bold) with soft shadow and `HapticFeedback.lightImpact()`.
  - **`StopDetailSheet` Action Buttons**:
    - **`Navigate Maps` Button**: Height `54`, size 22 icon, 14.5 bold typography with elevated primary gradient.
    - **`Expense` Button**: Height `54`, size 19 icon, 13.5 bold typography.
    - **Top-Right `Edit` Action**: Roomy `14x9` pill target with size 15 icon and 13 bold text.
    - **`SlideToArriveButton`**: Height scaled to `60` with 52px sliding knob and size 24 vehicle icon.
    - **Arrived Status Bar**: Height `62` with 36px circular badge and `14x8` Undo button.
    - **Companion Roster Toggles**: Individual member `Mark Arrived` / `Undo` buttons scaled to `13x8` with size 15 icons and 12 bold text; batch `Mark Everyone as Arrived` button scaled to height `48`.
  - **`NavigateRouteButton` & Route Preview Modal**:
    - Multi-stop navigation button height scaled to `58` with size 24 icon and 14.5 bold text; tune options hit target $\ge 44\times 44\text{px}$.
    - "Open in Google Maps" and "Copy Link" buttons scaled to height `54`.
    - Travel mode and scope choice chips enlarged with `14x10` padding.
  - **`ItineraryBottomDock`**:
    - Border radius `26`, vertical padding `13` on `Live Nav`, `Day Map`, and `Stop` action buttons for seamless one-handed thumb reachability on dashboard mounts.
  - **`DayStrip` & `ArrivalPill`**:
    - DayStrip height `78` with `18x10` tab padding and bold labels.
    - ArrivalPill check-in action enlarged to `14x10` with size 20 icon and 11 bold text.

---

## 20. 🔙 BRAND-ALIGNED BACK BUTTON DESIGN INVARIANT (IMP-077)

- **Location**: `lib/core/widgets/buttons/app_back_button.dart`
- **Design Tokens**:
  - **Border Radius**: Strictly $12\text{px}$ in accordance with the brand-identity button specifications (`BorderRadius.circular(12)`).
  - **Touch Target**: $40\times 40\text{px}$ minimum (with custom `size` and `iconSize` parameters).
  - **Tactile Feedback**: Wrapped in `Semantics(button: true, label: 'Back')` and `Material` + `InkWell` for native ripple and high responsiveness.
- **Variant Archetypes (`AppBackButtonVariant`)**:
  1. **`glass`**: Frosted backdrop filter (`sigma: 8`), 12% white opacity fill, 18% white border, white icon. Used for dark hero gradients (`TripDetailScreen`, `MembersScreen`, `ItineraryScreen`, `PackingScreen`, `ActivityLogScreen`, `LiveNavigationScreen` [dark]).
  2. **`light`**: Crisp white fill with 1px `AppColors.cardBorder` and ambient shadow. Used for light pages (`FriendsScreen`, `NotificationsScreen`, `LiveNavigationScreen` [light], and `MapPinPickerModal`).
  3. **`brand`**: Warm Sand (`#FAECE7`) fill with light coral border and primary coral icon (`#D85A30`). Used for brand step flows (`BudgetStep`).
  4. **`ghost`**: Transparent fill with subtle coral border.

---

## 21. 📱 MOBILE RESPONSIVENESS & OVERFLOW PREVENTION INVARIANTS (IMP-079)

- **Ground Truth Standard**: All Tara Travel screens, dialogs, and modal bottom sheets must adapt seamlessly to any mobile viewport dimension (from compact 320px–360px displays up to large devices and tablets) with zero layout overflow errors (`RenderFlex` exceptions).
- **Core Guardrails (Detailed in Section 30)**:
  1. **Scrollable Viewports**: Always wrap vertical or variable-length layouts in `SingleChildScrollView`, `ListView`, or `CustomScrollView` with keyboard insets awareness (`Scaffold.resizeToAvoidBottomInset: true`).
  2. **Bounded Row/Column Constraints**: In horizontal `Row` widgets, all dynamic text and flexible contents must be bounded via `Expanded` or `Flexible` with `TextOverflow.ellipsis`.
  3. **Safe Dynamic Typography**: Apply `maxLines` and `overflow: TextOverflow.ellipsis` on single-line and bounded text elements. Wrap critical action button texts in `FittedBox` or allow multi-line text wrapping.
  4. **Dynamic Wrapping**: Dynamic chip lists, tags, and badge collections must utilize `Wrap` with `spacing` and `runSpacing` instead of fixed `Row` layouts.
  5. **Hardware Cutout & Notch Safe Zones**: Always enclose top-level view content in `SafeArea` or consume `MediaQuery.paddingOf(context)` / `viewInsets`. All bottom sheets must set `isScrollControlled: true` and enforce internal scroll bounds.

---

## 22. 🧩 COMPONENT REUSE & ANTI-DUPLICATION INVARIANTS (IMP-079)

- **Ground Truth Standard**: Always audit and compose canonical shared widgets in `lib/core/widgets/` rather than creating redundant, hardcoded one-off widgets.
- **Canonical Components Catalog**:
  - **Back Navigation**: [`AppBackButton`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/buttons/app_back_button.dart) (`glass`, `light`, `brand`, `ghost`).
  - **Alerts & Dialogs**: [`AppDialog`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/app_dialog.dart), [`AppFeedback`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/app_feedback.dart), [`AppBanner`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/feedback/app_banner.dart).
  - **Form Controls**: [`AppTextField`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/app_text_field.dart), [`AppNumericField`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/app_numeric_field.dart), [`AppDropdown`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/app_dropdown.dart), [`TaraDateRangePicker`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/tara_date_range_picker.dart), [`LocationPicker`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/inputs/location_picker.dart).
  - **Loading & Skeleton**: [`ShimmerLoading`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/shimmer_loading.dart).
  - **Pickers & Carousels**: [`TripTypeCarousel`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/trip_color_carousel.dart), [`MultiMemberPickerSheet`](file:///d:/Spencer/Downloads/tara_travel/lib/core/widgets/multi_member_picker_sheet.dart).
- **Zero Inline Hardcoding**: All colors, fonts, and borders must strictly resolve through [`AppColors`](file:///d:/Spencer/Downloads/tara_travel/lib/core/theme/app_colors.dart) and [`AppTextStyles`](file:///d:/Spencer/Downloads/tara_travel/lib/core/theme/app_text_styles.dart).

---

## 23. 💬 TRIP CHAT, POLLS & RICH DECISION EMBEDS (IMP-078, IMP-083–087)

- **Database Tables**:
  - `public.trip_polls`: id, trip_id, creator_id, question, category, options (jsonb), is_closed, allow_multiple, winner_option_id.
  - `public.trip_poll_votes`: id, poll_id, user_id, option_id, created_at.
  - `public.trip_messages`: Extended with `message_type` (`text`, `poll`, `announcement`, `quick_travel`, `itinerary_snippet`, `expense_request`, `packing_alert`, `location_drop`, `media`, `tara_bot`), `poll_id`, `is_pinned`, `metadata` (jsonb), `reactions` (jsonb).
- **Winning Option Resolution Invariants**:
  - When the trip organizer taps "Add to Itinerary" or "Add to Expenses" to resolve a group poll, the system converts the option into an `ItineraryStop` or `ExpenseModel` and broadcasts a rich card message (`sendRichCard`) rather than plain text.
  - Payloads carry `is_poll_winner: true`, `poll_question`, `winner_votes`, and `total_votes`.
  - Embed cards (`ItineraryStopEmbed`, `ExpenseRequestEmbed`) render with distinct trophy badges and are tap-to-open to display full detail modal sheets with direct route navigation (`/itinerary`, `/budget`) and map integration.
- **Deep Linking & Itinerary Scroll Focus (IMP-087)**:
  - `ItineraryScreen` accepts `targetStopId` and `targetDayNumber` (via constructor or `ModalRoute.of(context)?.settings.arguments`).
  - When present, `ItineraryScreen` checks if `targetDayNumber` matches the active day. If not, it programmatically switches the active day tab (`notifier.setActiveDay`).
  - A registered map of `GlobalKey` widgets (`_stopKeys`) tracks stop items. A post-frame `Scrollable.ensureVisible` triggers with `Curves.easeOutCubic` and `alignment: 0.25` after a 350ms settle delay.
  - `StopCard` accepts `isHighlighted: true`, rendering an emerald glow background, green border, and `🏆 GROUP POLL WINNER · FOCUSED` banner.

---

## 24. 🔤 TYPOGRAPHY ARCHITECTURE & BRAND FONT TOKENS (IMP-088)

- **Centralized Font Token Contract**:
  - `AppTextStyles.fontHeading`: `'Playfair Display'` — Serif display font for brand logos, screen headlines, section titles, and modal headers.
  - `AppTextStyles.fontBody`: `'DM Sans'` — Primary geometric sans-serif for body copy, buttons, labels, inputs, chips, and UI controls.
  - `AppTextStyles.fontSerifFallback`: `'Georgia'` — Canonical high-legibility platform serif fallback.
  - `AppTextStyles.serifFallbacks`: `const ['Georgia', 'serif']` — Public constant list for all serif display fallbacks.
- **Strict Anti-Hardcoding & Numeric Invariant**:
  - **All Numbers & Statistics Must Be DM Sans**: All numeric readouts, countdowns, budget amounts, allowances, percentages, and metrics strictly resolve to [`AppTextStyles.fontBody`](file:///d:/Spencer/Downloads/tara_travel/lib/core/theme/app_text_styles.dart) (`'DM Sans'`) or semantic tokens like `AppTextStyles.statNumberLarge`, `statNumberMedium`, and `statNumberSmall`. Display serif (`fontHeading`) is reserved solely for non-numeric titles, brand marks, and section headers.
  - **Zero Hardcoded Font Family Strings**: Never write `fontFamily: 'DM Sans'`, `fontFamily: 'Playfair Display'`, or `['Georgia', 'serif']` anywhere in feature screens or widgets.
  - All text styles must resolve through semantic tokens in [`AppTextStyles`](file:///d:/Spencer/Downloads/tara_travel/lib/core/theme/app_text_styles.dart) or reference `AppTextStyles.fontHeading`, `AppTextStyles.fontBody`, and `AppTextStyles.serifFallbacks`.
  - Default parameters in shared widgets (e.g. `MemberAvatarCircle`) must default to `AppTextStyles.fontBody`.

---

## 25. 💰 BUDGET & EXPENSES ARCHITECTURE (IMP-084, IMP-085)

- **Shared Entity**: `ExpenseModel`
  - Columns: `id`, `trip_id`, `description`, `amount`, `category`, `paid_by_user_id`, `status` (`pending`, `approved`, `rejected`), `receipt_url`, `rejection_note`.
  - Invariant: Never insert or query forbidden columns `split_meta` or `rejected_by`.
- **Trip Expenses (Group Focus & Classic Layout)**:
  - Preserves the established group layout:
    - **Hero Card (`TripBudgetHeroCard`)**: Trip Name, Subtitle, Ring Chart with "% spent", total budget, remaining amount, and "₱X spent by Y members". Supports animated collapsible mode with compact summary bar (Total, Remaining, % used, and expand chevron) to maximize viewport scrolling room.
    - **Sub-tabs**: `Overview` (Category breakdown & Member contributions), `Expenses` (Transactional CRUD log with approval workflow and receipt inspection), and `Split` (Greedy settlement plan & balances).
  - Transactional CRUD: `AddExpenseForm` with Camera / Gallery receipt upload via `ReceiptOcrService`, heuristic OCR price extraction, split-member multi-select with per-person calculations, and `ExpenseLog` with status filters (`All`, `Pending`, `Approved`, `Rejected`).
- **Budget (Personal Focus + Trip Summary)**:
  - Tailored specifically to the traveler's personal target and overall trip expense footprint:
    - **Hero Card (`PersonalTripBudgetHeroCard`)**: Modeled after the clean template design with Deep Earth `#2C1A14` container, personal budget readout, emerald green remaining badge, slim horizontal progress bar, and an integrated **Trip Expenses Summary** pill row (Solo Spent, Group Liability share, and Trip Total). Supports interactive animated collapse into a compact summary bar via chevron toggle.
    - **Content**: `DailyPacingCard` (daily burn rate & velocity tips), `CashVsDigitalCard` (cash-in & digital split), `CategoryBudgetChart` (trip category breakdown summary), and `PersonalExpenseList` (pocket expense history).
  - Trip context switcher carousel: pure UI state allowing seamless trip flipping without state mutation or persistence overhead.

## 26. 🧭 TRIP STATUS ARCHITECTURE & LIFECYCLE (IMP-090)

- **TripStatus Canonical Enum**:
  - `TripStatus.draft`: Incomplete or unfinalized trip (`isDraft == true`).
  - `TripStatus.planning`: Future trip scheduled ahead of today (`today < fromDate`).
  - `TripStatus.ongoing`: Active trip happening right now (`fromDate <= today <= toDate`).
  - `TripStatus.completed`: Concluded or archived trip (`toDate < today` or `isArchived == true`).
- **Dynamic Status Derivation (`TripModel.status`)**:
  - Centralized single source of truth on `TripModel.status` with helper getters `isPlanning`, `isOngoing`, and `isCompleted`. Eliminates scattered inline date comparisons.
- **Dedicated ONGOING Section in Trips Screen**:
  - `TripsScreen` cleanly splits trips into 4 distinct chronological buckets:
    1. `DRAFTS` (if drafts exist)
    2. `ONGOING` (active trips happening today, pinned prominently above upcoming)
    3. `UPCOMING` (future trips still in planning)
    4. `PAST TRIPS` (completed/archived trips)
- **State Management & Home Prioritization (`tripStatusProvider` & `activeTripProvider`)**:
  - `tripStatusProvider`: Reactive Riverpod provider (`Provider.family<TripStatus, TripModel>`) providing instant status observation.
  - `activeTripProvider`: Automatically prioritizes `ongoing` trips first, then `planning` trips, ensuring travelers on an active vacation immediately see their live trip on the home screen.
- **Live Day Counter & Badge in NextTripCard**:
  - When a trip is `ongoing`, `NextTripCard` displays an `ONGOING TRIP` pill badge with emerald pulse dot and switches countdown to a live day-of-trip counter (`Day X of Y days` / `Day of trip`).


## 27. 📱 UI ARCHITECTURE & COMPONENT REGISTRY

### Route Registry (`lib/main.dart`)
| Route | Widget | File |
| :--- | :--- | :--- |
| `/` | `SplashScreen` | `features/splash/splash_screen.dart` |
| `/onboarding` | `OnboardingScreen` | `features/onboarding/onboarding_screen.dart` |
| `/home` | `HomeScreen` | `features/home/home_screen.dart` |
| `/create-trip` | `CreateTripFlow` | `features/create_trip/create_trip_flow.dart` |
| `/notifications` | `NotificationsScreen` | `features/notifications/notifications_screen.dart` |
| `/budget` | `BudgetScreen` | `features/budget/budget_screen.dart` |
| `/itinerary` | `ItineraryScreen` | `features/itinerary/itinerary_screen.dart` |
| `/navigation` | `LiveNavigationScreen` | `features/navigation/live_navigation_screen.dart` |
| `/packing` | `PackingScreen` | `features/packing/packing_screen.dart` |
| `/members` | `MembersScreen` | `features/members/members_screen.dart` |
| `/explore` | `ExploreScreen` | `features/explore/explore_screen.dart` |
| `/profile` | `ProfileScreen` | `features/profile/profile_screen.dart` |
| `/trip-detail` | `TripDetailScreen` | `features/trip_detail/trip_detail_screen.dart` |
| `/activity` | `ActivityLogScreen` | `features/activity/activity_log_screen.dart` |
| `/chat` | `ChatScreen` | `features/chat/chat_screen.dart` |
| `/trips` | `TripsScreen` | `features/trips/trips_screen.dart` |
| `/friends` | `FriendsScreen` | `features/friends/friends_screen.dart` |

### Core Component Library (`lib/core/widgets/`)
| Category | File | Component |
| :--- | :--- | :--- |
| Brand | `app_brand_logo.dart` | `AppBrandLogo` |
| Nav | `navigation/floating_nav_bar.dart` | `FloatingNavBar` |
| Buttons | `buttons/app_back_button.dart` | `AppBackButton` (glass, light, brand, ghost) |
| Cards | `glass_card.dart` | `GlassCard` |
| Avatars | `member_avatar_circle.dart` | `MemberAvatarCircle` |
| Pickers | `multi_member_picker_sheet.dart` | `MultiMemberPickerSheet` |
| Location | `ph_location_picker.dart` | `PhLocationPicker` |
| Location | `inputs/location_picker.dart` | `LocationPicker` |
| Location | `inputs/map_pin_picker_modal.dart` | `MapPinPickerModal` |
| Date | `inputs/tara_date_range_picker.dart` | `TaraDateRangePicker` |
| Inputs | `inputs/app_text_field.dart` | `AppTextField` |
| Inputs | `inputs/app_dropdown.dart` | `AppDropdown` |
| Inputs | `inputs/app_numeric_field.dart` | `AppNumericField` |
| Scanner | `scanner/qr_scanner_modal.dart` | `QrScannerModal` |
| Share | `share/share_trip_modal.dart` | `ShareTripModal` |
| Feedback | `feedback/app_banner.dart` | `AppBanner` |
| Feedback | `feedback/app_dialog.dart` | `AppDialog` |
| Feedback | `feedback/app_feedback.dart` | `AppFeedback` |
| Loading | `shimmer_loading.dart` | `ShimmerLoading` / skeletons |
| Privacy | `privacy_invite_code_widget.dart` | `PrivacyInviteCodeWidget` |
| Offline | `offline_read_only_banner.dart` | `OfflineReadOnlyBanner` |

### Screen Structure Summary
- **Home** (`features/home/`): `IndexedStack` 5-tab shell + `FloatingNavBar`. Header with greeting, `NextTripCard` hero, trips list, quick actions grid, interactive walkthrough tour.
- **Trip Detail** (`features/trip_detail/`): Command center with collapsible header, `OngoingTripHud`, `DestinationWeatherWidget`, `PrivacyInviteCodeWidget`, 5-tab floating bottom dock (Itinerary, Packing, Members, Expenses, Chat).
- **Itinerary** (`features/itinerary/`): `DayStrip` horizontal selector, `StopCard` list/timeline, `ItineraryBottomDock` (Add Stop, Day Map, Day Actions), `StopDetailSheet`, `ArrivalPill` geofence, `DayInsightsHeader` weather.
- **Budget** (`features/budget/`): Dual-lens scope switcher (Personal/Trip). Hero budget card, `DailyPacingCard`, `CategoryBudgetChart`, `ExpenseLog` with CRUD, `SplitBillPanel` settlement matrix.
- **Create Trip** (`features/create_trip/`): 4-step wizard (Details → Transport → Budget → Confirm) with `StepIndicator` and `TripCreationLoadingOverlay`.
- **Navigation** (`features/navigation/`): Live Map, Group Tracker, Proximity Alerts, Arrived tabs. `flutter_map` with convoy polylines, `SosEmergencyModal`.
- **Packing** (`features/packing/`): Categorized checklist, AI suggestions, member assignment, templates.
- **Chat** (`features/chat/`): Realtime messages, pinned polls drawer, `PollCard` interactive voting, rich embed cards (itinerary/expense), `CreatePollSheet`.
- **Members** (`features/members/`): Role sections, invite via QR/share, member management actions.
- **Friends** (`features/friends/`): Tabs (Friends/Requests/Find), QR scanner, mutual trip badges.
- **Profile** (`features/profile/`): Avatar, bio, PH location picker, GCash, biometrics, MPIN, privacy toggles, logout.
- **Explore** (`features/explore/`): Search, featured carousel, destination grid with quick plan shortcut.
- **Notifications** (`features/notifications/`): Filter chips, notification items with deep-link tap, bulk mark read.
- **Activity Log** (`features/activity/`): Chronological audit feed, standalone or inline mode.
- **Splash** (`features/splash/`): Logo animations, session rehydration, Get Started gate.
- **Onboarding** (`features/onboarding/`): 7-step PageView (mode, permissions, photo, name, preferences, health, done).


## 28. 📐 UNIVERSAL RESPONSIVE LAYOUT ENGINE (PLAN 19 / IMP-091)
- **Centralized Tokens & Breakpoints (`lib/core/theme/app_responsive.dart`)**:
  - Breakpoints: `compactWidth = 360` (small phones/fold covers), `standardWidth = 414` (standard flagship), `tabletWidth = 600`.
  - Dynamic `responsiveHPad`: 16dp on compact (<360dp), 20dp on standard, 24dp on wide/tablets.
  - Safe inset-aware bounds: `sheetMaxHeight([fraction = 0.85])` computes safe sheet ceiling subtracting system top/bottom insets to avoid notch clipping.
  - Inset helpers on `BuildContext`: `context.topInset`, `context.bottomInset`, `context.keyboardHeight`, `context.safeBottomPadding(base)`, `context.keyboardBottomPadding(base)`.
- **Global Text Scaler Bounds**:
  - `AppResponsive.clampedTextScaleBuilder` registered on `MaterialApp.builder` in `lib/main.dart`.
  - Clamps `MediaQuery.textScaler` between `0.85` and `1.20` to prevent extreme accessibility enlargement from overflowing fixed-height chips, pills, badges, and action docks.
- **Zero Hardcoded Dimension Multipliers**:
  - Eradicated raw `MediaQuery.of(context).size.height * fraction` and hardcoded `+ MediaQuery.of(context).padding.bottom` arithmetic across all 37+ modal sheets, dialogs, and screen lists.

## 29. 🚀 APP VERSIONING, REMOTE CONFIG & CI/CD OTA AUTOMATION (PLAN 17 / IMP-093)
- **Authoritative Remote Schema (`public.app_versions`)**:
  - Columns: `id`, `platform`, `min_supported_version`, `latest_version`, `force_update_url`, `maintenance_mode`, `maintenance_title`, `maintenance_message`, `estimated_back_online`, `release_notes`, `created_at`, `updated_at`.
  - Public read RLS (`anon_select_app_versions`) allows unauthenticated and authenticated clients to verify compatibility.
  - Mutations strictly restricted to `service_role` (CI/CD pipeline only).
- **Three-Tier User UX Modals**:
  - **Tier 1: Mandatory Force-Update (`ForceUpdateScreen`)**: Non-dismissible full-screen gate when current version < `min_supported_version`. Disables app access, renders changelog, and features in-app streaming download & install via `ApkDownloadInstaller`.
  - **Tier 2: Soft Update Recommendation (`SoftUpdateSheet`)**: Dismissible bottom sheet when current version < `latest_version` but supported. Triggered on-demand via Profile Screen "Check for Updates" to keep app cold-start uninterrupted.
  - **Tier 3: Maintenance Mode (`MaintenanceModeScreen`)**: Non-dismissible full-screen gate when `maintenance_mode == true`. Displays estimated back-online timer and status verification retry action.
- **Settings "Check for Updates"**:
  - Embedded in `ProfileScreen` Account Settings. Shows live version pill (`UPDATE`), triggers immediate Supabase remote check, and launches `SoftUpdateSheet` or `AppFeedback` toast.
- **Direct OTA Distribution & CI/CD Pipeline (`.github/workflows/auto_release.yml`)**:
  - Triggered on push to `live` or `release/**` and `workflow_dispatch`.
  - Enforces static analysis gate (`flutter analyze --fatal-warnings`), compiles release APK & Android App Bundle (.aab), uploads release APK to Supabase Storage bucket `app-releases` (with 250MB size limit and safe filename sanitization `1.0.1+2` -> `1.0.1-2`), and inserts new version record into `public.app_versions` via Supabase REST API curl.

## 30. 📐 CORE API DESIGN GUIDELINES & SOFTWARE PATTERNS

### 30.1 REST API Design Standards
1. **Versioning**: Use explicit URL path versioning (e.g. `/v1/trips` -> `/v2/trips`). Never apply breaking changes without deprecation.
2. **Pagination**: Set default page sizes (`limit=20`, `max=100`). Always return pagination metadata (total, limit, cursor/offset).
3. **Rate Limiting**: Return `429 Too Many Requests` with Redis sliding window headers (`X-RateLimit-Limit`, `X-RateLimit-Remaining`, `X-RateLimit-Reset`).
4. **Idempotency**: Accept `Idempotency-Key` headers on mutating requests (`POST`, `PATCH`, `PUT`) to prevent double-processing.
5. **HATEOAS**: Embed actionable metadata and dynamic next links (`_links`) in responses where appropriate.
6. **Meaningful HTTP Status Codes**: Use proper status codes (`200`, `201`, `400`, `401`, `403`, `404`, `409`, `429`, `500`). Never return `200 OK` with `{ "error": true }`.
7. **Filtering & Sorting**: Database-side query parameters (e.g. `/trips?status=active&sort=-created_at`). Never client-filter firehoses.
8. **Consistent Naming**: Plural nouns for collections (`/trips`, `/members`), consistent snake_case/lowerCamelCase, avoid verbs in paths.
9. **Auth in Headers**: Pass JWT tokens strictly via `Authorization: Bearer <token>`. Never in URL query parameters.
10. **Standard Error Envelopes**: Consistent `{ "error": { "code": "...", "message": "...", "details": [] } }` schema across all endpoints.

### 30.2 Flutter Architecture & Software Design Patterns
1. **Repository Pattern (Remote Single Source of Truth)**: UI widgets never execute raw Supabase/HTTP calls directly. All operations pass through typed domain repositories (`TripRepository`, `ExpenseRepository`, `ProfileRepository`, `AuthRepository`).
2. **MVI / MVVM State Management (Riverpod Notifiers)**: Unidirectional data flow via immutable states (`AsyncValue`, `Notifier`, `AsyncNotifier`). Zero global mutable state.
3. **Partitioned Multitenancy (Per-User Storage Isolation)**: Isolate local SQLite databases per user UUID (`DatabaseService.instance.switchUser(userId)`).
4. **Circuit Breaker & Offline Sync Queue**: Network mutation failures queue into `OfflineSyncQueue` for FIFO replay with exponential backoff on reconnection.
5. **Defense-in-Depth 3-Layer Encryption**: RSA-2048 keypair + AES-256-GCM data payload + TLS 1.3 transport.

### 30.3 Core Domain Models Overview
- **`TripModel` (`lib/core/models/trip_model.dart`)**: Represents a trip entity. Maps to `public.trips`. Derived styling via `AppTripTypes`. Never query dropped fields (`destination_lat/lng`, `invite_expires_at`, `cover_image_url`, `cover_color`, `cover_emoji`).
- **`MemberModel` (`lib/core/models/member_model.dart`)**: Trip participant with roles (`MemberRole`), permissions, GCash details, and privacy-formatted display name (`MemberModel.formatDisplayName`).
- **`ItineraryStop` (`lib/core/models/itinerary_model.dart`)**: Itinerary stop with timing, location coordinates, booking reference, and transport metadata.
- **`ExpenseModel` (`lib/core/models/expense_model.dart`)**: Group expense with payer, amount, receipt image URL, approval status, and split calculations.
- **`PackingItem` (`lib/core/models/packing_model.dart`)**: Packing checklist item with custom category, assignment, and completion status.

## 31. 🗺️ GOOGLE MAPS LINK RESOLVER & PIN LOCATION INTEGRATION (PLAN 5 / IMP-117)
- **Zero-Cost Link Resolution (`GoogleMapsParserService`)**:
  - Automatically parses shortened links (`maps.app.goo.gl`, `goo.gl/maps`), web location URLs (`google.com/maps/place/...`), search links (`maps.google.com/?q=...`), and raw latitude/longitude coordinate pairs (`14.5995, 120.9842`).
  - Follows HTTP redirects safely via `Dio` client without requiring paid Google Maps Places API keys.
  - Extracts coordinates via regex (`@lat,lng` and query parameters) and location names from URL paths.
  - Enriches coordinates with human-readable addresses via `PhilippineGeocodingService.reverseGeocode`.
  - Infers `StopType` automatically (`hotel`, `food`, `transport`, `activity`) based on place naming semantics (e.g. *Resort*, *Jollibee*, *Terminal*).
- **Interactive Pinning in `MapPinPickerModal`**:
  - Pasting a Google Maps link or coordinates directly into the search bar flies the map camera (`_mapController.move`) and pins the exact location with a 16x zoom.
  - Includes an "Open in Google Maps" icon button for visual verification in the native Google Maps app via external URL intent.
- **Form Auto-Fill in `LocationPicker` & `AddStopForm`**:
  - Pasting links or coordinates into `LocationPicker` auto-populates place title, full address, and GPS coordinates.
  - In `AddStopForm`, auto-fills stop title and smartly pre-selects the inferred `StopType` if not already customized.

---

## 32. 🚀 TRIP DETAIL COMMAND CLUSTER: ANNOUNCEMENTS, DEPARTURE ADVISORY & TARA COPILOT (PLANS 20, 11, & 16 / IMP-119)

### 32.1 Plan 20: Chat Announcements Engine & Trip Detail Command Hub
- **Group Chat Integration & Auto-Pinning**:
  - `ChatRepository.sendMessage(..., isPinned: true)` persists message with announcement flag and creates an entry in `tripAnnouncementsProvider(tripId)`.
  - `ChatAttachmentPickerSheet` provides a dedicated "📢 Trip Announcement" item with Urgent Alert (`#D85A30`) vs Notice (`#EF9F27`) priority classification.
- **Trip Detail Announcements Card (`TripAnnouncementsCard`)**:
  - Prominently positioned on `TripDetailScreen` below the weather widget / HUD.
  - Features real-time priority badge, relative time ago indicator, author name, collapsible state for acknowledged notices, and a full announcement history bottom modal.
  - Includes 1-tap "Open in Chat →" button with smooth navigation and deep-linking to the chat conversation.

### 32.2 Plan 11: Meet-up Assembly, Smart Countdown & Departure Detection `[IMP-136]`
- **Day 1 Stop 0 Auto-Provisioning & Sync**:
  - `CreateTripFlow._seedInitialItinerary()` provisions Day 1 Stop 0 ("Meet-up & Assembly: {departure}") with coordinates and assembly time parsed from `TransportDetail.departureTime`.
  - `TripRepository.updateTrip()` syncs Stop 0 title, address, lat/lng, and `time_start` whenever the departure point changes; auto-inserts Stop 0 if Day 1 has no stops.
  - Title-matching uses `transport` type OR title containing `meet-up`/`assembly`/`departure` for resilient identification.
- **Departure Advisory Engine (`DepartureAdvisoryService`)**:
  - 5-state machine: `onTime` (>60m), `approachingGracePeriod` (0–60m), `withinGracePeriod` (past assembly, before wheels-up), `delayed` (past wheels-up), `departed` (stop completed or GPS speed >5.5 m/s + >300m geofence exit).
  - Wheels-Up = Assembly Time + Grace Period (`transport_meta.grace_period_minutes`, default 15).
  - GPS distance via Haversine formula from `LocationTrackingService.lastSnapshot`.
- **`SmartDepartureAdvisoryCard`** (mounted on `TripDetailScreen`):
  - Replaces static `_LogisticsCard` when departure point is configured.
  - Real-time countdown gauge, status badge (ON TIME / ASSEMBLY SOON / GRACE PERIOD / DELAYED / DEPARTED), companion headcount ratio (`arrivedCount/totalCount`).
  - 1-tap "I'm Here" check-in via `toggleStopVisited()` with `itineraryStopsProvider` invalidation for instant headcount updates.
  - 1-tap "Navigate" launching Google Maps/Waze to departure coordinates via `NavigateRouteButton.launchDirectionsUrl()`.
  - Organizer-only "Depart Now / Rolling Out" manual override trigger.
  - 30-second auto-refresh ticker for countdown display.
- **`EditTripSheet` Meet-up & Assembly Logistics Section**:
  - `LocationPicker` for departure / meet-up point with lat/lng.
  - `TimeOfDay` assembly time picker persisted to `transport_meta.departure_time`.
  - 4-tier grace period buffer chips (`0m`, `15m`, `30m`, `45m`) persisted to `transport_meta.grace_period_minutes`.
  - Read-only wheels-up deadline preview computed as Assembly Time + Grace Period.
- **`TransportDetail` Model Extensions**:
  - `departureTime` (String?, 'HH:mm' format) and `gracePeriodMinutes` (int?) with full `toMap()`/`fromMap()` serialization.
- **`MemberModel.isOrganizer`**: `bool get isOrganizer => roles.contains(MemberRole.organizer)` convenience getter.
- **Zero Migration**: All new metadata stored in existing `trips.transport_meta` JSONB.

### 32.3 Plan 16: Tara Copilot Generative Travel Assistant
- **Dual-Path Resilient Execution (`GeminiAiService`)**:
  - Primary path: Secure Supabase Edge Function (`tara-copilot`) proxying to Gemini 1.5 Flash / 2.0.
  - Fallback path: Direct client-side Gemini API execution or offline contextual heuristics primed with local Philippine travel recommendations.
- **Interactive Tool Calling & In-Trip Action Chips**:
  - Copilot synthesizes contextual responses along with structured action chips (`CopilotActionChip`):
    - `addStop`: Directly provisions a recommended attraction or food spot to the active day itinerary via `itineraryDaysProvider`.
    - `addPackingItem`: Ingests suggested gear or essentials into `packingProvider` with category matching via `addItem`.
    - `logExpense`: Navigates to budget tracker with pre-populated expense parameters.
- **Entry Surfaces**:
  - Accessible via the "✨ Tara Copilot" tile in `TripQuickActionsGrid` and the "✨ Ask Tara" glass pill header button in `TripDetailScreen`.

---

## 33. 🛡️ USER ROLE SCOPE & PERMISSIONS MATRIX (IMP-127)

Enforces granular least-privilege permission gating across all feature screens via `MemberRolePermissions` extension on `MemberModel`.

### 33.1 Permission Matrix by Role
| Capability | Organizer | Treasurer | Navigator | Buyer | Documenter | Member |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Trip Settings** (`canManageTripSettings`) | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| **Members** (`canManageMembers`) | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| **Itinerary** (`canManageItinerary`) | ✅ | ❌ | ✅ | ❌ | ❌ | ❌ |
| **Log Group Expenses** (`canLogExpenses`) | ✅ | ✅ | ❌ | ✅ | ❌ | ❌ |
| **Approve/Reject Expenses** (`canApproveExpenses`) | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ |
| **Delete Any Expense** (`canDeleteAnyExpense`) | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ |
| **Delete Own Expense** | ✅ | ✅ | ❌ | ✅ | ❌ | ❌ |
| **Manage Group Packing** (`canManageGroupPacking`) | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| **Packing Templates / AI** (`canManagePackingTemplates`) | ✅ | ❌ | ✅ | ❌ | ❌ | ❌ |
| **Create Polls** (`canCreatePolls`) | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| **Post Announcements** (`canPostAnnouncements`) | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| **Pin Any Message** (`canPinMessages`) | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| **Manage Convoy** (`canManageConvoy`) | ✅ | ❌ | ✅ | ❌ | ❌ | ❌ |
| **Log Personal Expenses** (`canLogPersonalExpense`) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| **Manage Own Packing List** (`canManageOwnPackingList`) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| **Chat & Vote** | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |

### 33.2 Gated Screens & Action Points
- **Trip Detail (`trip_detail_screen.dart`)**: "Edit Trip" popup menu gated by `canManageTripSettings || isOwner`.
- **Budget (`budget_screen.dart`, `expense_log.dart`)**: Group expense FAB and "New" button gated by `canLogExpenses`. Approve/reject and delete any gated by `canApproveExpenses` and `canDeleteAnyExpense` (members can delete own).
- **Packing (`packing_screen.dart`)**: Templates button and AI auto-generation gated by `canManagePackingTemplates`. Item assignment, category deletion, and category addition gated by `canManageGroupPacking`. Members add items to their own list and delete own items.
- **Chat (`chat_screen.dart`)**: "Create Poll" chips and attachment sheet action gated by `canCreatePolls`. "Post Announcement" in attachment sheet gated by `canPostAnnouncements`. Pinning other messages gated by `canPinMessages` (own message pin always allowed).

---

## 34. 🔔 NOTIFICATIONS ARCHITECTURE & FLOATING TRAVEL BUBBLE (IMP-129)

Integrates a dual-tier notification framework (Plan 15) and floating convoy mini-HUD (Plan 12) across the application.

### 34.1 Global Notification Router (`NotificationRouter`)
- **Centralized Navigator Binding**: Uses `NotificationRouter.navigatorKey` registered on `MaterialApp` for headless or deep-linked navigations.
- **Payload Schema (`NotificationPayload`)**: Supports `targetScreen` (`itinerary`, `expenses`, `packing`, `chat`, `navigation`, `detail`, `notifications`), `tripId`, `targetItemId`, and custom arbitrary parameters.
- **Screen-Aware Duplicate Suppression**: Observes current route via `RouteObserver<PageRoute<dynamic>>` to avoid redundant pushes when the user is already on the target screen.

### 34.2 In-App Dynamic Island HUD (`InAppNotificationManager` & `InAppNotificationOverlay`)
- **Overlay Stack**: Rendered via `InAppNotificationOverlay` in `MaterialApp.builder` to display over all active views.
- **FIFO Queue & Priority**: `InAppNotificationManager` prioritizes urgent notifications (`isUrgent`) ahead of routine updates and auto-dismisses after 4.5s (or 7.0s for urgent items).
- **Interactive Gestures**: Swipe-up to dismiss, tap to trigger haptic feedback and route to the corresponding screen.

### 34.3 In-App Floating Travel Bubble HUD (`FloatingBubbleService` & `InAppFloatingBubbleContainer`)
- **Bubble State & Physics**: Draggable circular badge with magnetic edge snapping to screen borders.
- **Expanded Mini-HUD (`_MiniHudCard`)**:
  - Displays next stop name, ETA countdown, and distance.
  - Companion distance telemetry radar (closest tail).
  - Quick action shortcuts to "Log Toll/Gas" (`expenses`) and "Open Map" (`navigation`).
- **Surface Triggers**: Accessible via "Pop out Convoy Bubble" in `LiveNavigationScreen` header and "Pop out Bubble" in `TripDetailScreen` popup menu.

### 34.4 Dual-Cloud Remote Push & Crash Telemetry (Plan 21 / IMP-141)
- **Dual-Cloud Division of Labor**:
  - **Supabase**: Primary database, RLS security boundary, asset storage, real-time WebSocket channels (`trip:location:{tripId}`).
  - **Firebase**: Native edge device wake-up (`firebase_messaging`), uncaught exception forensics (`firebase_crashlytics`), and Phone Auth foundation (`firebase_auth`).
- **Remote Push Relay (`supabase/functions/push-relay/index.ts`)**:
  - Dispatches high-priority FCM HTTP v1 notifications using server keys to user device tokens (`fcm_token` column on `public.users`) or trip topics (`/topics/trip_{tripId}`).
  - Inserts notification records into `public.notifications` table for unified in-app notification center history.
- **Client Processing Pipeline**:
  - **Terminated / Background**: FCM wakes Android/iOS OS; user tap passes standardized `NotificationPayload` to `NotificationRouter.instance.navigateTo(payload)`.
  - **Foreground**: `FcmService` translates remote messages into `InAppNotificationItem` and calls `InAppNotificationManager.post(item)` for non-disruptive floating toast banners (suppressed if the user is already on the target screen).

---

## 35. 🧭 FLEXIBLE TRIP MAP & ADVENTURE OFF-GRID SUITE (PLAN 10 / IMP-135)

Decouples rigid coordinate and map requirements, introducing first-class support for off-grid adventure roaming, sequential multi-point road trips, and battery-saving mapless travel.

### 35.1 Domain Models & JSONB Persistence
- **`JourneyMode` Enum (`trip_model.dart`)**:
  - `JourneyMode.standard`: Full interactive map, live route line, and GPS navigation.
  - `JourneyMode.adventure`: Off-grid trail tracking, heading/compass bearings, waypoint milestones.
  - `JourneyMode.multiPoint`: Sequenced multi-hub road/island trips connecting multiple major destinations.
- **`TripModel` Computed Getters**:
  - `isMapEnabled`: Defaults to `true`; checks `destination_details['map_enabled']`.
  - `journeyMode`: Parsed from `destination_details['journey_mode']` with `JourneyMode.standard` fallback.
  - `destinationHubs`: Extracted from `destination_details['hubs']` as `List<String>`.
  - `isAdventureMode`, `isMultiPointMode`: Quick booleans for responsive UI checks.
- **Zero-Migration Storage**: All map toggles and hub lists persist in the existing `trips.destination_details` JSONB column.

### 35.2 Adaptive UI & Floating Dock Architecture
- **`ItineraryBottomDock` Dynamic Hero Action**:
  - **Standard**: `[ 🧭 Live Nav ]` (solid coral gradient) -> Opens live navigation.
  - **Adventure**: `[ 🧭 Adventure Compass ]` (adventure emerald gradient) -> Opens `AdventureCompassSheet`.
  - **Map-Disabled**: `[ 📋 Timeline View ]` -> Focuses chronological stop checklist.
- **Adaptive Secondary Action**:
  - Standard/Enabled: `[ 🗺️ Day Map ]` (frosted pill) -> Opens `ItineraryMapSheet`.
  - Map-Disabled: `[ 🗺️ Enable Map ]` -> Opens modal prompt to re-enable map tracking or view stops on map.
- **`AdventureCompassSheet`**:
  - Live GPS heading radar with rotating north needle and bearing degrees (`342° NNW`).
  - Next stop distance, target coordinate indicator, and battery-saver off-grid status.
  - Direct 1-tap external GPS launcher (`geo:`, Google Maps) for offline waypoint navigation.
- **`_MultiHubRouteStrip` (`itinerary_screen.dart`)**:
  - Horizontal scrolling destination breadcrumb bar indicating progress across sequential journey hubs.
  - Highlighted active hub chip with arrow dividers (`Tagaytay → Nasugbu → Batangas City`).
- **Trip Detail Hub & Quick Actions**:
  - Adventure pill badge (`🏔️ Adventure Mode`) displayed on hero banner.
  - Multi-hub route banner displaying complete destination sequence.
  - Quick action map button intelligently switches to Compass when adventure mode is active or shows disabled feedback.
- **`EditTripSheet` Integration**:
  - Interactive "Map & Journey Style" section allowing organizers to toggle map tracking, switch between Standard / Adventure / Multi-Hub styles, and manage sequential hub tags on existing trips.

---

## 36. Plan 14: Day Map Intelligent Route Optimization, OSRM Road Snapping & Offline Map Tile Cache

### 36.1 OSRM Routing Engine (`OsrmRoutingService`)
- **Location**: `lib/core/services/osrm_routing_service.dart`
- **Provider URL**: `https://router.project-osrm.org` (public OpenStreetMap routing service, no API key required).
- **Core Methods**:
  - `getRoute(List<LatLng> waypoints, {CancelToken? cancelToken}) -> Future<OsrmRouteResult>`: Returns street-level decoded polyline geometry, per-leg distances/durations, total distance in km, and travel time in minutes.
  - `getTable(List<LatLng> points, {CancelToken? cancelToken}) -> Future<OsrmTableResult?>`: Queries `/table/v1/driving/` for pairwise NxN driving distances and durations for TSP optimization.
- **Resilience & Fallback Architecture**:
  - LRU memory cache (64 entries) keyed by high-precision coordinate string hashes.
  - Automatic 500ms internal request debouncing to prevent server rate limiting.
  - Graceful straight-line fallback (`isStraightLineFallback = true`) with Haversine distance and 45 km/h driving speed estimations when network is offline or times out.
  - Minimal route fallback (`isStraightLineFallback = true`) returned immediately for < 2 waypoints with 0 distance and 0 duration.

### 36.2 Offline Map Tile Caching & Cache Provider (`MapTileConfig`)
- **Location**: `lib/core/constants/map_tile_config.dart`
- **Class**: `CachedTileProvider extends TileProvider`
- **Implementation**:
  - Wraps FlutterMap tile loading using `CachedNetworkImageProvider` to automatically persist fetched Mapbox and CartoDB raster tiles to device disk storage.
  - Provides a 7-day TTL cache policy and LRU eviction budget.
  - Maps loaded during online planning remain fully renderable and interactive in remote Philippine destinations with zero cellular reception.
  - Provides `MapTileConfig.buildOfflineCacheBadge()` overlay pill indicating offline/cached map mode.

### 36.3 Philippine Geocoding Hardening (`PhilippineGeocodingService`)
- **Location**: `lib/core/services/philippine_geocoding_service.dart`
- **Protection**:
  - Minimum 400ms request debounce guard ensuring compliance with Nominatim's 1 req/sec usage policy.
  - Exponential backoff retry loop (1s -> 2s -> 4s) on HTTP 429 rate limit responses.
  - Expanded 64-slot LRU memory cache for fast repeat searches.

### 36.4 TSP Route Sequence Optimizer ("Find Best Way")
- **Location**: `lib/core/services/route_optimization_service.dart`
- **Algorithm**:
  - Nearest-neighbor construction heuristic combined with 2-opt path uncrossing improvement passes.
  - Uses OSRM Table API distance matrix with automatic Haversine matrix fallback.
  - **Pinned Stop Constraints**: Preserves user-pinned fixed-time commitments (hotel check-in, scheduled dinner) at exact sequential indices while optimizing flexible attraction stops in between.
  - Exposes `OptimizationResult` detailing original distance, optimized distance, distance saved in km, and percentage saved.
- **UI Surface**: `OptimizeRouteModal` (`lib/features/itinerary/widgets/optimize_route_modal.dart`) invoked from `ItineraryMapSheet` and day actions, previewing sequence comparison and applying batch reorder via `ItineraryNotifier.setDayStops()`.

### 36.5 Geofence Proximity & Auto-Arrival Detection
- **Location**: `lib/core/services/geofence_arrival_service.dart`
- **Detection**:
  - Automatically monitors live user coordinates via `LocationTrackingService.instance.snapshotStream`.
  - Fires `arrivalStream` when user is within 100 meters (Haversine perimeter) of an upcoming uncompleted stop.
  - 30-minute stop cooldown and session visited set prevent duplicate triggers.
  - Provides `_ArrivalCelebrationDialog` celebration card modal with 1-tap "Mark Visited" confirmation.

---

## 37. What's New & App Update Release Notes Architecture (`IMP-138`)

### 37.1 Version Delta & First-Run Tracking (`WhatsNewService`)
- **Location**: `lib/core/services/whats_new_service.dart`
- **Encrypted Keystore Storage**: Backed by Android Keystore `FlutterSecureStorage` (AES-256-GCM / RSA-2048) and iOS Keychain (`whenUnlocked`).
- **Keys**:
  - `tara_last_seen_app_version`: Persists highest acknowledged version string (e.g. `1.0.1+1`).
  - `tara_last_snooze_update_timestamp`: Expiration timestamp for snoozed soft update reminders (24-hour window).
  - `tara_last_snooze_version`: The target version string that was snoozed.
- **Delta Evaluation**:
  - `shouldShowWhatsNewOnLaunch()`: Compares current binary SemanticVersion against `last_seen_app_version`. Returns true strictly when runtime version is greater than the recorded version.
  - On fresh install, seeds current version to prevent interrupting initial onboarding.
  - `snoozeUpdatePrompt(targetVersion, [duration = 24h])`: Suppresses non-mandatory update sheets for 24 hours.

### 37.2 Structured Release Notes & Fallback Manifest (`WhatsNewModel`)
- **Location**: `lib/core/models/whats_new_model.dart`
- **Categories**:
  - `WhatsNewCategory.feature`: 🚀 `NEW` (Coral fill, `Stars` icon)
  - `WhatsNewCategory.improvement`: ⚡ `IMPROVED` (Sunset/Amber fill, `Bolt` icon)
  - `WhatsNewCategory.security`: 🛡️ `PRIVACY & SECURITY` (Forest green fill, `Shield` icon)
  - `WhatsNewCategory.fix`: 🐞 `REFINED` (Blue fill, `Handyman` icon)
- **Tag Parser (`ReleaseNotesData.parse`)**:
  - Dynamically extracts bracket tags `[NEW]`, `[FEAT]`, `[PERF]`, `[SEC]`, `[FIX]` from Supabase remote `release_notes`.
  - Parses bullet items, highlights, and colon-delimited titles and descriptions.
  - **`TaraReleaseManifest`**: Bundled local repository of curated release highlights for Tara versions (e.g. `1.0.1`, `1.0.0`), guaranteeing rich changelog presentation even during complete offline network cutoffs.

### 37.3 Interactive Presentation UI (`WhatsNewDialog`)
- **Location**: `lib/core/widgets/versioning/whats_new_dialog.dart`
- **Modes**:
  - `WhatsNewMode.whatsNew`: Post-update celebration and on-demand changelog review with "Awesome, Let's Explore" confirmation.
  - `WhatsNewMode.updateAvailable`: Pre-update announcement with integrated `ApkDownloadInstaller` progress stream and "Remind Later" snooze CTA.
- **Features**:
  - Real-time category filter chips with item counters.
  - Hero header with brand gradient and Playfair Display typography.
  - Integrated into `HomeScreen` post-frame lifecycle and `ProfileAccountCard` version tile.

---

## 38. Unified Firebase & Supabase Cloud Ecosystem (`IMP-141`)

### 38.1 Dual-Cloud Partition Architecture
- **Supabase Core**: Relational database (PostgreSQL 15), Row Level Security (RLS), Supabase Storage buckets (`avatars`), PostgREST CRUD, and Realtime WebSocket presence/channels. Single source of truth.
- **Firebase Device Edge**: Native hardware push wake-up via `firebase_messaging` (FCM), native and Flutter framework crash forensics via `firebase_crashlytics`, and phone authentication via `firebase_auth`.

### 38.2 Remote Device Wake-up (`FcmService`)
- **Location**: `lib/core/services/fcm_service.dart`
- **Background Isolate**: `firebaseMessagingBackgroundHandler` handles background/terminated FCM payloads.
- **Deep-Link Navigation**: Dispatches to `NotificationRouter` for auto-navigation to Chat, Expenses, Navigation, or Profile.
- **Foreground Bridge**: Passes foreground push payloads to `InAppNotificationManager.post()` for non-blocking dynamic toast presentation with route de-duplication.
- **Edge Relay**: Supabase Edge Function `push-relay` relays trip notifications from database webhooks to FCM HTTP v1.

---

## 39. E-Wallet OTP Verification & Clean QR Processing Architecture (`IMP-142`)

### 39.1 Provider-Agnostic Abstraction (`EWalletVerificationService`)
- **Location**: `lib/core/services/ewallet_verification_service.dart`
- **Interface**:
  - `sendOtp(String phoneNumber)`: Formats and dispatches Firebase Phone Auth SMS.
  - `verifyOtp(String verificationId, String smsCode)`: Validates 6-digit code.
  - `decodeQrPayload(String rawQrData)`: Extracts phone number from provider-specific QR payload.
  - `validateQrMatchesVerifiedNumber(String qrNumber, String verifiedNumber)`: Normalizes to last 10 digits (`9XXXXXXXXX`) to guarantee invariant comparison regardless of `+63`, `09`, or national prefix formats.
- **Supported Providers**: `PaymentProvider.gcash` (`#007DFE`) and `PaymentProvider.maya` (`#2FB86E`).

### 39.2 GCash Concrete Service (`GcashVerificationService`)
- **Location**: `lib/core/services/gcash_verification_service.dart`
- **Phone Auth**: Wraps `FirebaseAuth.instance.verifyPhoneNumber`, with auto-retrieval timeouts, verification ID handling, and credential cleanup upon verification completion.
- **QR Payload Parser**: Decodes `qrph.gcash.com` URLs, `gcash://` deeplinks, standard URL parameter queries, and plain PH mobile numbers.

### 39.3 Smart QR Decoding, Cross-Validation & Regeneration Pipeline (`GcashQrProcessor`)
- **Location**: `lib/core/services/gcash_qr_processor.dart`
- **Barcode Detection**: Uses `MobileScannerController.analyzeImage(filePath)` to detect QR codes in local gallery screenshots.
- **Cross-Validation Invariant**: Phone number extracted from QR MUST match the user's verified phone number; rejects uploads with mismatched numbers.
- **Brand QR Regeneration**: Rather than saving raw screenshot clutter (battery bars, app chrome), decoded payload is regenerated into a pristine 320×320 px branded QR code (`qr_flutter`) styled with brand colors and exported to PNG.
- **Storage Target**: Uploaded to Supabase Storage `avatars/gcash_qr/{userId}.png`.
- **Safety Lifecycle**: Resetting or editing phone number or toggling payment provider immediately revokes verification (`gcash_verified = false`) and clears stored QR code.

---

*This document is the single source of architectural truth for Tara Travel. Update this file whenever database schemas, RPC functions, core repositories, or system flows are modified.*


