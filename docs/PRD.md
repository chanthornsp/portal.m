# Lecturer Portal — Mobile Application
## Product Requirements Document

---

| Field | Value |
|---|---|
| **Version** | 1.0.0 |
| **Date** | June 11, 2026 |
| **Platform** | Flutter / Dart (iOS & Android) |
| **Status** | Draft |
| **Organization** | Norton University |

---

## Table of Contents

1. [Product Overview](#1-product-overview)
2. [Scope](#2-scope)
3. [Functional Requirements](#3-functional-requirements)
4. [Non-Functional Requirements](#4-non-functional-requirements)
5. [UX & Design Specifications](#5-ux--design-specifications)
6. [Technical Architecture](#6-technical-architecture)
7. [User Stories](#7-user-stories)
8. [Development Milestones](#8-development-milestones)
9. [Risks & Mitigations](#9-risks--mitigations)
10. [Appendix](#10-appendix)

---

## 1. Product Overview

### 1.1 Purpose

This Product Requirements Document (PRD) defines the specifications, features, and design guidelines for the **Norton University Lecturer Portal** mobile application. The app extends the existing web-based Lecturer Portal into a native mobile experience built with Flutter and Dart, enabling lecturers to manage their academic responsibilities from anywhere.

### 1.2 Background

Norton University currently operates a web-based Lecturer Portal that allows faculty to manage classes, track student assessments, view schedules, and monitor academic progress. Lecturers increasingly require mobile access to portal features between classes, during campus transit, and outside office hours. The mobile app will mirror the web portal's core functionality in a touch-optimized, offline-capable interface.

### 1.3 Target Users

| User Type | Profile | Primary Need |
|---|---|---|
| Full-time Lecturer | 4–6 classes/semester, office hours | Quick schedule & class overview |
| Part-time Lecturer | 1–2 classes, less campus time | Assess student work on the go |
| Department Head | Administrative oversight | Cross-class analytics & reports |

### 1.4 Goals & Success Metrics

- Reduce time-to-access for schedule and class info to **under 5 seconds** after app launch
- Achieve **70%+ weekly active usage** among all active lecturers within 3 months of launch
- Support **offline viewing** of schedule and class data
- Match **100% feature parity** with web portal Dashboard, Schedule, and Classroom modules
- Maintain app **crash rate below 0.5%** across sessions

---

## 2. Scope

### 2.1 In Scope — Version 1.0

- Dashboard screen with profile header, stats cards, quick actions, and daily schedule
- Schedule screen with weekly/monthly calendar view
- Classroom management screen (class list, student roster view)
- Assessment screen (list, status, submission overview)
- Timesheet screen (session log)
- Settings screen (profile, notifications, language)
- Authentication (login, token refresh, biometric unlock)
- Push notifications for upcoming classes and assessment deadlines
- Offline mode for schedule and class data

### 2.2 Out of Scope — Post v1.0

- Grade entry and grade book management
- Live video/lecture streaming
- Chat or messaging between lecturers and students
- Custom report generation or data export
- Integration with LMS platforms (Moodle, Canvas)

---

## 3. Functional Requirements

### 3.1 Authentication

#### 3.1.1 Login Screen

- University logo + app name displayed prominently
- Email/staff ID + password input fields with validation
- Biometric login (Face ID / fingerprint) toggle after first login
- Forgot password link — redirects to web portal reset flow
- Error states: invalid credentials, network timeout, account locked

#### 3.1.2 Session Management

- JWT token stored securely in Flutter Secure Storage
- Auto-refresh token 5 minutes before expiry
- Logout clears all local cache and tokens

---

### 3.2 Dashboard Screen

The Dashboard is the primary screen after login. It provides an at-a-glance summary of the lecturer's academic day and key metrics.

#### 3.2.1 Profile Header Card

- Lecturer avatar (from API), name, department, and online status dot
- Dynamic greeting: **Good Morning** (5am–12pm) / **Afternoon** (12pm–6pm) / **Evening** (6pm–midnight)
- Current academic year and semester displayed as chips
- Semester validity date range (e.g., `March 16 → August 22, 2026`)
- Current date shown with calendar icon

#### 3.2.2 Stats Summary Cards (2×2 Grid)

| Card | Value Source | Color | Tap Action |
|---|---|---|---|
| Today's Classes | API: daily schedule count | Blue `#2D5BE3` | Navigate to Schedule |
| Active Classes | API: active subjects | Green `#2DC653` | Navigate to Classroom |
| Total Students | API: enrolled students sum | Purple `#7950F2` | Navigate to Classroom |
| Active Assessments | API: non-expired assessments | Orange `#F76707` | Navigate to Assessment |

#### 3.2.3 Quick Actions

- Horizontal scrollable row of 3 action cards: **My Classrooms**, **Assessments**, **Assessment Topics**
- Each card: colored icon, title, subtitle, chevron arrow
- Tap navigates to the corresponding module screen

#### 3.2.4 Daily Schedule

- 7-day horizontal day-selector strip; today pre-selected with blue pill highlight
- Swipe left/right on day strip to navigate weeks
- Session cards displayed vertically below day selector
- Each session card shows: session number badge, time range, room, group count, subject name, student group chips, Morning/Afternoon badge
- Morning sessions: left accent bar in **Blue**; Afternoon: **Orange**
- Empty state: illustrated card with text *"No classes scheduled for this day"*

#### 3.2.5 Sidebar Panels (stacked below schedule on mobile)

- **Mini Calendar** — current month grid; today = blue circle, public holidays = red circle
- **Assessment Progress** — donut chart with completion %, Active / Completed / Total counts
- **Today's Summary** — Classes Today, Total Students, Recent Submissions with count badge

---

### 3.3 Schedule Screen

- Toggle between **Day**, **Week**, and **Month** views
- Week view: vertical time grid (8am–8pm) with session blocks color-coded by subject
- Month view: calendar with dot indicators for days with classes
- Tap any session block to open a session detail bottom sheet
- Session detail: full subject name, room, groups, time, attendee count, notes field

---

### 3.4 Classroom Screen

- List of active subjects with class code, room, enrolled count, and schedule summary
- Search and filter by subject name, semester, or group
- Tap a class to view class detail: syllabus progress, student list, recent activity
- Student list: sortable by name or student ID; search by name

---

### 3.5 Assessment Screen

- Tab bar: **Active**, **Completed**, **All**
- Assessment card: title, subject, due date, submission count vs. total
- Tap to view submissions list with student names, submission time, and status badges
- Filter by subject and due date range
- Assessment progress donut matches Dashboard widget

---

### 3.6 Timesheet Screen

- List of logged teaching sessions by week
- Each row: date, session number, subject, time in/out, duration
- Month summary: total hours taught, sessions count
- Export to PDF option (triggers share sheet)

---

### 3.7 Settings Screen

- **Profile** — avatar, name, ID — view only (edit redirects to web portal)
- **Notifications** — toggle for class reminders (15min before), assessment deadlines, new submissions
- **Language** — English / Khmer toggle
- **Appearance** — Light / Dark / System theme
- **About** — app version, university contact, privacy policy link
- **Logout** — button with confirmation dialog

---

## 4. Non-Functional Requirements

### 4.1 Performance

| Metric | Target |
|---|---|
| Cold start time | < 2.5 seconds on mid-range Android |
| Dashboard data load | < 1.5 seconds on 4G |
| Scroll frame rate | Consistent 60fps |
| Memory footprint | < 150MB during normal use |

### 4.2 Offline Capability

- Cache last-fetched schedule, class list, and assessment data using **Hive** or **Isar**
- Offline indicator banner displayed when network is unavailable
- Data freshness timestamp shown on cached screens
- Write actions (notes, attendance) queued and synced on reconnect

### 4.3 Security

- All API calls use HTTPS with **certificate pinning**
- JWT stored in Flutter Secure Storage (Keychain on iOS, Keystore on Android)
- Biometric authentication via `local_auth` package
- Screen content hidden in app switcher (`FLAG_SECURE` on Android)
- No sensitive data written to device logs

### 4.4 Accessibility

- All interactive elements have semantic labels for screen readers
- Minimum touch target size: **44×44dp**
- Text scales with system font size up to **130%**
- Color contrast ratio: ≥ 4.5:1 for normal text, ≥ 3:1 for large text (WCAG AA)

### 4.5 Platform Support

| Platform | Minimum Version | Target Version |
|---|---|---|
| Android | Android 8.0 (API 26) | Android 14 (API 34) |
| iOS | iOS 14.0 | iOS 17.x |
| Flutter SDK | 3.19+ | Latest stable |
| Dart SDK | 3.3+ | Latest stable |

---

## 5. UX & Design Specifications

### 5.1 Design System

#### Color Palette

| Token | Hex | Usage |
|---|---|---|
| Primary Blue | `#2D5BE3` | Buttons, active states, links |
| Accent Green | `#2DC653` | Active badge, success states |
| Accent Orange | `#F76707` | Assessments, afternoon sessions |
| Accent Purple | `#7950F2` | Student count cards |
| Background | `#F8F9FA` | Page background |
| Surface | `#FFFFFF` | Cards and modals |
| Text Primary | `#1A1A2E` | Headings and important text |
| Text Secondary | `#6B7280` | Captions and labels |
| Border | `#E9ECEF` | Card borders, dividers |

#### Typography

| Role | Font | Weight | Size |
|---|---|---|---|
| Display (greeting, numbers) | Inter | Bold | 22–28sp |
| Heading (section titles) | Inter | SemiBold | 17–20sp |
| Body | Inter | Regular | 14–15sp |
| Caption / Badge | Inter | Medium | 11–12sp |

### 5.2 Navigation

- **Bottom Navigation Bar** with 5 tabs: Dashboard, Schedule, Classroom, Assessment, Settings
- Icons: Material Symbols (outlined style), 24dp; active = filled + blue tint
- Tab switching uses `IndexedStack` (preserves scroll state)
- Back navigation: standard Android back + iOS swipe gesture
- Deep-link support for push notifications (e.g., `/assessment/:id`)

### 5.3 Motion & Animation

- **Page transitions** — Fade + slight upward slide (200ms, `Curves.easeOut`)
- **Card tap** — scale-down to 0.97, release back to 1.0 (100ms)
- **Day selector pill** — animated slide using `AnimatedContainer` (150ms)
- **Donut chart** — draws on first view (700ms, `Curves.easeInOut`)
- **Skeleton loaders** — shimmer effect shown during API calls
- Respect system reduce-motion preference via `MediaQuery.disableAnimations`

### 5.4 Component Specifications

#### Stats Card
```
┌──────────────────────────┐
│  TODAY'S CLASSES         │
│                    📅    │
│        4                 │
│  Scheduled for today     │
└──────────────────────────┘
```
- Rounded corners 12dp, `BoxShadow` opacity 0.06
- Large bold number (28sp), category label above (10sp caps), description below (12sp muted)
- Pastel background tinted to match card accent color

#### Session Card
```
┌──────────────────────────────────────────────┐
│ [■] SESSION │ 08:35–10:05  │ G-211 · 2 groups│
│  2          │ Introduction Artificial         │
│             │ Intelligence (AI)               │
│             │ [Com2MS5] [Com2MS6]  [Morning]  │
└──────────────────────────────────────────────┘
```
- Left-side colored bar: Blue (Morning), Orange (Afternoon)
- Session number in a colored circular badge
- Group chips: small grey `Chip` widgets
- Morning/Afternoon: color-coded `Chip`

#### Quick Action Card
```
┌─────────────────────┐
│  [🗂]               │
│  My Classrooms      │
│  View and manage    │
│  your subjects    → │
└─────────────────────┘
```
- Min width 140dp, border `1px #E9ECEF`
- Colored circular icon background 40dp
- Title bold 13sp, subtitle muted 11sp, arrow icon right-aligned

---

## 6. Technical Architecture

### 6.1 State Management

- **Riverpod** (`flutter_riverpod`) for global state and dependency injection
- `AsyncNotifierProvider` for API-bound data with loading / error / data states
- `StateProvider` for simple UI state (selected day, active tab, theme)

### 6.2 Package Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_riverpod` | ^2.5 | State management |
| `dio` | ^5.4 | HTTP client with interceptors |
| `flutter_secure_storage` | ^9.0 | JWT secure storage |
| `local_auth` | ^2.2 | Biometric authentication |
| `hive_flutter` | ^1.1 | Offline data cache |
| `table_calendar` | ^3.1 | Calendar widget |
| `fl_chart` | ^0.68 | Donut / bar charts |
| `cached_network_image` | ^3.3 | Avatar image caching |
| `google_fonts` | ^6.1 | Inter font family |
| `shimmer` | ^3.0 | Skeleton loading effect |
| `go_router` | ^13.0 | Declarative routing + deep links |
| `firebase_messaging` | ^14.x | Push notifications |
| `intl` | ^0.19 | Date / number formatting |
| `connectivity_plus` | ^6.0 | Network status detection |
| `json_serializable` | ^6.7 | Model code generation |

### 6.3 Folder Structure

```
lib/
├── core/
│   ├── theme/           # ThemeData, color tokens, text styles
│   ├── router/          # go_router configuration, route guards
│   ├── network/         # Dio client, interceptors, error models
│   └── constants/       # API base URLs, app constants
│
├── features/
│   ├── auth/
│   │   ├── data/        # AuthRepository, AuthModel, AuthApi
│   │   ├── domain/      # AuthNotifier, AuthState
│   │   └── presentation/ # LoginScreen, BiometricPrompt
│   ├── dashboard/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── schedule/
│   ├── classroom/
│   ├── assessment/
│   ├── timesheet/
│   └── settings/
│
├── shared/
│   ├── widgets/         # StatsCard, SessionCard, DaySelector,
│   │   │                  AppBottomNav, SkeletonLoader, BadgeChip
│   └── extensions/      # DateTimeExtensions, StringExtensions
│
└── gen/                 # Generated asset/font registrations
```

### 6.4 API Integration

- Base URL configured per environment (`dev` / `staging` / `production`) via `--dart-define`
- Dio interceptors handle: JWT injection, 401 token refresh, logging, error normalization
- All endpoints return JSON; models generated with `json_serializable` + `build_runner`
- API error codes mapped to user-facing localized strings

### 6.5 Offline Architecture

```
API Response
     │
     ▼
Repository Layer
     │
     ├──► Hive Cache (write-through)
     │
     └──► Riverpod AsyncNotifier
               │
               ▼
           UI Screen
           (shows cached data + freshness label when offline)
```

---

## 7. User Stories

### 7.1 Dashboard

| ID | User Story | Acceptance Criteria | Priority |
|---|---|---|---|
| D-01 | As a lecturer, I want to see today's class count on the dashboard so I can plan my day at a glance. | Stats card shows correct count from API; updates on pull-to-refresh. | P0 |
| D-02 | As a lecturer, I want a personalized greeting so the app feels welcoming. | Greeting changes based on time of day and shows lecturer's first name. | P1 |
| D-03 | As a lecturer, I want to tap a stats card to go directly to that module. | Tapping each card navigates to the correct screen. | P0 |
| D-04 | As a lecturer, I want to see my schedule for any day this week by tapping the day selector. | Day selector highlights the selected day; session list updates immediately. | P0 |
| D-05 | As a lecturer, I want to see my assessment completion rate at a glance. | Donut chart reflects current Active/Completed counts from API. | P1 |

### 7.2 Authentication

| ID | User Story | Acceptance Criteria | Priority |
|---|---|---|---|
| A-01 | As a lecturer, I want to log in with my staff ID and password. | Successful login stores token; failed login shows specific error message. | P0 |
| A-02 | As a returning user, I want to use biometric login so I can access the app faster. | After first login, biometric prompt appears on subsequent app opens. | P1 |
| A-03 | As a lecturer, I want the app to keep me logged in between sessions. | Token refresh runs silently; user not forced to re-login for 30 days. | P0 |

### 7.3 Schedule

| ID | User Story | Acceptance Criteria | Priority |
|---|---|---|---|
| S-01 | As a lecturer, I want to see my full weekly schedule in a time-grid view. | Week view shows all sessions as colored blocks at correct time slots. | P0 |
| S-02 | As a lecturer, I want to tap a session to view its full details. | Bottom sheet opens with room, groups, time, and notes for the session. | P1 |
| S-03 | As a lecturer, I want my schedule to load even without an internet connection. | Cached schedule data shown with offline indicator and last-updated timestamp. | P0 |

### 7.4 Assessment

| ID | User Story | Acceptance Criteria | Priority |
|---|---|---|---|
| AS-01 | As a lecturer, I want to see all active assessments so I can track upcoming deadlines. | Active tab shows all assessments with due date not yet passed. | P0 |
| AS-02 | As a lecturer, I want to see how many students have submitted an assessment. | Each assessment card shows submission count vs. total enrolled. | P0 |
| AS-03 | As a lecturer, I want to filter assessments by subject. | Filter dropdown updates the list to show only the selected subject. | P1 |

---

## 8. Development Milestones

| Phase | Milestone | Deliverables | Target |
|---|---|---|---|
| Phase 1 | Foundation | Project setup, design system, auth flow, navigation shell | Week 2 |
| Phase 2 | Core Screens | Dashboard, Schedule, Classroom screens with API integration | Week 5 |
| Phase 3 | Secondary Screens | Assessment, Timesheet, Settings screens | Week 7 |
| Phase 4 | Offline & Polish | Offline cache, push notifications, animations, error states | Week 9 |
| Phase 5 | QA & Launch | Internal testing, UAT with 10 lecturers, store submission | Week 11 |

### Sprint Breakdown

```
Week 1–2  │ Foundation
          │ ├─ Repo setup, CI/CD (GitHub Actions)
          │ ├─ Design tokens, theme, fonts
          │ ├─ go_router configuration + bottom nav shell
          │ └─ Login screen + JWT auth flow

Week 3–5  │ Core Screens
          │ ├─ Dashboard: profile header, stats cards
          │ ├─ Dashboard: day selector + session cards
          │ ├─ Dashboard: calendar, assessment progress, summary
          │ ├─ Schedule: week/month view
          │ └─ Classroom: list + class detail

Week 6–7  │ Secondary Screens
          │ ├─ Assessment: tabs, cards, submission list
          │ ├─ Timesheet: session log + export
          │ └─ Settings: all sections

Week 8–9  │ Offline & Polish
          │ ├─ Hive caching layer for all screens
          │ ├─ Connectivity detection + offline banner
          │ ├─ Firebase push notifications
          │ ├─ Skeleton loaders + error states
          │ └─ Motion polish (transitions, animations)

Week 10–11│ QA & Launch
          │ ├─ Unit + widget tests (≥ 70% coverage)
          │ ├─ Integration tests (critical flows)
          │ ├─ UAT with 10 Norton University lecturers
          │ ├─ Accessibility audit
          │ └─ App Store + Play Store submission
```

---

## 9. Risks & Mitigations

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| API endpoints not ready on schedule | Medium | High | Mock API server using `json_server` during development; agree on contracts early with backend team. |
| Khmer language rendering issues in Flutter | Medium | Medium | Test Khmer font rendering in week 1; use Noto Sans Khmer as fallback. |
| Session token expiry breaks offline flow | Low | Medium | Implement token refresh queue and offline-first fallback logic. |
| Low adoption due to feature gaps vs. web | Medium | High | Prioritize P0 features for v1; communicate scope clearly to faculty via IT announcement. |
| App store review delays | Low | Low | Submit TestFlight / Play Internal track 2 weeks before target launch date. |
| Performance issues on low-end Android devices | Medium | Medium | Profile on Android 8 device from week 3; use `const` widgets and `RepaintBoundary` strategically. |

---

## 10. Appendix

### 10.1 Glossary

| Term | Definition |
|---|---|
| **Session** | A single class meeting instance (e.g., Session 2, 08:35–10:05) |
| **Subject** | An academic course (e.g., Introduction to Artificial Intelligence) |
| **Group** | A student cohort enrolled in a subject (e.g., Com2MS5) |
| **Academic Year** | The 12-month period covering two semesters (e.g., 2025-2026) |
| **Active Assessment** | An assessment whose due date has not yet passed |
| **Semester** | One of two academic periods per year (S1: Sep–Feb, S2: Mar–Aug) |

### 10.2 Reference Documents

- Lecturer Portal Web App — Screenshot (June 11, 2026)
- Norton University Brand Guidelines
- Flutter/Dart Mobile UI Prompt (v1.0)
- API Contract Document *(to be provided by backend team)*

### 10.3 Environment Configuration

```dart
// dart-define environment variables
const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://api-dev.portal.norton.edu.kh',
);

const String appEnv = String.fromEnvironment(
  'APP_ENV',
  defaultValue: 'development',
);
```

### 10.4 Document History

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0.0 | June 11, 2026 | Product Team | Initial draft based on web portal screenshot analysis |

---

*Confidential — Norton University Internal Use Only*