<div align="center">

# 🌱 SproutUp

**AI-powered kitchen, pantry and social cooking app for Indian households, built natively for iOS.**

![Swift](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-blue?logo=swift&logoColor=white)
![SwiftData](https://img.shields.io/badge/SwiftData-persistence-4B8BF5)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore%20%7C%20Storage-FFCA28?logo=firebase&logoColor=black)
![Gemini](https://img.shields.io/badge/Gemini-API-8E75B2?logo=googlegemini&logoColor=white)
![OpenAI](https://img.shields.io/badge/OpenAI-API-412991?logo=openai&logoColor=white)
<!-- Add once you have the link: [![App Store](https://img.shields.io/badge/App_Store-Download-0D96F6?logo=apple&logoColor=white)](YOUR_APP_STORE_LINK) -->

<img src="SproutUp_Promo.gif" width="280" alt="SproutUp demo" />

</div>

## Overview

Planning groceries and deciding "what do I cook today?" is a daily chore. SproutUp turns it into a conversation: type or speak your list in **Hinglish**, snap a photo of a handwritten *kirana parchi* or your fridge, and the AI builds and organizes your list, tuned for Indian kitchens. A built-in cooking feed lets users share what they made.

> Live on the App Store. **[Add your App Store link here]**

## Features

- **AI list assistant**: natural-language and Hinglish input ("2 kilo atta, 1 packet dahi aur adrak add kar do") parsed into structured items with quantities, categories and emoji.
- **Dish to list**: name a dish (e.g. Paneer Butter Masala) and get the ingredients you're missing.
- **Cook with what I have**: suggests meals from your in-stock pantry staples.
- **Parchi / fridge scanner**: vision model reads a handwritten grocery slip or a fridge photo and suggests items.
- **Voice input**: on-device speech recognition tuned for `en-IN`.
- **Household-aware**: household size and dietary preference shape every suggestion.
- **Multiple lists and templates**, running-low tracking for pantry staples, and shareable list text.
- **Social cooking feed**: post photos of your dishes, like, comment and share.
- **Accounts and cloud sync**: Firebase Auth with Firestore sync across devices; account and data deletion supported in-app.
- **Switchable AI provider**: Gemini or OpenAI behind one protocol.

## Tech stack

| Layer | Technology |
|---|---|
| UI | SwiftUI (`@Observable` store, Shimmer loading states) |
| Local persistence | SwiftData (`PantryList`, `GroceryItem`, `CookingPost`, `StoredChatMessage`) |
| Backend | Firebase Auth, Cloud Firestore, Firebase Storage |
| AI | Gemini API and OpenAI API via a LangChain-style chain (`PromptTemplate` → `ChatModel` → `JsonOutputParser`) |
| Speech | Apple `Speech` framework |
| Dependencies | `firebase-ios-sdk`, `GoogleSignIn-iOS` (Swift Package Manager) |

## Architecture

```
Views (SwiftUI)  →  SproutStore (@Observable, app state)  →  SwiftData (local, source of UI)
                                  │
                                  ├── FirebaseService  (Auth, Firestore sync, Storage)
                                  └── SproutAIChain    (prompt → ChatModel → parsed JSON)
                                          ├── GeminiService
                                          └── OpenAIService
```

Local-first: the UI reads from SwiftData and syncs to Firestore in the background. Full write-up in [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Getting started

See [docs/SETUP.md](docs/SETUP.md). In short:

```bash
git clone https://github.com/sahilprasad-sudo/Sprout.git
cd Sprout
cp Sprout/.env.example Sprout/.env        # add your own keys
# add your own GoogleService-Info.plist to the Sprout/ folder
open Sprout.xcodeproj
```

## Project structure

```
Sprout/
├── AI/           LLM chain, Gemini + OpenAI clients, speech, env loading
├── Models/       SwiftData models and AI DTOs
├── ViewModels/   SproutStore (app state and orchestration)
├── Services/     FirebaseService
├── Views/        Home, AI chat, cooking feed, cart, auth, settings
└── Components/   Reusable UI (shimmer)
```

## What I learned

- Designing a **local-first** sync model with SwiftData and Firestore.
- Getting **reliable structured output** from LLMs: schema-in-prompt, fence stripping, typed decoding.
- Prompting for a specific locale (Hinglish parsing, Indian pack sizes and ingredients).
- Wrapping two AI vendors behind one `ChatModel` protocol so they're swappable.

## Roadmap

- [ ] Move AI calls behind a server-side proxy (Firebase Cloud Functions) so no API keys ship in the app
- [ ] Unit tests for `SproutAIChain` parsing and `SproutStore`
- [ ] Split `SproutStore` into smaller feature stores
- [ ] Localization (Hindi)

## Author

**Sahil Prasad**, iOS and Applied AI Developer. [LinkedIn](#) · [Email](#)

## License

MIT, see [LICENSE](LICENSE).
