# Desi Kitchen

Desi Kitchen is a Flutter food ordering app built to run on Android, iOS, and web from a single codebase.

## What is included

- Rich menu browsing with category filters and search
- Featured dishes and promotional hero section
- Cart management with quantity controls and spice customization
- Checkout flow with delivery estimate and payment method selection
- Live order tracking with prep ETA, arrival ETA, and a rider shown on an in-app map
- Extra product touches like loyalty points, scheduled delivery, and offer-based discounts
- Firebase Storage CRUD scaffold with a built-in admin screen

## Tech approach

The app is intentionally local-first so the repository is runnable without backend setup. Order state, prep timing, and rider movement are simulated in app state, which makes the experience demo-friendly across mobile and web.

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

You can also target Android or iOS with the usual Flutter device commands once your local toolchains are set up.

## Project structure

- `lib/main.dart`: app bootstrap and routing
- `lib/services/app_state.dart`: central app state and order simulation
- `lib/screens/`: menu, cart, checkout, splash, and tracking screens
- `lib/widgets/delivery_map.dart`: stylized live delivery map
- `lib/data/sample_data.dart`: sample dishes and promo data
- `lib/models/app_models.dart`: core domain models

## Notes

- No backend keys are required
- The rider map is a custom in-app tracking visualization rather than a third-party maps integration
- The code is responsive so the experience scales better on web and larger tablets

## Firebase Storage setup

The repo now includes a Firebase Storage integration scaffold, but it still needs your real Firebase credentials.

Add these files and values:

- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`
- Update `lib/firebase_options.dart` with your web, Android, and iOS Firebase values

Then run:

```bash
flutter pub get
flutter run
```

The Firebase Storage CRUD screen is available from the home screen as `Storage admin`.
