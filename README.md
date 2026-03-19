# expense_tracker

Flutter expense tracker with Supabase-backed data access.

## Supabase setup

The app initializes Supabase during startup in `Lib/main.dart` through
`Lib/services/supabase_service.dart`.

Run the app with your project credentials:

```powershell
flutter run --dart-define=SUPABASE_URL=https://jagbmgdpkqyizmfumfdt.supabase.co --dart-define=SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImphZ2JtZ2Rwa3F5aXptZnVtZmR0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM2Nzk2NjIsImV4cCI6MjA4OTI1NTY2Mn0.IfgozK5FgrfFsAwgTZ7_-Y5C1c0yKMqgGTxsfxigH7E
```

You can also use a JSON file for local development:

```json
{
  "SUPABASE_URL": "https://jagbmgdpkqyizmfumfdt.supabase.co",
  "SUPABASE_ANON_KEY": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImphZ2JtZ2Rwa3F5aXptZnVtZmR0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM2Nzk2NjIsImV4cCI6MjA4OTI1NTY2Mn0.IfgozK5FgrfFsAwgTZ7_-Y5C1c0yKMqgGTxsfxigH7E"
}
```

Then start the app with:

```powershell
flutter run --dart-define-from-file=env.json
```
