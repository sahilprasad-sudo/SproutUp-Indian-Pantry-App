# Architecture

## Overview

SproutUp is a SwiftUI app with a single observable store, a local-first SwiftData layer, Firebase for accounts, sync and media, and an LLM chain for the AI features.

## Layers

### 1. Views (`Sprout/Views`)
SwiftUI screens: `HomeView`, `AIChatView`, `CookingFeedView`, `CreateCookingPostView`, `CookingCommentsSheet`, `CartSheetView`, `AuthView`, `SettingsView`. Views read state from `SproutStore` and call its methods. They hold no business logic.

### 2. State (`Sprout/ViewModels/SproutStore.swift`)
`SproutStore` is the `@Observable` source of truth for list state, AI chat, auth state and the cooking feed. It owns the `ModelContext`, calls `FirebaseService` and `SproutAIChain`, and decides when to sync.

### 3. Persistence (`Sprout/Models`)
SwiftData `@Model` types: `PantryList`, `GroceryItem`, `StoredChatMessage`, `CookingPost`, `CookingComment`. Plain `Codable` DTOs (`SuggestedItemDTO`, `AIResponsePayload`) carry data from the LLM into the models.

### 4. Cloud (`Sprout/Services/FirebaseService.swift`)
- **Auth**: email/password sign-up and sign-in, password reset, profile update, account deletion.
- **Firestore**: user profile, lists and items (upsert/delete), cooking posts, likes, comments, share counts.
- **Storage**: cooking photo upload and deletion.

### 5. AI (`Sprout/AI`)
A LangChain-style pipeline implemented natively in Swift:

```
PromptTemplate ──▶ ChatModel (Gemini | OpenAI) ──▶ JsonOutputParser<AIResponsePayload>
```

- `PromptTemplate` fills variables: household size, dietary preference, current list, pantry stock, user query.
- `ChatModel` is a protocol with `invoke(systemPrompt:userPrompt:)`; `GeminiService` and `OpenAIService` conform. `GeminiService` also supports image input for the parchi/fridge scanner.
- `JsonOutputParser` strips markdown code fences and decodes into typed payloads.
- `SpeechRecognizerService` wraps `SFSpeechRecognizer` (`en-IN`) for voice input.

## Data flow: "2 kilo atta, dahi add kar do"

1. User types or speaks in `AIChatView`.
2. `SproutStore.sendPrompt` builds context (current list, in-stock staples, household settings).
3. `SproutAIChain.run` formats the prompt and calls the selected provider.
4. The JSON reply is parsed into `[SuggestedItemDTO]`.
5. The user accepts suggestions, which become `GroceryItem`s in SwiftData.
6. `SproutStore` syncs the change to Firestore.

## Sync model

Local-first: the UI always renders from SwiftData. Mutations write locally, then push to Firestore (`syncItemToCloudIfNeeded`). On sign-in, `syncWithCloud` fetches cloud data and merges it into the local store.

## Known limitations / next steps

- AI provider keys are currently loaded client-side. The target design is a server-side proxy (Firebase Cloud Functions), with App Check to restrict callers.
- `SproutStore` is large (~1.2k lines); splitting it into list, auth, feed and chat stores would improve testability.
- No automated tests yet.
