---
trigger: always_on
---

# Tara Travel — Architectural Memory & Anti-Hallucination Rules

Enforces factual ground truth across all Flutter and Supabase development in Tara Travel. For full schema listings, see `docs/MEMORY.md`.

## 1. Ground-Truth Schema & Forbidden Columns

- **`trips` Table**: Has `start_date`, `end_date`, `budget`, `split_method`, `owner_id`, `status`, `invite_code`, `type` / `trip_type`, `departure_point`, `departure_lat`, `departure_lng`, `departure_map_url`, `destination_details`, `transport_mode`, `transport_meta`.
  - **NEVER QUERY / INSERT**: `destination_lat`, `destination_lng`, `invite_expires_at`, `cover_image_url`, `discord_channel_id`, `cover_color`, `cover_emoji` (permanently dropped — styling/emoji derived from `trip_type` via `AppTripTypes`).
- **`itinerary_stops` Table**: Has `id`, `trip_id`, `name`, `description`, `stop_date`, `start_time`, `end_time`, `location_name`, `latitude`, `longitude`, `cost`, `stop_type`, `status`, `booking_ref`, `order_index`.
  - **NEVER QUERY**: `duration_min`, `google_place_id`, `photo_url`, `created_by`.
- **`packing_items` Table**: Has `id`, `trip_id`, `item_name`, `category`, `is_packed`, `is_custom`, `assigned_to_user_id`.
  - **NEVER QUERY**: `quantity`, `notes`, `created_by`, `checked_by`, `checked_at`.
- **`expenses` Table**: Has `id`, `trip_id`, `description`, `amount`, `category`, `paid_by_user_id`, `status`, `receipt_url`, `rejection_note`.
  - **NEVER QUERY**: `split_meta`, `rejected_by`.
- **`friends` Table**: Use `public.friends` exclusively. `friendships` table is permanently dropped.

## 2. RLS Anti-Recursion Rule

- **Strict Ban**: Never write `SELECT 1 FROM trip_members WHERE trip_id = ...` inside a `trip_members` RLS policy.
- **Always Use Helper Functions**: `public.is_trip_member(trip_id)`, `public.user_owns_trip(trip_id)`, `public.user_can_access_trip(trip_id)`.

## 3. Architecture & State Management

- **Remote Single Source of Truth**: `TripRepository` is a direct Supabase remote repository. Do not inject local Sembast caching for trips.
- **State Management**: `flutter_riverpod` exclusively. No Bloc, GetX, or legacy Provider.
- **Session & Partitioning**: `SecureSessionRepository` restores session on startup; `DatabaseService.instance.switchUser(userId)` partitions local store per user UUID.
- **3-Layer Encryption**: RSA-2048 client keypair in Android Keystore / iOS Keychain + AES-256-GCM data payload + TLS 1.3 transport.

## 4. Name Privacy Invariant

- Always format user display names via `MemberModel.formatDisplayName(name, hideSurname: profile.hideSurname)` (e.g. `Juan Dela Cruz` becomes `Juan D.`).

## 5. 🔄 Continuous Memory Synchronization Rule (MANDATORY)

- **Rule**: Whenever any new feature, SQL migration, RPC function, repository method, Riverpod provider, service, or bugfix is implemented:
  1. **Update `docs/MEMORY.md`**: Update schemas, function indexes, providers, and architectural invariants to match the current state.
  2. **Append to `docs/IMPLEMENTATION_MEMORY.md`**: Add a chronological entry with Milestone ID (`IMP-XXX`), modified files, architectural rationale, and verification checks.
  3. **Update `docs/CHANGELOG.md`** (or sync via `tools/generate_changelog.ps1`): Ensure changelog entries reflect changes.

## 6. 🧩 Component Reuse & Optimization Best Practices

- **Zero Hardcoding & Centralized Constants**: Never hardcode configuration parameters, dimensions, durations, magic strings, API routes, or style definitions. Centralize them in dedicated theme tokens, app constants, or type-safe configs.
- **Maximum Reusability First**: Audit and seamlessly reuse existing core UI components, common widgets, domain models, utility helpers, and service capabilities before declaring new ones. Avoid duplicate widget or logic implementations.
- **Performance & State Optimization**:
  - Keep Riverpod providers granular and targeted (`select`, family, or auto-dispose where appropriate) to avoid excessive widget rebuilds.
  - Employ `const` constructors wherever possible in Flutter widget trees.
  - Choose optimal algorithms ($O(1)$ lookups, memoization, efficient caching) for all data transformation pipelines.
  - Abstract repetitive UI blocks into modular, stateless sub-components or shared widgets in `core/` or `widgets/`.

## 7. ⚡ Anti-Scanning Token Saver Rule (MANDATORY)

- **Consult `docs/INDEX.md` First**: Always check `docs/INDEX.md` (~1,000 tokens) before scanning directories, loading multiple files, or doing repository-wide searches. It maps all routes, screens, models, providers, services, and repositories.
- **No Unrequested Full-File Dumps**: Never read massive documentation files (`IMPLEMENTATION_MEMORY.md`, `MEMORY.md`, `CHANGELOG.md`) in their entirety unless explicitly directed. Use targeted line slices (`view_file` with StartLine/EndLine) or exact keyword grep (`grep_search`).
- **No Automatic Full-Repo Audits**: Avoid triggering repository-wide file listings or multi-file inspections on general conversational prompts. Execute targeted, minimal file actions.

## 8. 📚 Ground-Truth Anchor: Always Prioritize `docs/`

- **Absolute Ground Truth**: All project context, schemas, governance, test cases, and architectural invariants in `d:\Spencer\Downloads\tara_travel\docs\` are the single source of truth for every task.
  - **`docs/INDEX.md`**: Master index of screens, routes, providers, repositories, and services. Consult first for system navigation.
  - **`docs/GOVERNANCE.md`**: Code standards, DevOps, security guidelines, and architectural rules.
  - **`docs/MEMORY.md`**: Authoritative database schema definitions, forbidden columns, RLS helpers, and RPC catalog.
  - **`docs/IMPLEMENTATION_MEMORY.md`**: Historical milestone tracker (`IMP-XXX`) and past architectural rationale.
  - **`docs/test_cases_and_ui_approval.md`**: QA scenarios, UI approvals, and acceptance criteria.
  - **`docs/ROADMAP.md` & `docs/CHANGELOG.md`**: Feature trajectory and release history.
  - **`docs/DevOps/`**: Pipelines, deployment specifications, and release workflows.
- **Precedence**: Any code or architecture decision must align with and adhere to the specifications in `docs/` without assumption or hallucination.



