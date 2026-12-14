# Setup

## Requirements

- Xcode (latest stable) and an iOS deployment target of 18.6 or later (check the project settings)
- A Firebase project
- A Gemini API key and/or an OpenAI API key

## 1. Clone

```bash
git clone https://github.com/sahilprasad-sudo/Sprout.git
cd Sprout
```

## 2. Firebase

1. Create a project in the [Firebase console](https://console.firebase.google.com) and add an iOS app using the bundle ID from Xcode.
2. Enable **Authentication** (Email/Password), **Cloud Firestore** and **Storage**.
3. Download your `GoogleService-Info.plist` and place it in `Sprout/` (it is git-ignored).
4. Set Firestore and Storage **security rules** so users can only read and write their own data.
5. In Google Cloud Console, restrict the iOS API key to your bundle ID.

## 3. API keys

```bash
cp Sprout/.env.example Sprout/.env
```

Edit `Sprout/.env`:

```
OPENAI_API_KEY=your_openai_key
GOOGLE_API_KEY=your_gemini_key
```

In Debug builds the app reads `.env` straight from the source tree. **Do not add `.env` to the target's "Copy Bundle Resources"**, because anything in the bundle ships inside the app and can be extracted.

## 4. Run

Open `Sprout.xcodeproj`, wait for Swift Package Manager to resolve, select a simulator and press ⌘R. Voice input and the photo scanner need a real device for best results.

## Troubleshooting

- **Firebase not configured**: confirm `GoogleService-Info.plist` is in the app target.
- **AI replies fail**: confirm the key is set and the model name in `GeminiService` / `OpenAIService` is valid for your account.
