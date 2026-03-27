# BuildWise Flutter Shell Structure

This structure maps directly to your phased plan and screen map.

```text
mobile/
└── lib/
    ├── main.dart
    ├── core/
    │   ├── routing/
    │   ├── theme/
    │   └── widgets/
    └── features/
        ├── auth/
        ├── projects/
        ├── expenses/
        ├── dashboard/
        ├── file_vault/
        ├── calculator/
        ├── ai_chat/
        ├── vendors/
        ├── reports/
        └── settings/
            ├── data/
            ├── domain/
            └── presentation/
```

Each feature folder already has `data/domain/presentation` subfolders to keep API, business logic, and UI separate.
