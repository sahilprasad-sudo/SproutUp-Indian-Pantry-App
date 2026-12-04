# Data Model Notes

Local persistence is built on **SwiftData**, coordinated through `SproutStore` (`Sprout/Models/SproutStore.swift`).

## State Coordination

- `SproutStore` uses the `@Observable` macro so SwiftUI views track only the properties they read.
- Authentication state integrates with **FirebaseAuth** (with `GoogleSignIn-iOS` package support).
- Future Firestore sync should treat local SwiftData records as an offline-first cache with deterministic conflict resolution.
