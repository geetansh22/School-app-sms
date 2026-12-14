# 🏫 School Management System — Admin & Teacher App

A multi-school (multi-tenant) school management app built with **Flutter** and **Supabase**. School admins run the whole school from one place, and teachers handle attendance, homework, marks and timetables. It runs on Android, iOS, Web, macOS, Windows and Linux.

This is the main app in a three-app system:

| App | Who uses it | Repo |
|---|---|---|
| **School App** (this repo) | School admins and teachers | `School-app-sms` |
| Parents App | Parents and guardians | [`Parents-App-SMS`](https://github.com/geetansh22/Parents-App-SMS) |
| Super Admin Panel | Platform owner (schools, billing) | [`Super-Admin-SMS`](https://github.com/geetansh22/Super-Admin-SMS) |

All three share one Supabase backend, and Row Level Security keeps each school's data separate.

## ✨ Features

**Admin**
- School onboarding, settings and academic year management
- Students: admission, profiles, search, class and section allocation
- Teachers: add/edit, subject and class assignments, access control, salary
- Fees: fee structures, collection, dues tracking and PDF receipts
- Exams and results: create exams, view results and class analytics
- Timetable builder with publish and duplicate-day tools
- Parent access codes so parents can link to their child
- Teacher leave management, reports, activity log and global search

**Teacher**
- Teacher dashboard and personal timetable
- Mark attendance, with attendance analytics
- Create homework and enter exam marks
- Leave requests

**Shared**
- Role-based login (admin / staff) with first-login password change and password reset
- Notifications, notices, library and transport modules
- PDF generation and printing for reports and receipts

## 🛠 Tech Stack

- **Flutter** (Dart 3) — one codebase for mobile, web and desktop
- **Riverpod** for state management, **go_router** for navigation
- **Supabase** — Postgres, Auth, RLS policies and RPC functions
- **fl_chart** for analytics charts, **pdf** / **printing** for documents

## 📁 Project Structure

```
lib/
├── core/            # config, theme, routing, auth state, providers
├── data/services/   # Supabase services (students, fees, attendance, results…)
└── features/        # one folder per module (admin, attendance, fees, results…)
supabase/sql/        # database schema, RLS policies, RPCs and migrations
test/                # unit, widget and live verification tests
tools/scratch/       # one-off browser automation scripts used during testing
```

## 🚀 Getting Started

**Prerequisites:** Flutter SDK (Dart ≥ 3.10) and a Supabase project.

```bash
git clone https://github.com/geetansh22/School-app-sms.git
cd School-app-sms
flutter pub get

flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

**Database setup:** run `supabase/sql/supabase_complete_master_schema.sql` in the Supabase SQL editor first, then apply the other migration files in that folder as needed.

> 🔒 Only the public (publishable/anon) key goes into the app. Never put the service-role key in client code.

## 🧪 Tests

```bash
flutter test
```

## 👤 Author

**Geetansh Dadani** — B.Tech CSE, JECRC Foundation
GitHub: [@geetansh22](https://github.com/geetansh22)
