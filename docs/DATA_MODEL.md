# Data Model Notes

Local persistence is built on **SwiftData**, coordinated through `SproutStore` (`Sprout/Models/SproutStore.swift`).

## State Coordination

- `SproutStore` uses the `@Observable` macro so SwiftUI views track only the properties they read.
- Authentication state integrates with **FirebaseAuth** (with `GoogleSignIn-iOS` package support).
- Future Firestore sync should treat local SwiftData records as an offline-first cache with deterministic conflict resolution.

## Planned Core Entities

- **PantryItem** — name, Hinglish aliases, category, quantity, unit, running-low threshold, updated timestamp.
- **ShoppingList** — title, household scope, linked items, shareable text snapshot.
- **RecipeDraft** — dish name, required ingredients, matched pantry items, missing items list.
- **UserProfile** — household size, dietary preferences, preferred AI provider.

## Schema Evolution

When modifying `@Model` properties, prefer lightweight migrations (optional fields with default values) or add a versioned `Schema` plan before shipping to TestFlight users.

## Offline-First Behavior

- Keep pantry list browsing and editing instant via SwiftData even without connectivity.
- Queue AI requests and cloud sync mutations safely when offline.
